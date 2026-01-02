import 'package:flutter/widgets.dart';

class VSpace extends StatelessWidget {
  final double height;

  const VSpace(this.height, {super.key});

  @override
  Widget build(BuildContext context) => SizedBox(height: height);
}
