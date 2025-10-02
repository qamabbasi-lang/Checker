import 'dart:convert';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';
import '../../../shared/widgets/ut_result_viewer.dart';

class JwtScreen extends StatefulWidget {
	const JwtScreen({super.key});

	@override
	State<JwtScreen> createState() => _JwtScreenState();
}

class _JwtScreenState extends State<JwtScreen> {
	final headerCtrl = TextEditingController(text: '{"alg":"HS256","typ":"JWT"}');
	final payloadCtrl = TextEditingController(text: '{"sub":"1234567890","name":"John Doe","admin":true}');
	final secretCtrl = TextEditingController(text: 'secret');
	final tokenCtrl = TextEditingController();

	String encoded = '';
	String decodedHeader = '';
	String decodedPayload = '';
	String? error;

	void _encode() {
		try {
			final header = jsonDecode(headerCtrl.text) as Map<String, dynamic>;
			final payload = jsonDecode(payloadCtrl.text) as Map<String, dynamic>;
			final jwt = JWT(
				payload,
				header: Header(
					algorithm: header['alg']?.toString() ?? 'HS256',
				),
			);
			setState(() {
				encoded = jwt.sign(SecretKey(secretCtrl.text));
				error = null;
			});
		} catch (e) {
			setState(() => error = 'Failed to encode JWT');
		}
	}

	void _decode() {
		try {
			final token = tokenCtrl.text.trim();
			final parts = token.split('.');
			if (parts.length != 3) throw Exception('Invalid token');
			decodedHeader = utf8.decode(base64Url.decode(base64Url.normalize(parts[0])));
			decodedPayload = utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
			setState(() => error = null);
		} catch (e) {
			setState(() => error = 'Failed to decode JWT');
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('JWT Encoder & Decoder')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: ListView(
					children: [
						Text('Encode', style: Theme.of(context).textTheme.titleLarge),
						const SizedBox(height: 8),
						UtTextField(controller: headerCtrl, label: 'Header JSON'),
						UtTextField(controller: payloadCtrl, label: 'Payload JSON'),
						TextField(
							controller: secretCtrl,
							decoration: const InputDecoration(labelText: 'Secret', border: OutlineInputBorder()),
						),
						const SizedBox(height: 8),
						FilledButton(onPressed: _encode, child: const Text('Encode JWT')),
						UtResultViewer(title: 'JWT', result: encoded, suggestFileName: 'token.jwt'),
						const Divider(height: 32),
						Text('Decode', style: Theme.of(context).textTheme.titleLarge),
						const SizedBox(height: 8),
						UtTextField(controller: tokenCtrl, label: 'JWT Token', minLines: 2, maxLines: 4),
						Row(children: [
							Expanded(child: FilledButton(onPressed: _decode, child: const Text('Decode JWT'))),
						]),
						if (error != null) Padding(
							padding: const EdgeInsets.symmetric(vertical: 8),
							child: Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
						),
						UtResultViewer(title: 'Header', result: decodedHeader, suggestFileName: 'header.json'),
						UtResultViewer(title: 'Payload', result: decodedPayload, suggestFileName: 'payload.json'),
					],
				),
			),
		);
	}
}