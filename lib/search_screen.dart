import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/product_item.dart';
import 'package:grocery_app/widgets/search_button.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),

          child: Column(
            children: [
              SizedBox(height: 12),
              Row(
                children: [
                  const Expanded(
                    child: SearchButton(
                      text: "Egg",
                      iconData: Icons.search,
                      suffixIcon: Icon(Icons.clear),
                    ),
                  ),
                  SizedBox(width: 12),
                  Icon(Icons.tune, color: Color(0xff181725)),
                ],
              ),
              SizedBox(height: 12),
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: .60,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) => ProductItem(
                    image: "assets/pngfuel 16.png",
                    text: "Egg Chicken Red",
                    kilo: "4pcs, Price",
                    price: " \$1.99",
                  ),

                  itemCount: 6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
