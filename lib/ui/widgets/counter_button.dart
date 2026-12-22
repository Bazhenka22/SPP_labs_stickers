import 'package:flutter/material.dart';

class StepperRow extends StatelessWidget {
  final int count;
  final ValueChanged<int> change;
  const StepperRow(this.count, this.change, {super.key});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        onPressed: count > 1 ? () => change(count - 1) : null,
        icon: const Icon(Icons.remove),
      ),
      Text('$count'),
      IconButton(
        onPressed: () => change(count + 1),
        icon: const Icon(Icons.add),
      ),
    ],
  );
}
