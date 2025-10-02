import 'dart:convert';
import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';
import '../../../shared/widgets/ut_result_viewer.dart';

class HashScreen extends StatefulWidget {
	const HashScreen({super.key});

	@override
	State<HashScreen> createState() => _HashScreenState();
}

class _HashScreenState extends State<HashScreen> {
	final inputCtrl = TextEditingController();
	String md5 = '';
	String sha1 = '';
	String sha256 = '';
	String sha512 = '';

	void _hash() {
		final bytes = utf8.encode(inputCtrl.text);
		setState(() {
			md5 = crypto.md5.convert(bytes).toString();
			sha1 = crypto.sha1.convert(bytes).toString();
			sha256 = crypto.sha256.convert(bytes).toString();
			sha512 = crypto.sha512.convert(bytes).toString();
		});
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Hash Generators')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(
					children: [
						UtTextField(controller: inputCtrl, label: 'Enter text'),
						Align(
							alignment: Alignment.centerRight,
							child: FilledButton(onPressed: _hash, child: const Text('Generate')),
						),
						Expanded(
							child: ListView(
								children: [
									UtResultViewer(title: 'MD5', result: md5, suggestFileName: 'md5.txt'),
									UtResultViewer(title: 'SHA1', result: sha1, suggestFileName: 'sha1.txt'),
									UtResultViewer(title: 'SHA256', result: sha256, suggestFileName: 'sha256.txt'),
									UtResultViewer(title: 'SHA512', result: sha512, suggestFileName: 'sha512.txt'),
								],
							),
						),
					],
				),
			),
		);
	}
}