import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ContainerConfigProvider.dart';

class RedBoxWidget extends StatelessWidget {
  const RedBoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ContainerConfigProvider>(context);

    return Container(
      width: provider.width,
      height: provider.height,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(provider.topRightRadius),
        ),
      ),
    );
  }
}