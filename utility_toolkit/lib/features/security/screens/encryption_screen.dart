import 'dart:convert';
import 'dart:typed_data';
import 'package:crypto/crypto.dart' as crypto;
import 'package:encrypt/encrypt.dart' as enc;
import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';
import '../../../shared/widgets/ut_result_viewer.dart';

class EncryptionScreen extends StatefulWidget {
	const EncryptionScreen({super.key});

	@override
	State<EncryptionScreen> createState() => _EncryptionScreenState();
}

class _EncryptionScreenState extends State<EncryptionScreen> {
	final inputCtrl = TextEditingController();
	final passwordCtrl = TextEditingController();
	String cipherText = '';
	String plainText = '';
	String? error;

	enc.Key _deriveKey(String password) {
		final hash = crypto.sha256.convert(utf8.encode(password)).bytes;
		return enc.Key(Uint8List.fromList(hash));
	}

	void _encrypt() {
		try {
			final key = _deriveKey(passwordCtrl.text);
			final iv = enc.IV.fromLength(16);
			final aes = enc.Encrypter(enc.AES(key));
			setState(() {
				cipherText = aes.encrypt(inputCtrl.text, iv: iv).base64;
				error = null;
			});
		} catch (e) {
			setState(() => error = 'Encryption failed');
		}
	}

	void _decrypt() {
		try {
			final key = _deriveKey(passwordCtrl.text);
			final iv = enc.IV.fromLength(16);
			final aes = enc.Encrypter(enc.AES(key));
			setState(() {
				plainText = aes.decrypt(enc.Encrypted.fromBase64(inputCtrl.text), iv: iv);
				error = null;
			});
		} catch (e) {
			setState(() => error = 'Decryption failed');
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Encryption / Decryption (AES)')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(
					children: [
						TextField(
							controller: passwordCtrl,
							decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
						),
						const SizedBox(height: 8),
						UtTextField(controller: inputCtrl, label: 'Enter plaintext or base64 cipher'),
						Row(children: [
							Expanded(child: FilledButton(onPressed: _encrypt, child: const Text('Encrypt'))),
							const SizedBox(width: 12),
							Expanded(child: OutlinedButton(onPressed: _decrypt, child: const Text('Decrypt'))),
						]),
						if (error != null) Padding(
							padding: const EdgeInsets.symmetric(vertical: 8),
							child: Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
						),
						Expanded(
							child: ListView(
								children: [
									UtResultViewer(title: 'Cipher (Base64)', result: cipherText, suggestFileName: 'cipher.txt'),
									UtResultViewer(title: 'Plaintext', result: plainText, suggestFileName: 'plain.txt'),
								],
							),
						),
					],
				),
			),
		);
	}
}