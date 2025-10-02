import 'dart:convert';
import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';
import '../../../shared/widgets/ut_result_viewer.dart';

class Base64Screen extends StatefulWidget {
	const Base64Screen({super.key});

	@override
	State<Base64Screen> createState() => _Base64ScreenState();
}

class _Base64ScreenState extends State<Base64Screen> {
	final inputCtrl = TextEditingController();
	String encoded = '';
	String decoded = '';
	String? error;

	void _encode() {
		setState(() {
			encoded = base64Encode(utf8.encode(inputCtrl.text));
			error = null;
		});
	}

	void _decode() {
		try {
			final bytes = base64Decode(inputCtrl.text);
			setState(() {
				decoded = utf8.decode(bytes);
				error = null;
			});
		} catch (e) {
			setState(() {
				error = 'Invalid Base64 input';
			});
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Base64 Encode & Decode')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(
					children: [
						UtTextField(controller: inputCtrl, label: 'Enter text or base64'),
						Row(
							children: [
								Expanded(child: FilledButton(onPressed: _encode, child: const Text('Encode'))),
								const SizedBox(width: 12),
								Expanded(child: OutlinedButton(onPressed: _decode, child: const Text('Decode'))),
							],
						),
						if (error != null) Padding(
							padding: const EdgeInsets.symmetric(vertical: 8),
							child: Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
						),
						Expanded(
							child: ListView(
								children: [
									UtResultViewer(title: 'Encoded', result: encoded, suggestFileName: 'encoded.txt'),
									UtResultViewer(title: 'Decoded', result: decoded, suggestFileName: 'decoded.txt'),
								],
							),
						),
					],
				),
			),
		);
	}
}