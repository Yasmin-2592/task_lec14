import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    super.key,
    required this.image,
    required this.text,
    required this.kilo,
    required this.price,
  });

  final String image;
  final String text;
  final String kilo;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.44),

      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffE2E2E2)),
        borderRadius: BorderRadius.circular(18),
      ),
      width: 173,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Image.asset(image)),

          SizedBox(height: 33.9),

          Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight(400),
              color: Color(0xff181725),
            ),
          ),
          SizedBox(height: 5),

          Text(
            kilo,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight(400),
              color: Color(0xff7C7C7C),
            ),
          ),

          SizedBox(height: 25),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                price,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight(600),
                  color: Color(0xff181725),
                ),
              ),

              Container(
                padding: EdgeInsets.all(12),

                decoration: BoxDecoration(
                  color: Color(0xff53B175),
                  borderRadius: BorderRadius.circular(17),
                ),

                child: Icon(Icons.add, color: Color(0xffFFFFFF), size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
