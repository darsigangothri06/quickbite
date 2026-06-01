import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickbite/core/widgets/offline_banner.dart';
import 'package:quickbite/providers/app_providers.dart';

class PageWrapper extends ConsumerStatefulWidget {
  final String pageId;
  final Widget child;

  const PageWrapper({
    super.key,
    required this.pageId,
    required this.child,
  });

  @override
  ConsumerState<PageWrapper> createState() => _PageWrapperState();
}

class _PageWrapperState extends ConsumerState<PageWrapper> {
  @override
  void initState() {
    super.initState();
    ref
        .read(telemetryServiceProvider)
        .track('PAGE_VIEW', {'pageId': widget.pageId});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const OfflineBanner(),
        Expanded(child: widget.child),
      ],
    );
  }
}
