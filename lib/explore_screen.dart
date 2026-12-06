import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/explore_item.dart';
import 'package:grocery_app/widgets/search_button.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: Text(
                "Find Products",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight(400),
                  color: Color(0xff181725),
                ),
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: SearchButton(text: "Search Store"),
            ),
            SizedBox(height: 20),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    mainAxisSpacing: 15,
                    childAspectRatio: 0.77,
                    crossAxisSpacing: 15,
                    crossAxisCount: 2,
                  ),
                  itemBuilder: (context, index) => ExploreItem(
                    image: "assets/pngfuel 6.png",
                    text: "Frash Fruits \n & Vegetable",
                    backgroundColor: Color.fromARGB(82, 165, 235, 230),
                    borderColor: Color.fromARGB(82, 107, 197, 205),
                  ),
                  itemCount: 8,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
