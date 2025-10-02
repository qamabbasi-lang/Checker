import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
	const HomeScreen({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(
				title: const Text('Utility Toolkit'),
				centerTitle: true,
			),
			body: ListView(
				padding: const EdgeInsets.all(16),
				children: [
					_section(
						context,
						'Text Tools',
						[
							_Tool('URL Encode/Decode', '/text/url', Icons.link),
							_Tool('Base64 Encode/Decode', '/text/base64', Icons.code),
							_Tool('Text Case Conversion', '/text/case-convert', Icons.text_fields),
							_Tool('Find & Replace', '/text/find-replace', Icons.find_replace),
							_Tool('Regex Tester', '/text/regex', Icons.fact_check),
							_Tool('Markdown ↔ HTML', '/text/markdown-html', Icons.compare_arrows),
							_Tool('Word / Character Counter', '/text/word-counter', Icons.countertops),
							_Tool('String Difference', '/text/string-diff', Icons.difference),
							_Tool('Diff / Merge', '/text/diff-merge', Icons.merge_type),
						],
					),
					_section(
						context,
						'JSON Tools',
						[
							_Tool('JSON ↔ String', '/json/convert', Icons.swap_horiz),
							_Tool('JSON Compare', '/json/compare', Icons.compare_arrows),
						],
					),
					_section(
						context,
						'Image Tools',
						[
							_Tool('Open Image Tools', '/image/tools', Icons.image_outlined),
						],
					),
					_section(
						context,
						'Audio Tools',
						[
							_Tool('Open Audio Tools', '/audio/tools', Icons.audio_file_outlined),
						],
					),
					_section(
						context,
						'Video Tools',
						[
							_Tool('Open Video Tools', '/video/tools', Icons.video_file_outlined),
						],
					),
					_section(
						context,
						'Security Tools',
						[
							_Tool('Hash Generators', '/security/hash', Icons.password),
							_Tool('Encryption / Decryption', '/security/encrypt', Icons.lock),
							_Tool('JWT Encode / Decode', '/security/jwt', Icons.token),
						],
					),
					_section(
						context,
						'Miscellaneous Tools',
						[
							_Tool('QR Code Generator & Reader', '/misc/qr', Icons.qr_code),
							_Tool('Password Generator & Strength', '/misc/password', Icons.key),
						],
					),
				],
			),
		);
	}

	Widget _section(BuildContext context, String title, List<_Tool> tools) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Padding(
					padding: const EdgeInsets.symmetric(vertical: 8),
					child: Text(title, style: Theme.of(context).textTheme.titleLarge),
				),
				...tools.map((t) => Card(
					margin: const EdgeInsets.symmetric(vertical: 6),
					child: ListTile(
						leading: Icon(t.icon),
						title: Text(t.title),
						trailing: const Icon(Icons.chevron_right),
						onTap: () => Navigator.of(context).pushNamed(t.route),
					),
				)),
				const SizedBox(height: 12),
			],
		);
	}
}

class _Tool {
	final String title;
	final String route;
	final IconData icon;
	const _Tool(this.title, this.route, this.icon);
}