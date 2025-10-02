import 'package:flutter/material.dart';

class ComingSoonScreen extends StatelessWidget {
	const ComingSoonScreen({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Media Tools')),
			body: const Center(
				child: Text('Media tools (Image/Audio/Video) coming soon in this build.'),
			),
		);
	}
}