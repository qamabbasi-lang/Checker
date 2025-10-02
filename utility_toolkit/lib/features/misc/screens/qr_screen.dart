import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrScreen extends StatefulWidget {
	const QrScreen({super.key});

	@override
	State<QrScreen> createState() => _QrScreenState();
}

class _QrScreenState extends State<QrScreen> {
	final textCtrl = TextEditingController();
	String data = '';

	void _generate() {
		setState(() => data = textCtrl.text.trim());
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('QR Code Generator & Reader')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: ListView(children: [
					TextField(controller: textCtrl, decoration: const InputDecoration(labelText: 'Text', border: OutlineInputBorder())),
					const SizedBox(height: 8),
					FilledButton(onPressed: _generate, child: const Text('Generate')),
					const SizedBox(height: 16),
					if (data.isNotEmpty)
						Center(child: QrImageView(data: data, size: 200)),
					const SizedBox(height: 16),
					OutlinedButton.icon(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Scanner requires camera; stubbed for offline demo.'))); }, icon: const Icon(Icons.qr_code_scanner), label: const Text('Scan QR')),
				]),
			),
		);
	}
}