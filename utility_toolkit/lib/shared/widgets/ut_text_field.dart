import 'package:flutter/material.dart';

class UtTextField extends StatelessWidget {
	final TextEditingController controller;
	final String label;
	final int minLines;
	final int maxLines;
	final EdgeInsetsGeometry padding;
	const UtTextField({
		super.key,
		required this.controller,
		required this.label,
		this.minLines = 4,
		this.maxLines = 12,
		this.padding = const EdgeInsets.symmetric(vertical: 8),
	});

	@override
	Widget build(BuildContext context) {
		return Padding(
			padding: padding,
			child: TextField(
				controller: controller,
				minLines: minLines,
				maxLines: maxLines,
				decoration: InputDecoration(
					labelText: label,
					border: const OutlineInputBorder(),
				),
			),
		);
	}
}