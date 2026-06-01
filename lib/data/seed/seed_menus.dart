
import 'package:quickbite/data/models/customization_choice.dart';
import 'package:quickbite/data/models/customization_option.dart';
import 'package:quickbite/data/models/customization_type.dart';
import 'package:quickbite/data/models/menu_category.dart';
import 'package:quickbite/data/models/menu_item.dart';
import 'package:quickbite/data/models/restaurant.dart';

enum _Preset {
  none,
  size,
  spice,
  sizeSpice,
  protein,
  sizeSpiceTop,
  toppings,
  sizeProtein,
}

class _SeedMenuItemTemplate {
  const _SeedMenuItemTemplate({
    required this.name,
    required this.description,
    required this.price,
    required this.isAvailable,
    required this.preset,
  });

  final String name;
  final String description;
  final double price;
  final bool isAvailable;
  final _Preset preset;
}


class SeedMenus {
  SeedMenus._();

  static final Map<int, Map<String, List<_SeedMenuItemTemplate>>> _specs = {
    0: {
    "Starters": [
    const _SeedMenuItemTemplate(
    name: "Samosa Chaat",
    description: "Warm samosas with mint chutney and tangy sweet yogurt drizzle. Served with pomegranate crunch for freshness.",
    price: 6.49,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Paneer Tikka",
    description: "Cubed paneer marinated in spiced yogurt roasted until lightly charred. Great with pickles and coriander chutney.",
    price: 9.99,
    isAvailable: true,
    preset: _Preset.sizeSpice,
    ),
    const _SeedMenuItemTemplate(
    name: "Chicken 65",
    description: "Crispy battered chicken tossed with curry leaves and chilies with a tangy finish. Served hot.",
    price: 11.49,
    isAvailable: false,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Mint Chutney Aloo Tikki",
    description: "Golden potato patties layered with tangy tamarind and cooling mint sauces. Served with spiced chickpeas.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Masala Peanut Chaat",
    description: "Roasted peanuts with chopped onions tomatoes and spiced lemon dressing. Finished with toasted cumin.",
    price: 6.09,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Corn Palak Kebab",
    description: "Corn and spinach kebabs spiced with cumin and mild green chili. Oven baked.",
    price: 8.79,
    isAvailable: true,
    preset: _Preset.sizeSpice,
    ),
    const _SeedMenuItemTemplate(
    name: "Lamb Seekh Kebab",
    description: "Juicy spiced minced lamb grilled on skewers with onion salad and tangy chutney on the side.",
    price: 13.99,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Pakora Basket",
    description: "Assorted vegetable pakoras dipped in spiced gram flour batter fried golden. Served with tamarind chutney.",
    price: 7.59,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    ],
    "Mains": [
    const _SeedMenuItemTemplate(
    name: "Butter Chicken",
    description: "Chicken simmered in buttery tomato gravy with toasted kasuri methi. Comforting and creamy.",
    price: 16.49,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Lamb Rogan Josh",
    description: "Lamb cooked low and slow with aromatics Kashmiri chilies saffron and yogurt. Served with pickles.",
    price: 17.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Dal Makhani",
    description: "Black lentils slow cooked overnight with ginger garlic and tempered cream richness.",
    price: 13.79,
    isAvailable: false,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Chicken Biryani",
    description: "Fragrant basmati layered with marinated chicken sautéed onions and toasted spices. Cooling raita included.",
    price: 15.59,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Eggplant Bharta",
    description: "Smoky roasted eggplant tempered with cumin green chilies and tomatoes. Mild and aromatic.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Mango Curry",
    description: "Coconut milk curry folded with tangy mango puree and tempered curry leaf flavor.",
    price: 17.59,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Mattar Paneer",
    description: "Classic paneer cubes with peas in onion tomato gravy and warm kasuri methi aromas.",
    price: 14.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Chicken Chettinad",
    description: "Southern style pepper forward curry anchored by roasted coriander and fennel notes.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    ],
    "Breads": [
    const _SeedMenuItemTemplate(
    name: "Garlic Butter Naan",
    description: "Soft charred flatbread brushed generously with roasted garlic butter.",
    price: 5.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Whole Wheat Roti Bundle",
    description: "Stack of soft whole wheat breads perfect for dipping into curries.",
    price: 5.59,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Cheese Naan Stuffed",
    description: "Naan layered with spiced mozzarella cheddar blend baked until bubbly.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Masala Kulcha",
    description: "Leavened bread stuffed with mildly spiced mashed potatoes and cumin.",
    price: 7.69,
    isAvailable: false,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Poori Trio",
    description: "Puffy golden breads served with tangy potato curry for a satisfying brunch option.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Sesame Garlic Roti",
    description: "Thin roti topped with sesame seeds and garlic oil for savory crunch.",
    price: 5.79,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Chili Paneer Kulcha",
    description: "Stuffed kulcha with paneer and mild chili filling finished with coriander.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Bhatura Classic",
    description: "Fluffy fermented bread pairing ideal with tangy chole chickpea curry spice.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    ],
    "Drinks": [
    const _SeedMenuItemTemplate(
    name: "Masala Lime Soda",
    description: "Sparkling lime soda spiked with black salt cumin and tangy chaat zest.",
    price: 3.99,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Rose Cardamom Shake",
    description: "Creamy milkshake with floral rose sweetness and lingering cardamom notes.",
    price: 5.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Cold Coffee Frappe",
    description: "Whipped coffee frappe with bittersweet espresso and mellow vanilla.",
    price: 6.89,
    isAvailable: false,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Masala Chaas Glass",
    description: "Yogurt buttermilk spiced with cumin green chili and salted refreshment.",
    price: 4.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Jamun Plum Cooler",
    description: "Mocktail with tangy jamun nectar mint and iced soda.",
    price: 6.79,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Masala Coke Refill Bottle",
    description: "Cola steeped with tangy chaat seasoning and spiced lemon wedges.",
    price: 3.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Cold Brew Cinnamon",
    description: "Cold brew steeped with cassia sweetness and mellow milk swirl.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Honey Ginger Tea",
    description: "Soothing steeped tea brewed with crushed ginger ribbons and mellow honey drizzle.",
    price: 4.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    ],
    },
    1: {
    "Appetizers": [
    const _SeedMenuItemTemplate(
    name: "Burratina Plate",
    description: "Creamy burrata plated with marinated cherry tomatoes balsamic glaze and pesto drizzle.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Roman Arancini",
    description: "Crispy risotto balls layered with parmesan sun dried tomato pesto center.",
    price: 8.99,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Eggplant Carpaccio",
    description: "Thin shaved eggplant marinated with citrus capers parmesan threads.",
    price: 12.89,
    isAvailable: false,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Mozzarella Garlic Foccacia",
    description: "Oven warmed focaccia with roasted garlic buttery mozzarella finish.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Gambas",
    description: "Shrimp sauteed olive oil chorizo crumble garlic crumb spicy lemon.",
    price: 13.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Italian Wedding Soup Cups",
    description: "Two cups with tiny meatballs parmesan greens and petite pasta pearls.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Salt Roasted Beet Salad",
    description: "Beets balsamic ricotta crumble pistachios arugula with lemon zest notes.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Warm Olives Citrus",
    description: "Castelvetrano olives warmed with orange peel rosemary thyme.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    ],
    "Pasta": [
    const _SeedMenuItemTemplate(
    name: "Carbonara Torchio",
    description: "Rigatoni glossy with egg parmesan guanciale and cracked black pepper richness.",
    price: 16.59,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Pink Vodka Pasta",
    description: "Cream tomato vodka blush sauce ribboned with parmesan and basil garnish.",
    price: 15.89,
    isAvailable: false,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Garlic Linguini",
    description: "Linguini tossed blistered cherry tomato garlic chilli lemon butter parmesan.",
    price: 18.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Mushroom Pappardelle",
    description: "Broad ribbons earthy roasted mushrooms parmesan broth finished with truffle oil drizzle.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Bolognese Fusilli Bake",
    description: "Oven bubbly fusilli layered ragu parmesan crust edges.",
    price: 15.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Chicken Pesto Ziti",
    description: "Ziti pesto cream hybrid fold fold roasted chicken parmesan.",
    price: 17.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Eggplant Primavera",
    description: "Spaghetti eggplant olives capers tangy tomato ribbons herb finish.",
    price: 15.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Italian Sausage Ravioli Butter Sage",
    description: "Stuffed pillows brown butter sauteed sage parmesan crisp.",
    price: 17.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    ],
    "Pizza": [
    const _SeedMenuItemTemplate(
    name: "Classic Margherita",
    description: "San Marzano sauce fresh mozzarella basil leaves blistered leopard crust bake.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Rustic Pepperoni Cups",
    description: "Pepperoni cups crisp parmesan honey drizzle pickled chili garnish.",
    price: 15.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Truffle Potato Bianca Pizza",
    description: "Cream ricotta parmesan fingerling potato shaved truffle parmesan.",
    price: 16.89,
    isAvailable: false,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Diavolo Calabrese",
    description: "Spicy soppressata calabrese chilies pickled onion honey lemon basil.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.toppings,
    ),
    const _SeedMenuItemTemplate(
    name: "Eggplant Parma Pizza",
    description: "Fried eggplant layers ricotta parmesan tomato basil crisp.",
    price: 17.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Garlic White Pizza",
    description: "Garlic mozzarella olive oil parmesan shrimp blistered lemon garnish.",
    price: 19.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Mortadella Pistachio",
    description: "Bianca mozzarella mortadella chopped pistachio stracciatella blobs.",
    price: 19.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Four Cheese Garden",
    description: "Gorgonzola fontina mozzarella parmesan arugula lemon squeeze.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    ],
    "Desserts": [
    const _SeedMenuItemTemplate(
    name: "Chocolate Olive Oil Almond Cake Slice",
    description: "Rich slice with olive oil crumble citrus zest mascarpone cloud.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Coffee Tiramisu Cup",
    description: "Mascardo espresso layering cocoa dust bittersweet cacao texture.",
    price: 6.79,
    isAvailable: false,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Pistachio Panna Cotta",
    description: "Smooth panna cotta pistachio praline crunch basil sugar.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Honey Ricotta Zeppole",
    description: "Fried dough spheres honey salted ricotta dust cinnamon puff.",
    price: 6.79,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Chocolate Hazelnut Biscotti Trio",
    description: "Dunking biscotti with espresso hazelnut crumble chocolate stripe.",
    price: 4.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Strawberry Mascarpone Tart",
    description: "Buttery pastry shell mascarpone cloud macerated strawberries.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Cannoli Trio",
    description: "Sicilian shells piped mascarpone chocolate chip pistachio ends.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Coffee Affogato Sundae Style",
    description: "Vanilla espresso pour crushed amaretti crumble chocolate ribbon.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    ],
    },
    2: {
    "Starters": [
    const _SeedMenuItemTemplate(
    name: "Crispy Vegetable Spring Rolls",
    description: "Gold fried rolls veggie glass noodles cabbage shiitake sweet chili dipping.",
    price: 5.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Lettuce Cups",
    description: "Wok blistered shrimp water chestnuts hoisin crumble crisp lettuce scoops.",
    price: 10.89,
    isAvailable: false,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Sesame Peanut Noodle Cup",
    description: "Chilled noodle cup cucumber carrot peanut sesame tangy dressing ribbons.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Sticky Rice Dumplings Trio",
    description: "Tender parcels pork mushroom shiitake soy chili oil drizzle.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Eggplant Garlic Sauce Bites",
    description: "Velvety fried eggplant blistered scallion cilantro garlic tangy sauce glaze.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Tea Smoked Soy Wings",
    description: "Wings steeped smoking tea marinade crisp finish toasted sesame garnish.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Pork Shrimp Shu Mai",
    description: "Open top dumplings umami shiitake ginger chili oil dunk.",
    price: 11.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Egg Drop Soup Cups",
    description: "Light broth silky egg ribbons scallion petite tofu cubes.",
    price: 4.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    ],
    "Noodles": [
    const _SeedMenuItemTemplate(
    name: "Singapore Curry Noodles",
    description: "Thin rice noodles shrimp chicken peppers curry spiced wok smoky.",
    price: 13.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Hand Pulled Chili Oil Noodles",
    description: "Chewy noodles chili oil soybean garlic scallion pickles crunch.",
    price: 12.89,
    isAvailable: false,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Beijing Zhajiang Noodles",
    description: "Fermented soybean pork sauce cucumber radish pickles ribbon noodles.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Garlic Chow Mein",
    description: "Crisp egg noodles smoky wok blistered shrimp oyster sauce vegetables.",
    price: 15.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Sesame Peanut Dan Dan",
    description: "Thin noodles spiced pork crumb peanut tahini tangy chili swirl.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Chicken Lo Mein",
    description: "Soft wheat noodles oyster sauce shiitake sprouts cabbage chicken wok kissed.",
    price: 11.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Vegetable Udon Stir Fry",
    description: "Thick udon blistered vegetables sweet soy mirin glaze tofu.",
    price: 11.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Beef Ho Fun",
    description: "Wide rice noodles tender beef bean sprouts scallion dark soy wok char.",
    price: 14.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    ],
    "Rice Dishes": [
    const _SeedMenuItemTemplate(
    name: "Yangzhou Fried Rice",
    description: "Scallion egg shrimp ham peas subtle wok char grain separation.",
    price: 11.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Mapo Tofu Rice Bowl",
    description: "Silken tofu numbing peppercorn pork crumb spicy bean paste bowl rice.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Cashew Chicken Rice",
    description: "Wok chicken cashews peppers celery glazed lightly sweet soy bowl.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Garlic Eggplant Claypot Rice",
    description: "Claypot rice crust edges silky eggplant garlic sauce steam finish.",
    price: 11.89,
    isAvailable: false,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Steamed Ginger Fish Rice",
    description: "Delicate white fish ginger scallion soy steam jasmine rice bed.",
    price: 15.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Shiitake Mushroom Fried Rice",
    description: "Umami mushrooms peas egg scallion vegetarian premium soy finish.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Orange Chicken Rice Bowl",
    description: "Crispy chicken sticky orange glaze sesame broccoli jasmine rice.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Five Spice Duck Rice",
    description: "Roast duck five spice aroma scallion cucumber hoisin drizzle bowl.",
    price: 18.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    ],
    "Soups": [
    const _SeedMenuItemTemplate(
    name: "Hot Sour Soup Bowl",
    description: "Tofu mushrooms bamboo pepper vinegar egg silky ribbons.",
    price: 5.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Wonton Soup",
    description: "Pork shrimp wonton bok choy scallion clear aromatic broth.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Corn Egg Drop Soup",
    description: "Sweet corn kernels egg silk chicken broth comfort bowl.",
    price: 5.59,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "West Lake Beef Soup",
    description: "Silky egg white threads tender beef cilantro pepper gentle.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Matzo Ball Style Tofu Ball Soup",
    description: "Tofu balls ginger scallion shiitake miso tinted broth veggie.",
    price: 9.89,
    isAvailable: false,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Tomato Pepper Tofu Soup",
    description: "Rustic tangy tomato softened tofu basil scallion garnish.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Seafood Tofu Hot Pot Soup",
    description: "Shrimp squid tofu greens gentle miso tinted broth steaming bowl.",
    price: 11.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Eggplant Garlic Broth Soup",
    description: "Soft eggplant wedges garlic mellow soy scallion petite noodles.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    ],
    },
    3: {
    "Tacos": [
    const _SeedMenuItemTemplate(
    name: "Street Style Carne Asada Tacos Trio",
    description: "Charred marinated steak diced onion cilantro lime crema tortillas.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Beer Battered Fish Taco Duo",
    description: "Crisp spiced fish pickled cabbage chipotle mayo corn tortillas crunch.",
    price: 9.89,
    isAvailable: false,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Mushroom Poblano Tacos Duo",
    description: "Smoky mushroom poblano rajas feta lime crema warm corn tortillas.",
    price: 8.49,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Mango Tacos Duo",
    description: "Citrus shrimp diced mango pickled radish tangy aioli.",
    price: 11.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Birria Dipping Taco Plate",
    description: "Braised beef tortillas consommé cup onion cilantro pickles.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Chicken Adobo Tacos Trio",
    description: "Chicken adobo tomatillo relish pickled carrot radish tortillas.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Hatch Chili Pork Tacos Trio",
    description: "Slow pork hatch chili tangy slaw pickled onion tortillas.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.toppings,
    ),
    const _SeedMenuItemTemplate(
    name: "Breakfast Egg Chorizo Taco Duo",
    description: "Scrambled egg chorizo potatoes avocado crema warm flour tortillas.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    ],
    "Burritos": [
    const _SeedMenuItemTemplate(
    name: "California Burrito",
    description: "Carne asada fries guacamole cheddar pico tangy crema tortilla wrap.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Pinto Vegan Burrito",
    description: "Beans rice roasted poblanos corn salsa tangy tomatillo tortilla.",
    price: 9.89,
    isAvailable: false,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Al Pastor Loaded Burrito",
    description: "Spicy pineapple marinated pork pickled onion cilantro rice beans.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.toppings,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Chipotle Rice Burrito",
    description: "Chipotle mayo shrimp pickled cabbage jasmine rice cilantro.",
    price: 11.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Breakfast Burrito",
    description: "Eggs chorizo crispy potato cheddar salsa verde tortillas.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Chicken Poblano Wet Burrito",
    description: "Smoky sauce baked burrito cheddar melt lettuce pico tangy.",
    price: 11.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Burrito Bowl Build",
    description: "Cilantro lime rice beans choice mild salsa tangy crema cheese.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Korean BBQ Taco Burrito",
    description: "Sweet tangy beef kimchi pickles rice crisp wonton crumble.",
    price: 13.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    ],
    "Sides": [
    const _SeedMenuItemTemplate(
    name: "Elotes Cup",
    description: "Grilled corn cup mayo cotija chili lime crumble cilantro.",
    price: 4.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Nachos Fiesta Platter",
    description: "Tortillas cheese jalapeños beans pico guacamole tangy crema drizzle.",
    price: 7.89,
    isAvailable: false,
    preset: _Preset.toppings,
    ),
    const _SeedMenuItemTemplate(
    name: "Queso Flameado Skillet",
    description: "Melted cheese chorizo poblanos warm tortillas side.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Mexican Rice Portion",
    description: "Tomato tinted rice cumin peas garnish cilantro.",
    price: 3.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Refried Black Beans Bowl",
    description: "Creamy black beans onion garlic tangy cotija dust.",
    price: 4.59,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Sweet Plantains",
    description: "Seared ripe plantains lime crema dust cinnamon drizzle.",
    price: 4.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Jalapeño Lime Slaw",
    description: "Cabbage slaw pickled jalapeño tangy lime cumin.",
    price: 4.59,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Mexican Street Cucumber Cups",
    description: "Cucumber cups chamoy tangy spice tajin crumble.",
    price: 5.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    ],
    "Drinks": [
    const _SeedMenuItemTemplate(
    name: "Horchata Glass",
    description: "Cinnamon rice almond milk swirl chilled silky refreshment.",
    price: 3.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Tam Pineapple Lime Agua Fresca",
    description: "Cold pineapple tangy lime mellow sweet agua glass.",
    price: 3.89,
    isAvailable: false,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Jamaica Flower Iced Tea",
    description: "Hibiscus petals citrus bright chilled tea sweet tangy.",
    price: 4.59,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Cucumber Mint Spa Water Jar",
    description: "Citrus cucumber mint bubbly water jar.",
    price: 4.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Mango Chili Sparkler Mocktail",
    description: "Mango nectar chili salted rim tangy lime soda bubbles.",
    price: 5.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Salted Citrus Margarita Mocktail Style",
    description: "Lime grapefruit agave foam salted rim tangy.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Mexican Coke Glass Bottle",
    description: "Classic cane sweetness chilled glass.",
    price: 4.59,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Coconut Lime Shake",
    description: "Coconut lime zest vanilla ice blend creamy.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    ],
    },
    4: {
    "Burgers": [
    const _SeedMenuItemTemplate(
    name: "Signature Cheeseburger",
    description: "Two smash patties American cheese pickles special sauce toasted brioche.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Bacon Smash Deluxe",
    description: "Bacon smoky onions crispy smash cheddar brioche tangy aioli.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.toppings,
    ),
    const _SeedMenuItemTemplate(
    name: "Mushroom Swiss Burger",
    description: "Sauteed mushrooms swiss garlic aiolo grilled brioche.",
    price: 11.89,
    isAvailable: false,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Smokehouse BBQ Burger",
    description: "Onion rings smoked cheddar tangy BBQ pickles brioche sesame.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Southern Fried Chicken Burger",
    description: "Spicy pickles slaw tangy honey aioli buttery bun.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Veggie Quinoa Patty Burger",
    description: "Quinoa chickpea caramelized onions avocado lime crema.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Breakfast Egg Burger Stack",
    description: "Fried egg hash brown bacon cheddar ketchup brioche brunch.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Burger Crunch",
    description: "Panko shrimp slaw tangy remoulade butter toasted bun.",
    price: 13.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    ],
    "Sides": [
    const _SeedMenuItemTemplate(
    name: "Sweet Potato Fries",
    description: "Crispy sweet potato tangy maple aioli dust paprika sprinkle.",
    price: 4.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Beer Battered Pickle Fries",
    description: "Ranch tangy pickle ribbons fried golden dip.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Southern Mac And Cheese Bake",
    description: "Baked elbows cheddar jack crispy topping.",
    price: 8.89,
    isAvailable: false,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Loaded Skin Wedges Plate",
    description: "Bacon cheddar sour cream chives tangy drizzle.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.toppings,
    ),
    const _SeedMenuItemTemplate(
    name: "Honey Butter Corn Biscuits",
    description: "Flaky biscuits brushed honey salted butter crumble.",
    price: 4.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Blue Cheese Slaw Cup",
    description: "Cabbage slaw tangy blue crumble apple strips.",
    price: 5.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Charred Jalapeño Hush Puppy",
    description: "Cornmeal hush puppies tangy crema smoky jam.",
    price: 5.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Crispy Parmesan Potatoes Side",
    description: "Smashed parmesan potatoes garlic aioli side.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    ],
    "Shakes": [
    const _SeedMenuItemTemplate(
    name: "Chocolate Brownie Shake",
    description: "Thick fudge brownie chunk vanilla swirl cocoa rim.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Strawberry Cheesecake Shake",
    description: "Strawberry ribbons cream cheese tang graham crumble.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Salted Caramel Pretzel Shake",
    description: "Pretzel crumble salted caramel drizzle vanilla base.",
    price: 6.89,
    isAvailable: false,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Birthday Cake Sprinkle Shake",
    description: "Vanilla birthday batter colorful sprinkles whipped cloud.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Cold Brew Mocha Shake",
    description: "Espresso mocha vanilla blend cocoa dust.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Peanut Butter Banana Shake",
    description: "Peanut butter banana honey oat milk blend.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Cookies And Cream Shake",
    description: "Crushed cookies vanilla cream crunch lid.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Blueberry Pie Shake",
    description: "Blueberry compote pie spice vanilla swirl.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    ],
    "Specials": [
    const _SeedMenuItemTemplate(
    name: "BBQ Pork Ribs Combo",
    description: "Smoky rubbed ribs tangy slaw pickles cornbread muffins.",
    price: 19.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Fried Popcorn Meal",
    description: "Spicy battered shrimp fries tangy pickles.",
    price: 17.89,
    isAvailable: false,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Honey Hot Chicken Strips Meal",
    description: "Strips tangy honey buffalo slaw pickles ranch drizzle.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Pulled Pork Shoulder Sandwich",
    description: "Brioche tangy slaw pickled onions crispy onions.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.toppings,
    ),
    const _SeedMenuItemTemplate(
    name: "Waffle Cajun Steak Bites Meal",
    description: "Cajun steak bites waffle wedges maple tangy aioli.",
    price: 18.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Loaded Chili Bowl Meal",
    description: "Hearty chili cheddar sour cream tortillas chips.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Breakfast Chicken Waffle Sandwich",
    description: "Fried chicken spicy maple waffles bacon egg cheddar.",
    price: 15.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Buffalo Shrimp Pasta Special",
    description: "Cream buffalo sauce shrimp pasta scallion crisp topping.",
    price: 18.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    ],
    },
    5: {
    "Sushi": [
    const _SeedMenuItemTemplate(
    name: "Omakase Nigiri Set",
    description: "Chef selected nigiri sushi variety fresh wasabi pickled ginger.",
    price: 24.79,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Spicy Tuna Roll",
    description: "Spicy tuna cucumber scallion sesame rice nori wrap.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Dragon Roll",
    description: "Tempura shrimp avocado eel sauce sesame.",
    price: 15.89,
    isAvailable: false,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Salmon Avocado Roll",
    description: "Salmon avocado mild citrus soy glazed.",
    price: 11.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Veg Rainbow Roll",
    description: "Cucumber avocado carrot tangy mango drizzle.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Crunchy Salmon Skin Roll",
    description: "Crispy salmon skin cabbage scallion soy citrus.",
    price: 13.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Yellowtail Jalapeño Sashimi Duo",
    description: "Sashimi cilantro ponzu smoky jalapeño.",
    price: 17.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Smoked Trout Nigiri Set",
    description: "Nigiri citrus zest micro greens soy ginger.",
    price: 21.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    ],
    "Ramen": [
    const _SeedMenuItemTemplate(
    name: "Tonkotsu Pork Ramen",
    description: "Cream pork broth chashu soft egg pickled bamboo scallion ramen.",
    price: 17.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Miso Butter Corn Ramen",
    description: "Miso butter corn bean sprouts ramen egg.",
    price: 17.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Shoyu Ginger Chicken Ramen",
    description: "Chicken shoyu ginger scallions nori ramen.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Spicy Tan Tan Ramen",
    description: "Sesame spicy pork crumb bok choy ramen.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Seafood Ramen",
    description: "Shrimp fish cake corn lemon zest broth.",
    price: 17.89,
    isAvailable: false,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Cold Sesame Vegan Ramen",
    description: "Chilled noodles sesame tangy cucumber ribbon.",
    price: 15.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Chicken Katsu Curry Ramen Slice",
    description: "Katsu ramen curry tangy cabbage pickle garnish.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Classic Shio Sea Salt Ramen",
    description: "Light salty broth seaweed egg scallions ramen noodles.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    ],
    "Appetizers": [
    const _SeedMenuItemTemplate(
    name: "Chicken Karaage Bucket",
    description: "Crispy fried marinated chicken tangy soy ginger dipping.",
    price: 11.89,
    isAvailable: false,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Dumpling Gyoza",
    description: "Pan steamed gyoza tangy dipping vinegar chili oil drip.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Eggplant Dengaku",
    description: "Eggplant glaze miso sweet caramelized sesame.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Sesame Garlic Edamame",
    description: "Edamame sea salt blistered sesame garlic.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Seaweed Sunomono Salad",
    description: "Cucumber wakame rice vinegar tang sesame.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Okonomiyaki Bites",
    description: "Savory cabbage pancake bites tangy okonomi sauce bonito.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Tofu Agedashi",
    description: "Lightly fried tofu dashi broth scallion bonito.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Yakitori Skewer Duo",
    description: "Grilled chicken thigh skewers tare glaze scallion.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    ],
    "Drinks": [
    const _SeedMenuItemTemplate(
    name: "Calpico Fizz",
    description: "Calpico splash soda lime crushed ice.",
    price: 4.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Yuzu Honey Sparkler",
    description: "Yuzu honey soda mint crushed ice.",
    price: 5.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Matcha Latte Iced",
    description: "Ceremonial matcha oat milk honey.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Barley Mugicha Tea Jug",
    description: "Toasted barley tea chilled mellow.",
    price: 5.89,
    isAvailable: false,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Sesame Plum Soda Mocktail",
    description: "Ume tangy sesame foam soda.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Melon Cream Soda Bottle",
    description: "Cream melon bubbles nostalgic chilled.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Honey Ginger Cold Brew Jar",
    description: "Cold brew steeped ginger ribbons honey swirl.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Cherry Blossom Lemonade Pitcher Glass",
    description: "Lemon cherry blossom bitters soda.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    ],
    },
    6: {
    "Curries": [
    const _SeedMenuItemTemplate(
    name: "Classic Green Curry",
    description: "Eggplant basil coconut milk blistered tofu option protein.",
    price: 17.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Massaman Beef Peanut Curry",
    description: "Tender potato peanut sweet spice coconut curry jasmine rice nest.",
    price: 19.89,
    isAvailable: false,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Yellow Chicken Curry Potatoes",
    description: "Turmeric spiced potatoes chicken coconut mild sweet.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Red Curry Vegetable Medley",
    description: "Vegetarian coconut basil bamboo shoots peppers.",
    price: 13.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Pumpkin Curry Seasonal",
    description: "Pumpkin puree coconut shrimp tangy lime leaf.",
    price: 21.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Panang Peanut Curry Pork",
    description: "Peanut red curry ribbons kaffir lime jasmine rice nest.",
    price: 19.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Jungle Curry Chicken",
    description: "No coconut spicy jungle herbs peppercorn vegetables.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Southern Turmeric Seafood Curry",
    description: "Fish shrimp coconut tangy tamarind notes.",
    price: 20.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    ],
    "Stir Fry": [
    const _SeedMenuItemTemplate(
    name: "Holy Basil Beef Pad Kra Pao",
    description: "Spicy basil stir blistered chili jasmine rice crispy egg.",
    price: 16.89,
    isAvailable: false,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Garlic Pepper Stir",
    description: "Shrimp blistered peppers garlic oyster soy jasmine rice nest.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Cashew Pepper Chicken Stir Fry",
    description: "Light sweet soy oyster cashews vegetables.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Morning Glory Stir Fry Oyster Sauce",
    description: "Crisp greens oyster sauce garlic blistered.",
    price: 13.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Crispy Pork Belly Chu Chee Chili",
    description: "Pork crispy pad chili tangy tamarind vegetables.",
    price: 19.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Thai Garlic Tofu Veggie Boat",
    description: "Tofu garlic sauce peppers basil jasmine rice vegan.",
    price: 15.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Pad Pik King Green Bean Chicken",
    description: "Red curry paste green beans blistered jasmine rice nest.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Sesame Peanut Veggie Rainbow",
    description: "Sesame peanuts rainbow vegetables jasmine rice tangy.",
    price: 15.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    ],
    "Soups": [
    const _SeedMenuItemTemplate(
    name: "Tom Yum Shrimp Soup",
    description: "Hot sour lemongrass galangal lime leaf shrimp cilantro.",
    price: 6.89,
    isAvailable: false,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Chicken Coconut Tom Kha Soup",
    description: "Coconut galangal lime cilantro tender chicken shiitake.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Northern Curry Noodle Khao Soi Broth Shot",
    description: "Chili curry creamy coconut bite bowl.",
    price: 11.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Morning Glory Seafood Broth",
    description: "Light tangy broth shrimp squid greens herbs.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Thai Veggie Herbal Broth Soup",
    description: "Cilantro roots white pepper tangy vegetable noodle.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Spicy Peanut Sweet Potato Soup",
    description: "Peanut sweet potato tangy lime coconut swirl.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Chili Lime Herbal Soup Shot",
    description: "Tangy fragrant lime leaf blistered chili shrimp petite.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Grilled Tomato Lemongrass Vegan Soup Bowl",
    description: "Grilled tomato lemongrass coconut vegan.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    ],
    "Desserts": [
    const _SeedMenuItemTemplate(
    name: "Sticky Rice Mango Trio",
    description: "Coconut infused sticky mango slices toasted sesame crumble.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Black Rice Pudding Custard Tart",
    description: "Black rice custard coconut swirl palm sugar crumble.",
    price: 6.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Banana Coco Fritters",
    description: "Warm fritters honey palm sugar tangy lime crema.",
    price: 6.79,
    isAvailable: false,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Pumpkin Custard Cups",
    description: "Thai spiced pumpkin custard mellow coconut fluff.",
    price: 5.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Sesame Peanut Brittle Trio",
    description: "Peanut sesame brittle tangy lime cocoa dust pairing.",
    price: 4.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Coffee Pandan Pudding Cups",
    description: "Pandan custard coffee glaze coconut crunch.",
    price: 5.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Lemon Basil Sorbet Scoop Trio",
    description: "Lemon basil sorbet tangy palette cleanse.",
    price: 7.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Taro Pudding Cups",
    description: "Taro custard coconut crumble palm sugar swirl.",
    price: 5.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    ],
    },
    7: {
    "Mezze": [
    const _SeedMenuItemTemplate(
    name: "Warm Hummus Trio Board",
    description: "Classic roasted red beet hummus marinated olives tangy.",
    price: 13.89,
    isAvailable: false,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Tzatziki Yogurt Cups",
    description: "Cucumber garlic dill yogurt tangy pita side.",
    price: 11.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Eggplant Imam Bayildi Platter",
    description: "Tender spiced eggplant pomegranate molasses herbs.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Falafel Crunch Platter",
    description: "Herb falafel pickled vegetables tahini drizzle warm pita.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Spiced Lamb Kofta Skewers",
    description: "Lamb kofta yogurt garlic sauce parsley sumac dust.",
    price: 15.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Brined Olive Citrus Bowl",
    description: "Castelvetrano kalamata citrus zest rosemary.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Labneh Zaatar Flatbread",
    description: "Tangy labneh zaatar olive oil warm flatbread.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Stuffed Grape Leaves Jar",
    description: "Rice lemon herbs olive oil drizzle.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    ],
    "Grills": [
    const _SeedMenuItemTemplate(
    name: "Harissa Chicken Skewer Plate",
    description: "Charred harissa chicken couscous salad tangy yogurt.",
    price: 17.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Zaatar Rubbed Salmon Steak",
    description: "Salmon citrus zaatar couscous pickles.",
    price: 21.89,
    isAvailable: false,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Lamb Chops Citrus Marinade Duo",
    description: "Citrus marinated lamb smoky char herb salad.",
    price: 24.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Garlic Aleppo Skewers",
    description: "Shrimp garlic aleppo marinade lemon herb quinoa.",
    price: 20.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Vegetarian Halloumi Grill Stack",
    description: "Grilled halloumi peppers zucchini pomegranate molasses drizzle.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Chicken Souvlaki Pita Trio",
    description: "Charred spiced chicken tangy tzatziki warm pita.",
    price: 15.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Merguez Sausage Skillet",
    description: "North African sausage tangy slaw pickles warm flatbread.",
    price: 18.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Grilled Vegetable Char Plate",
    description: "Zucchini eggplant peppers feta herb oil couscous bedding.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    ],
    "Salads": [
    const _SeedMenuItemTemplate(
    name: "Fatoush Crispy Pita Salad",
    description: "Lettuce tomatoes cucumber sumac pomegranate tang.",
    price: 13.89,
    isAvailable: false,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Israeli Couscous Citrus Salad",
    description: "Couscous orange segments herbs tangy lemon pepper.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Classic Greek Salad",
    description: "Feta kalamata cucumber tomato red onion tangy vinaigrette.",
    price: 11.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Pomegranate Beet Quinoa Salad",
    description: "Beets arugula quinoa pomegranate molasses feta crumble.",
    price: 14.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Chickpea Tahini Protein Bowl",
    description: "Chickpeas tahini lemon kale cucumber couscous.",
    price: 13.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Grilled Shrimp Arugula Salad",
    description: "Arugula shrimp citrus segments shaved parmesan.",
    price: 16.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Watermelon Feta Mint Salad",
    description: "Watermelon feta mint lime olive oil.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Lentil Herb Tabouleh Bowl",
    description: "Parsley bulgur lentil lemon olive oil.",
    price: 12.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    ],
    "Wraps": [
    const _SeedMenuItemTemplate(
    name: "Chicken Shawarma Wrap",
    description: "Marinated chicken pickled turnip garlic sauce warm wrap.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Falafel Crunch Wrap",
    description: "Falafel pickled veggies tahini slaw warm wrap.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Grilled Veggie Halloumi Wrap",
    description: "Grilled vegetables halloumi herb yogurt drizzle warm wrap.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.size,
    ),
    const _SeedMenuItemTemplate(
    name: "Spiced Lamb Kebab Wrap",
    description: "Lamb pickled onion herb yogurt pomegranate molasses warm wrap.",
    price: 12.89,
    isAvailable: false,
    preset: _Preset.spice,
    ),
    const _SeedMenuItemTemplate(
    name: "Shrimp Garlic Lemon Wrap",
    description: "Shrimp tangy slaw pickles lemon aioli.",
    price: 13.89,
    isAvailable: true,
    preset: _Preset.protein,
    ),
    const _SeedMenuItemTemplate(
    name: "Hummus Roast Veg Wrap",
    description: "Hummus eggplant peppers arugula warm wrap vegan.",
    price: 9.89,
    isAvailable: true,
    preset: _Preset.sizeSpiceTop,
    ),
    const _SeedMenuItemTemplate(
    name: "Breakfast Egg Wrap Yogurt Cucumber Pickle Spiced",
    description: "Eggs feta cucumber pickle yogurt tangy wrap brunch.",
    price: 8.89,
    isAvailable: true,
    preset: _Preset.none,
    ),
    const _SeedMenuItemTemplate(
    name: "Chicken Souvlaki Pita Fold",
    description: "Souvlaki chicken tzatziki crisp lettuce tangy wrap.",
    price: 10.89,
    isAvailable: true,
    preset: _Preset.spice,
    ),
    ],
    },
    };


  static Map<String, List<MenuCategory>> generateCategories(List<Restaurant> restaurants) {
    final map = <String, List<MenuCategory>>{};
    for (final restaurant in restaurants) {
      map[restaurant.id] = _categoriesForRestaurant(restaurant);
    }
    return map;
  }

  static Map<String, List<MenuItem>> generateItems(Map<String, List<MenuCategory>> categories) {
    final map = <String, List<MenuItem>>{};
    for (final entry in categories.entries) {
      for (final category in entry.value) {
        map[category.id] = _itemsForCategory(category);
      }
    }
    return map;
  }

  static int _restaurantIndex(String restaurantId) {
    final parts = restaurantId.split('_');
    return int.parse(parts.last);
  }

  static int _categoryCountForRestaurant(int restaurantIndex) {
    return 2 + (restaurantIndex % 3);
  }

  static int _itemCountForSlot(int restaurantIndex, int slotIndex) {
    // Keeps counts in 4–8 range so that even restaurants with two categories serve ≥ 8 dishes.
    return 4 + ((restaurantIndex * 7 + slotIndex * 5) % 5);
  }

  static List<String> _categoryNamesForCuisine(int cuisineIndex) {
    return _cuisineCategoryNames[cuisineIndex]!;
  }

  static List<MenuCategory> _categoriesForRestaurant(Restaurant restaurant) {
    final restaurantIndex = _restaurantIndex(restaurant.id);
    final cuisineIndex = (restaurantIndex - 1) % _cuisineValues;
    final names = _categoryNamesForCuisine(cuisineIndex);
    final categoryCount = _categoryCountForRestaurant(restaurantIndex);
    final selected = names.take(categoryCount).toList(growable: false);

    return List<MenuCategory>.generate(
      selected.length,
      (i) {
        final ordinal = i + 1;
        return MenuCategory(
          id: 'cat_${restaurantIndex}_$ordinal',
          restaurantId: restaurant.id,
          name: selected[i],
          sortOrder: ordinal,
        );
      },
      growable: false,
    );
  }

  static List<MenuItem> _itemsForCategory(MenuCategory category) {
    final restaurantIndex = _restaurantIndex(category.restaurantId);
    final cuisineIndex = (restaurantIndex - 1) % _cuisineValues;
    final names = _categoryNamesForCuisine(cuisineIndex);
    final categoryCount = _categoryCountForRestaurant(restaurantIndex);
    final selectedNames = names.take(categoryCount).toList(growable: false);
    final slotIndex = selectedNames.indexOf(category.name);
    if (slotIndex < 0) {
      return const [];
    }

    final itemCount = _itemCountForSlot(restaurantIndex, slotIndex);
    final templates = _specs[cuisineIndex]![category.name]!;
    final rotation = (restaurantIndex + slotIndex * 2) % templates.length;

    return List<MenuItem>.generate(
      itemCount,
      (i) {
        final template = templates[(rotation + i) % templates.length];
        final itemOrdinal = i + 1;
        final itemId = 'item_${restaurantIndex}_${category.sortOrder}_$itemOrdinal';
        return MenuItem(
          id: itemId,
          categoryId: category.id,
          name: template.name,
          description: template.description,
          price: template.price,
          imageUrl: _foodImageForCategory(category.name, i),
          isAvailable: template.isAvailable,
          customizationOptions: _optionsForPreset(itemId, template.preset),
        );
      },
      growable: false,
    );
  }

  static const int _cuisineValues = 8;

  static const Map<int, List<String>> _cuisineCategoryNames = {
    0: ['Starters', 'Mains', 'Breads', 'Drinks'],
    1: ['Appetizers', 'Pasta', 'Pizza', 'Desserts'],
    2: ['Starters', 'Noodles', 'Rice Dishes', 'Soups'],
    3: ['Tacos', 'Burritos', 'Sides', 'Drinks'],
    4: ['Burgers', 'Sides', 'Shakes', 'Specials'],
    5: ['Sushi', 'Ramen', 'Appetizers', 'Drinks'],
    6: ['Curries', 'Stir Fry', 'Soups', 'Desserts'],
    7: ['Mezze', 'Grills', 'Salads', 'Wraps'],
  };


  static List<CustomizationOption> _optionsForPreset(String itemId, _Preset preset) {
    switch (preset) {
      case _Preset.none:
        return const [];
      case _Preset.size:
        return [
          _sizeOption(itemId),
        ];
      case _Preset.spice:
        return [
          _spiceOption(itemId),
        ];
      case _Preset.sizeSpice:
        return [
          _sizeOption(itemId),
          _spiceOption(itemId),
        ];
      case _Preset.protein:
        return [
          _proteinOption(itemId),
        ];
      case _Preset.sizeSpiceTop:
        return [
          _sizeOption(itemId),
          _spiceOption(itemId),
          _toppingsOption(itemId),
        ];
      case _Preset.toppings:
        return [
          _toppingsOption(itemId),
        ];
      case _Preset.sizeProtein:
        return [
          _sizeOption(itemId),
          _proteinOption(itemId),
        ];
    }
  }

  static CustomizationOption _sizeOption(String prefix) => CustomizationOption(
        id: '${prefix}_size',
        name: 'Size',
        type: CustomizationType.single,
        choices: [
          CustomizationChoice(
            id: '${prefix}_size_s',
            name: 'Small',
            priceAdjustment: 0.0,
            isDefault: false,
          ),
          CustomizationChoice(
            id: '${prefix}_size_m',
            name: 'Medium',
            priceAdjustment: 1.50,
            isDefault: true,
          ),
          CustomizationChoice(
            id: '${prefix}_size_l',
            name: 'Large',
            priceAdjustment: 3.00,
            isDefault: false,
          ),
        ],
      );

  static CustomizationOption _spiceOption(String prefix) => CustomizationOption(
        id: '${prefix}_spice',
        name: 'Spice Level',
        type: CustomizationType.single,
        choices: [
          CustomizationChoice(
            id: '${prefix}_spice_mild',
            name: 'Mild',
            priceAdjustment: 0.0,
            isDefault: false,
          ),
          CustomizationChoice(
            id: '${prefix}_spice_med',
            name: 'Medium',
            priceAdjustment: 0.0,
            isDefault: true,
          ),
          CustomizationChoice(
            id: '${prefix}_spice_hot',
            name: 'Hot',
            priceAdjustment: 0.0,
            isDefault: false,
          ),
          CustomizationChoice(
            id: '${prefix}_spice_xhot',
            name: 'Extra Hot',
            priceAdjustment: 0.0,
            isDefault: false,
          ),
        ],
      );

  static CustomizationOption _toppingsOption(String prefix) => CustomizationOption(
        id: '${prefix}_toppings',
        name: 'Toppings',
        type: CustomizationType.multi,
        choices: [
          CustomizationChoice(
            id: '${prefix}_top_jala',
            name: 'Jalapeños',
            priceAdjustment: 0.50,
            isDefault: false,
          ),
          CustomizationChoice(
            id: '${prefix}_top_gar',
            name: 'Roasted Garlic',
            priceAdjustment: 1.00,
            isDefault: false,
          ),
          CustomizationChoice(
            id: '${prefix}_top_olives',
            name: 'Kalamata Olives',
            priceAdjustment: 0.75,
            isDefault: false,
          ),
          CustomizationChoice(
            id: '${prefix}_top_onion',
            name: 'Crispy Shallots',
            priceAdjustment: 0.95,
            isDefault: false,
          ),
        ],
      );

  static CustomizationOption _proteinOption(String prefix) => CustomizationOption(
        id: '${prefix}_protein',
        name: 'Protein',
        type: CustomizationType.single,
        choices: [
          CustomizationChoice(
            id: '${prefix}_protein_chkn',
            name: 'Chicken',
            priceAdjustment: 0.0,
            isDefault: true,
          ),
          CustomizationChoice(
            id: '${prefix}_protein_shrimp',
            name: 'Shrimp',
            priceAdjustment: 2.00,
            isDefault: false,
          ),
          CustomizationChoice(
            id: '${prefix}_protein_tofu',
            name: 'Tofu',
            priceAdjustment: 0.0,
            isDefault: false,
          ),
        ],
      );

  static const _categoryImageMap = <String, List<String>>{
    'Starters': ['food_starter.jpg', 'food_kebab.jpg', 'food_salad.jpg'],
    'Appetizers': ['food_starter.jpg', 'food_salad.jpg', 'food_kebab.jpg'],
    'Mains': ['food_main.jpg', 'food_curry.jpg', 'food_kebab.jpg'],
    'Breads': ['food_main.jpg', 'food_side.jpg'],
    'Drinks': ['food_drink.jpg'],
    'Pasta': ['food_main.jpg', 'food_pizza.jpg'],
    'Pizza': ['food_pizza.jpg'],
    'Desserts': ['food_dessert.jpg'],
    'Noodles': ['food_noodle.jpg', 'food_ramen.jpg'],
    'Rice Dishes': ['food_main.jpg', 'food_curry.jpg'],
    'Soups': ['food_ramen.jpg', 'food_noodle.jpg'],
    'Tacos': ['food_taco.jpg'],
    'Burritos': ['food_taco.jpg', 'food_main.jpg'],
    'Sides': ['food_side.jpg', 'food_salad.jpg'],
    'Burgers': ['food_burger.jpg'],
    'Shakes': ['food_drink.jpg', 'food_dessert.jpg'],
    'Specials': ['food_main.jpg', 'food_burger.jpg'],
    'Sushi': ['food_sushi.jpg'],
    'Ramen': ['food_ramen.jpg'],
    'Curries': ['food_curry.jpg', 'food_main.jpg'],
    'Stir Fry': ['food_noodle.jpg', 'food_main.jpg'],
    'Bowls': ['food_salad.jpg', 'food_main.jpg'],
    'Grills': ['food_kebab.jpg', 'food_main.jpg'],
    'Flatbreads': ['food_pizza.jpg', 'food_main.jpg'],
  };

  static String _foodImageForCategory(String categoryName, int itemIndex) {
    final images = _categoryImageMap[categoryName] ?? ['food_main.jpg'];
    return 'assets/images/${images[itemIndex % images.length]}';
  }

}

