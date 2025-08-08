import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NoRecordFound extends StatelessWidget {
  const NoRecordFound({super.key, this.message = 'No record found'});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          'assets/undraw_empty.svg',
          height: 150,
          width: 150,
        ),
        const SizedBox(height: 16),
        Text(
          message,
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ],
    ));
  }
}
