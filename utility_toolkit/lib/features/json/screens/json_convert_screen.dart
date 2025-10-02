import 'dart:convert';
import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';
import '../../../shared/widgets/ut_result_viewer.dart';

class JsonConvertScreen extends StatefulWidget {
	const JsonConvertScreen({super.key});

	@override
	State<JsonConvertScreen> createState() => _JsonConvertScreenState();
}

class _JsonConvertScreenState extends State<JsonConvertScreen> {
	final inputCtrl = TextEditingController();
	String jsonPretty = '';
	String compact = '';
	String? error;

	void _stringToJson() {
		try {
			final dynamic parsed = jsonDecode(inputCtrl.text);
			const encoder = JsonEncoder.withIndent('  ');
			setState(() {
				jsonPretty = encoder.convert(parsed);
				compact = jsonEncode(parsed);
				error = null;
			});
		} catch (e) {
			setState(() => error = 'Invalid JSON');
		}
	}

	void _jsonToString() {
		try {
			final dynamic parsed = jsonDecode(inputCtrl.text);
			setState(() {
				compact = jsonEncode(parsed);
				jsonPretty = compact;
				error = null;
			});
		} catch (e) {
			setState(() => error = 'Invalid JSON');
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('JSON ↔ String')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(
					children: [
						UtTextField(controller: inputCtrl, label: 'Enter JSON or string'),
						Row(children: [
							Expanded(child: FilledButton(onPressed: _stringToJson, child: const Text('Pretty Print'))),
							const SizedBox(width: 12),
							Expanded(child: OutlinedButton(onPressed: _jsonToString, child: const Text('Minify'))),
						]),
						if (error != null) Padding(
							padding: const EdgeInsets.symmetric(vertical: 8),
							child: Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
						),
						Expanded(
							child: ListView(
								children: [
									UtResultViewer(title: 'Pretty JSON', result: jsonPretty, suggestFileName: 'pretty.json'),
									UtResultViewer(title: 'Compact JSON', result: compact, suggestFileName: 'min.json'),
								],
							),
						),
					],
				),
			),
		);
	}
}