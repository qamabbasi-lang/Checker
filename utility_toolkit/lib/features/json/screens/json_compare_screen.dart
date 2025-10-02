import 'dart:convert';
import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';

class JsonCompareScreen extends StatefulWidget {
	const JsonCompareScreen({super.key});

	@override
	State<JsonCompareScreen> createState() => _JsonCompareScreenState();
}

class _JsonCompareScreenState extends State<JsonCompareScreen> {
	final leftCtrl = TextEditingController();
	final rightCtrl = TextEditingController();
	List<String> differences = const [];
	String? error;

	void _compare() {
		try {
			final left = jsonDecode(leftCtrl.text);
			final right = jsonDecode(rightCtrl.text);
			final diffs = <String>[];
			void walk(String path, dynamic a, dynamic b) {
				if (a.runtimeType != b.runtimeType) {
					diffs.add('$path: type ${a.runtimeType} != ${b.runtimeType}');
					return;
				}
				if (a is Map && b is Map) {
					final keys = {...a.keys, ...b.keys};
					for (final k in keys) {
						walk('$path/$k', a[k], b[k]);
					}
				} else if (a is List && b is List) {
					final len = a.length > b.length ? a.length : b.length;
					for (var i = 0; i < len; i++) {
						final aa = i < a.length ? a[i] : null;
						final bb = i < b.length ? b[i] : null;
						walk('$path[$i]', aa, bb);
					}
				} else {
					if (a != b) diffs.add('$path: $a != $b');
				}
			}
			walk('', left, right);
			setState(() {
				differences = diffs;
				error = null;
			});
		} catch (e) {
			setState(() {
				error = 'Invalid JSON input(s)';
				differences = const [];
			});
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('JSON Compare')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(
					children: [
						Row(children: [
							Expanded(child: UtTextField(controller: leftCtrl, label: 'Left JSON')),
							const SizedBox(width: 12),
							Expanded(child: UtTextField(controller: rightCtrl, label: 'Right JSON')),
						]),
						Align(
							alignment: Alignment.centerRight,
							child: FilledButton(onPressed: _compare, child: const Text('Compare')),
						),
						if (error != null) Padding(
							padding: const EdgeInsets.symmetric(vertical: 8),
							child: Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
						),
						Expanded(
							child: ListView.builder(
								itemCount: differences.length,
								itemBuilder: (_, i) => ListTile(
									dense: true,
									title: Text(differences[i]),
								),
							),
						),
					],
				),
			),
		);
	}
}