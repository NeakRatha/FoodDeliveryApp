import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  String selectedSize = "Medium";
  int quantity = 1;
  bool chickenSelected = false;
  bool mushroomSelected = false;
  bool cheeseSelected = false;

  // Default values in case no arguments are passed
  String productTitle = "Melting Cheese Pizza";
  String productPrice = "\$10.99";
  String productImagePath = "assets/burger.png";

  @override
  Widget build(BuildContext context) {
    // final Theme = Theme.of(context);

    // Get The arguments passed from the productCard
    final Map<String, dynamic>? args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (args != null) {
      productTitle = args["title"] ?? productTitle;
      productPrice = args["price"] ?? productPrice;
      productImagePath = args["imagePath"] ?? productImagePath;
    }

    // Extract numeric price for the add to cart button
    String mumericPrice = productPrice.replaceAll(RegExp(r'[^\d.]'), '');
    double basePrice = double.tryParse(mumericPrice) ?? 10.99;
    double totalPrice = basePrice * quantity;

    // add ingredient prices if selected
    if (chickenSelected) totalPrice += 1.40;
    if (mushroomSelected) totalPrice += 0.40;
    if (cheeseSelected) totalPrice += 1.20;

    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back, color: Colors.black, size: 20),
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.favorite_outline, color: Colors.black, size: 20),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Product image selection
          Expanded(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero image
                  Container(
                    height: MediaQuery.of(context).size.height * 0.45,
                    width: double.infinity,
                    decoration: BoxDecoration(color: Color(0xFFF8F8F8)),
                    child: Center(
                      child: Image.asset(
                        productImagePath,
                        height: 240,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "Pizza Italiano",
                              style: Theme.of(context).textTheme.titleMedium!
                                  .copyWith(color: Colors.grey[600]),
                            ),
                            Spacer(),
                            Row(
                              children: [
                                Icon(Icons.star, color: Colors.amber, size: 18),
                                SizedBox(width: 4),
                                Text(
                                  "4.8",
                                  style: Theme.of(context).textTheme.titleSmall!
                                      .copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  "(2.2k)",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(color: Colors.grey),
                                ),
                              ],
                            ),
                          ],
                        ),

                        SizedBox(height: 12),

                        // product title
                        Text(
                          productTitle,
                          style: Theme.of(context).textTheme.headlineSmall!
                              .copyWith(fontWeight: FontWeight.bold),
                        ),

                        SizedBox(height: 24),

                        // size selection
                        Text(
                          "Size",
                          style: Theme.of(context).textTheme.headlineSmall!
                              .copyWith(fontWeight: FontWeight.bold),
                        ),

                        SizedBox(height: 12),

                        Row(
                          children: [
                            _buildSizeOption('8"', '\$8.99', "Small"),
                            SizedBox(width: 12),
                            _buildSizeOption('12"', '\$10.99', "Medium"),
                            SizedBox(width: 12),
                            _buildSizeOption('16"', '\$12.99', "Large"),
                          ],
                        ),
                        SizedBox(height: 32),

                        // Ingredients
                        Text(
                          "Add Ingredients",
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 16),
                        _buildIngredientItem(
                          "Chicken",
                          "250 gm",
                          "+\$1.40",
                          chickenSelected,
                          (value) => setState(() => chickenSelected = value),
                        ),
                        SizedBox(height: 12),
                        _buildIngredientItem(
                          "Mushroom",
                          "50 gm",
                          "+\$0.40",
                          mushroomSelected,
                          (value) => setState(() => mushroomSelected = value),
                        ),
                        SizedBox(height: 12),
                        _buildIngredientItem(
                          "Cheese",
                          "30 gm",
                          "+\$2.40",
                          cheeseSelected,
                          (value) => setState(() => cheeseSelected = value),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // bottom bar
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                // quantity selector
                Container(
                  decoration: BoxDecoration(
                    color: Color(0XFFF5F5F5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (quantity > 1) setState(() => quantity--);
                        },
                        icon: Icon(Icons.remove, size: 18),
                      ),
                      Text(
                        "$quantity",
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        onPressed: () => setState(() => quantity++),
                        icon: Icon(Icons.add, size: 18),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 16),

                // add to cart button
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF1E3C72),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Add to Cart - \$${totalPrice.toStringAsFixed(2)}",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientItem(
    String name,
    String weight,
    String price,
    bool isSelected,
    Function(bool) onChanged,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.asset("assets/burger.png", width: 24, height: 24),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(fontWeight: FontWeight.w600)),
                Text(
                  weight,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Text(
            price,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E3C72),
            ),
          ),
          SizedBox(width: 12),
          GestureDetector(
            onTap: () => onChanged(!isSelected),
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? Color(0xFF1E3C72) : Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: isSelected ? Color(0xFF1E3C72) : Colors.grey.shade300,
                ),
              ),
              width: 22,
              height: 22,
              child: isSelected ? Icon(Icons.check, color: Colors.white) : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSizeOption(String size, String price, String value) {
    bool isSelected = selectedSize == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedSize = value),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Color(0xFF1E3C72) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? Color(0xFF1E3C72) : Colors.grey.shade200,
            ),
          ),
          child: Column(
            children: [
              Text(
                size,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
              SizedBox(height: 4),
              Text(
                price,
                style: TextStyle(
                  fontSize: 13,
                  color: isSelected ? Colors.white : Color(0xFF1E3C72),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
