import 'package:flutter/material.dart';

Widget genderLeading(BuildContext ctx, String gender) {
  return gender == 'female'
      ? CircleAvatar(
          backgroundColor: Colors.white,
          child: Image.asset('assets/girl.png'),
          radius: MediaQuery.of(ctx).size.width / 14,
        )
      : CircleAvatar(
          backgroundColor: Colors.white,
          child: Image.asset('assets/boy.png'),
          radius: MediaQuery.of(ctx).size.width / 14,
        );
}
