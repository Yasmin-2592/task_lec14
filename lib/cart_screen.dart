import 'package:flutter/material.dart';
import 'package:grocery_app/product_model.dart';
import 'package:grocery_app/widgets/app_botton.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Column(
          children: [
            Center(
              child: Text(
                "My Cart",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight(400)),
              ),
            ),
            SizedBox(height: 20),
            Divider(),
            SizedBox(height: 30),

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
                  text: "Go to Checkout",
                  color: Color(0xff53B175),
                  textColor: Color(0xffFCFCFC),
                ),
              ),
            ),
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
          Image.asset("assets/92f1ea7dcce3b5d06cd1b1418f9b9413 3 (1).png"),
          SizedBox(width: 32.71),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Bell Pepper Red",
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
                  "1kg, Price",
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
                "\$4.99",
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

class UpdateItemCartCount extends StatelessWidget {
  const UpdateItemCartCount({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: Color(0xffF0F0F0)),
          ),

          child: Icon(Icons.remove, color: Color(0xffB3B3B3)),
        ),
        SizedBox(width: 17.45),

        Text(
          "1",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight(600),
            color: Color(0xff181725),
          ),
        ),

        SizedBox(width: 17.45),

        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: Color(0xffF0F0F0)),
          ),

          child: Icon(Icons.add, color: Color(0xff53B175)),
        ),
      ],
    );
  }
}

class BottomSheetBody extends StatelessWidget {
  const BottomSheetBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              "Checkout",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight(600),
                color: Color(0xff181725),
              ),
            ),
            Icon(Icons.close, color: Color(0xff181725)),
          ],
        ),
      ],
    );
  }
}
