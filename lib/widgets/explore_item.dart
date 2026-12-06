import 'package:flutter/material.dart';

class ExploreItem extends StatelessWidget {
  const ExploreItem({
    super.key,
    required this.image,
    required this.text,
    required this.backgroundColor,
    required this.borderColor,
  });

  final String image;
  final String text;
  final Color backgroundColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.44),

      decoration: BoxDecoration(
        color:  backgroundColor,
        border: Border.all(color:borderColor),
        borderRadius: BorderRadius.circular(18),
      ),
      width: 173,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Image.asset(image)),

          SizedBox(height: 33.9),

         
             Center(
               child: Text(
                textAlign: TextAlign.center,
                text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight(400),
                  color: Color(0xff181725),
                ),
                           ),
             ),
          
          SizedBox(height: 5),

          
        ],
    ),
    );
  }
}
