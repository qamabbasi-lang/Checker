import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';
import '../../../shared/widgets/ut_result_viewer.dart';

class FindReplaceScreen extends StatefulWidget {
	const FindReplaceScreen({super.key});

	@override
	State<FindReplaceScreen> createState() => _FindReplaceScreenState();
}

class _FindReplaceScreenState extends State<FindReplaceScreen> {
	final inputCtrl = TextEditingController();
	final findCtrl = TextEditingController();
	final replaceCtrl = TextEditingController();
	bool caseSensitive = true;
	bool useRegex = false;
	String output = '';

	void _apply() {
		final source = inputCtrl.text;
		final find = findCtrl.text;
		final replacement = replaceCtrl.text;
		if (find.isEmpty) {
			setState(() => output = source);
			return;
		}
		if (useRegex) {
			final regex = RegExp(find, caseSensitive: caseSensitive, multiLine: true);
			setState(() => output = source.replaceAll(regex, replacement));
		} else {
			if (caseSensitive) {
				setState(() => output = source.replaceAll(find, replacement));
			} else {
				final pattern = RegExp(RegExp.escape(find), caseSensitive: false);
				setState(() => output = source.replaceAll(pattern, replacement));
			}
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Find & Replace')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: ListView(
					children: [
						UtTextField(controller: inputCtrl, label: 'Input Text'),
						Row(children: [
							Expanded(child: TextField(controller: findCtrl, decoration: const InputDecoration(labelText: 'Find', border: OutlineInputBorder()))),
							const SizedBox(width: 12),
							Expanded(child: TextField(controller: replaceCtrl, decoration: const InputDecoration(labelText: 'Replace', border: OutlineInputBorder()))),
						]),
						Row(children: [
							Expanded(child: CheckboxListTile(value: caseSensitive, onChanged: (v){setState(()=> caseSensitive = v ?? true);}, title: const Text('Case sensitive'))),
							Expanded(child: CheckboxListTile(value: useRegex, onChanged: (v){setState(()=> useRegex = v ?? false);}, title: const Text('Use regex'))),
						]),
						FilledButton(onPressed: _apply, child: const Text('Apply')),
						UtResultViewer(title: 'Result', result: output, suggestFileName: 'find_replace.txt'),
					],
				),
			),
		);
	}
}