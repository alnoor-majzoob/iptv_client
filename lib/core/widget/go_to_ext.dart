import 'package:flutter/material.dart';

extension GoToExt on BuildContext {
  void goTo(Widget page) {
    Navigator.of(this).push(MaterialPageRoute(builder: (context) => page));
  }

  void goReplacement(Widget page) {
    Navigator.of(
      this,
    ).pushReplacement(MaterialPageRoute(builder: (context) => page));
  }
}
