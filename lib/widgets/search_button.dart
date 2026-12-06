import 'package:flutter/material.dart';

class SearchButton extends StatelessWidget {
  const SearchButton({
    super.key,
    required this.text,
    this.iconData,
    this.suffixIcon,
  });

  final String text;
  final IconData? iconData;
  final Icon? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        fillColor: Color(0xffF2F3F2),
        filled: true,

        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(15),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(15),
        ),

        prefixIcon: Icon(
          iconData ?? Icons.search,
          color: const Color(0xff181B19),
        ),
        suffixIcon: suffixIcon,

        hintText: text,
        hintStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight(600),
          color: Color(0xff7C7C7C),
        ),
      ),
    );
  }
}
