import 'package:flutter/cupertino.dart';

extension ColorGradient on Color {
  Gradient toGradient() {
    return LinearGradient(colors: [this, this]);
  }
}
