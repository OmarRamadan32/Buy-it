import 'package:flutter/material.dart';

abstract final class AppSnackbar {


 static void showSnackBar(BuildContext context, {required String message}) {
  final scaffoldMessenger = ScaffoldMessenger.of(context);
  scaffoldMessenger.hideCurrentSnackBar();
  scaffoldMessenger.showSnackBar(
    SnackBar(
      backgroundColor: Colors.teal,
      duration: const Duration(seconds: 3),
      content: Text(message,style: TextStyle(fontWeight: FontWeight.bold),),
    ),
  );
}

}