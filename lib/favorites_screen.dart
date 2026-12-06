import 'package:flutter/material.dart';
import 'package:grocery_app/cart_screen.dart';
import 'package:grocery_app/product_model.dart';
import 'package:grocery_app/widgets/app_botton.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: Text(
                "Favorurite",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight(400),
                  color: Color(0xff181725),
                ),
              ),
            ),
            SizedBox(height: 32),
            Divider(),
            SizedBox(height: 32),

            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) =>
                    CartItem(productModel: allCartProducts[index]),
                separatorBuilder: (context, index) =>
                    Divider(height: 30, indent: 20, endIndent: 20),
                itemCount: allCartProducts.length,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: InkWell(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => BottomSheetBody(),
                  );
                },

                child: AppBotton(
                  text: "Add All To Cart",
                  color: Color(0xff53B175),
                  textColor: Color(0xffFCFCFC),
                ),
               
              ),
               
            ),
             SizedBox(height: 25,),
          ],
        ),
      ),
    );
  }
}

class CartItem extends StatelessWidget {
  final ProductModel productModel;
  const CartItem({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Row(
        children: [
          Image.asset("assets/Group 6874.png"),
          SizedBox(width: 32.71),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Sprite Can",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight(400),
                    color: Color(0xff181725),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 5),

                Text(
                  "325ml, Price",
                  style: TextStyle(fontSize: 14, color: Color(0xff7C7C7C)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 13.42),

                UpdateItemCartCount(),
              ],
            ),
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Icon(Icons.close, color: Color(0xffB3B3B3)),
              SizedBox(height: 50.93),
              Text(
                "\$1.50",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight(600),
                  color: Color(0xff181725),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
