import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';
import '../../../shared/widgets/ut_result_viewer.dart';

class UrlEncodeDecodeScreen extends StatefulWidget {
	const UrlEncodeDecodeScreen({super.key});

	@override
	State<UrlEncodeDecodeScreen> createState() => _UrlEncodeDecodeScreenState();
}

class _UrlEncodeDecodeScreenState extends State<UrlEncodeDecodeScreen> {
	final inputCtrl = TextEditingController();
	String encoded = '';
	String decoded = '';

	void _encode() {
		setState(() {
			encoded = Uri.encodeFull(inputCtrl.text);
		});
	}

	void _decode() {
		setState(() {
			decoded = Uri.decodeFull(inputCtrl.text);
		});
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('URL Encode & Decode')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(
					children: [
						UtTextField(controller: inputCtrl, label: 'Enter text or URL'),
						Row(
							children: [
								Expanded(
									child: FilledButton.icon(
										icon: const Icon(Icons.lock_open),
										label: const Text('Encode'),
										onPressed: _encode,
									),
								),
								const SizedBox(width: 12),
								Expanded(
									child: OutlinedButton.icon(
										icon: const Icon(Icons.lock_reset),
										label: const Text('Decode'),
										onPressed: _decode,
									),
								),
							],
						),
						const SizedBox(height: 8),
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