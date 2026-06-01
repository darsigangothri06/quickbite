import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/widgets/empty_state_widget.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/core/widgets/shimmer_placeholder.dart';
import 'package:quickbite/features/search/providers/search_provider.dart';
import 'package:quickbite/features/search/utils/category_restaurant_lookup.dart';
import 'package:quickbite/features/search/widgets/search_result_tile.dart';
import 'package:quickbite/providers/app_providers.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _clearField() {
    _controller.clear();
    ref.read(searchProvider.notifier).clearSearch();
  }

  @override
  Widget build(BuildContext context) {
    final search = ref.watch(searchProvider);
    final dataStore = ref.watch(dataStoreProvider);
    final nameByCategory = categoryIdToRestaurantName(dataStore);

    final onBg =
        context.isDarkMode ? AppColors.backgroundDark : AppColors.backgroundLight;

    final hasTypedQuery = search.query.trim().isNotEmpty;
    final showRecents =
        search.query.trim().isEmpty && search.recentSearches.isNotEmpty;

    final showEmptyHits = hasTypedQuery &&
        !search.isSearching &&
        search.restaurantResults.isEmpty &&
        search.menuItemResults.isEmpty;

    return Scaffold(
      backgroundColor: onBg,
      appBar: AppBar(
        backgroundColor: onBg,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/home');
            }
          },
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        titleSpacing: 0,
        title: Padding(
          padding: EdgeInsets.only(right: 8.w),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            textInputAction: TextInputAction.search,
            onChanged: (v) => ref.read(searchProvider.notifier).search(v),
            onSubmitted: (_) => FocusScope.of(context).unfocus(),
            style: context.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              hintText: 'Restaurants, dishes, cravings…',
              filled: true,
              fillColor: context.isDarkMode
                  ? AppColors.surfaceVariantDark
                  : AppColors.surfaceVariantLight,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide.none,
              ),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: context.colors.onSurface.withValues(alpha: 0.45),
              ),
              suffixIcon: search.query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear',
                      onPressed: _clearField,
                      icon: const Icon(Icons.close_rounded),
                    ),
            ),
          ),
        ),
      ),
      body: PageWrapper(
        pageId: 'search',
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            if (showRecents) ...[
              SliverPadding(
                padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 8.h),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    'Recent searches',
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 15.sp,
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                sliver: SliverToBoxAdapter(
                  child: Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: search.recentSearches.map((q) {
                      return ActionChip(
                        label: Text(q),
                        onPressed: () {
                          _controller.text = q;
                          _controller.selection = TextSelection.fromPosition(
                            TextPosition(offset: q.length),
                          );
                          ref.read(searchProvider.notifier).search(q);
                        },
                        side: BorderSide(
                          color: context.isDarkMode
                              ? AppColors.outlineDark.withValues(alpha: 0.55)
                              : AppColors.outlineLight,
                        ),
                        backgroundColor: context.isDarkMode
                            ? AppColors.surfaceDark
                            : AppColors.surfaceLight,
                      );
                    }).toList(),
                  ),
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: 16.h)),
            ],
            if (search.isSearching)
              SliverPadding(
                padding: EdgeInsets.only(top: 8.h, bottom: 24.h),
                sliver: SliverToBoxAdapter(
                  child: ShimmerPlaceholder.list(itemCount: 8),
                ),
              )
            else if (showEmptyHits)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateWidget(
                  icon: Icons.search_off_rounded,
                  title: 'No matches yet',
                  subtitle:
                      'Try another name, dish, or cuisine — your next favorite might be one letter away.',
                  actionLabel: 'Clear search',
                  onAction: _clearField,
                ),
              )
            else if (hasTypedQuery) ...[
              if (search.restaurantResults.isNotEmpty) ...[
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 8.h),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      'Restaurants',
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 15.sp,
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final r = search.restaurantResults[index];
                        final last = index == search.restaurantResults.length - 1;
                        return Padding(
                          padding: EdgeInsets.only(bottom: last ? 0 : 10.h),
                          child: SearchResultTile.restaurant(restaurant: r),
                        );
                      },
                      childCount: search.restaurantResults.length,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 20.h)),
              ],
              if (search.menuItemResults.isNotEmpty) ...[
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 8.h),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      'Menu items',
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 15.sp,
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = search.menuItemResults[index];
                        final fromMap = nameByCategory[item.categoryId];
                        final rid =
                            restaurantIdForCategory(dataStore, item.categoryId);
                        final last =
                            index == search.menuItemResults.length - 1;
                        return Padding(
                          padding: EdgeInsets.only(bottom: last ? 0 : 10.h),
                          child: SearchResultTile.menuItem(
                            menuItem: item,
                            menuItemRestaurantName: fromMap,
                            menuItemRestaurantId: rid,
                          ),
                        );
                      },
                      childCount: search.menuItemResults.length,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 32.h)),
              ],
            ]
            else if (!showRecents)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(28.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.local_dining_rounded,
                          size: 56.sp,
                          color: AppColors.primary.withValues(alpha: 0.55),
                        ),
                        SizedBox(height: 14.h),
                        Text(
                          'What are you craving?',
                          textAlign: TextAlign.center,
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'Search restaurants or menu items — we search both while you type.',
                          textAlign: TextAlign.center,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color:
                                Theme.of(context).colorScheme.outline,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
