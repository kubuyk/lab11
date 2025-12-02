import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ContainerConfigProvider.dart' show ContainerConfigProvider;

class SlidersSection extends StatelessWidget {
  const SlidersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ContainerConfigProvider>(context);

    return Column(
      children: [
        _buildControlRow("Width", provider.width, (val) => provider.width = val),
        _buildControlRow("Height", provider.height, (val) => provider.height = val),
        _buildControlRow("Radius (TR)", provider.topRightRadius, (val) => provider.topRightRadius = val),
      ],
    );
  }

  Widget _buildControlRow(String label, double value, ValueChanged<double> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$label: ${value.toStringAsFixed(1)}"),
          Slider(
            value: value,
            min: 0.0,
            max: 300.0,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}