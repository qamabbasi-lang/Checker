import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';

class RegexTesterScreen extends StatefulWidget {
	const RegexTesterScreen({super.key});

	@override
	State<RegexTesterScreen> createState() => _RegexTesterScreenState();
}

class _RegexTesterScreenState extends State<RegexTesterScreen> {
	final inputCtrl = TextEditingController();
	final patternCtrl = TextEditingController();
	bool caseSensitive = true;
	List<RegExpMatch> matches = const [];
	String? error;

	void _test() {
		try {
			final regex = RegExp(patternCtrl.text, caseSensitive: caseSensitive, multiLine: true);
			setState(() {
				matches = regex.allMatches(inputCtrl.text).toList();
				error = null;
			});
		} catch (e) {
			setState(() {
				error = 'Invalid regex pattern';
				matches = const [];
			});
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Regex Tester & Extractor')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(children: [
					UtTextField(controller: inputCtrl, label: 'Input Text'),
					TextField(controller: patternCtrl, decoration: const InputDecoration(labelText: 'Regex Pattern', border: OutlineInputBorder())),
					Row(children:[
						Expanded(child: CheckboxListTile(value: caseSensitive, onChanged: (v){setState(()=> caseSensitive = v ?? true);}, title: const Text('Case sensitive'))),
					]),
					FilledButton(onPressed: _test, child: const Text('Test')),
					if (error != null) Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error))),
					Expanded(
						child: ListView.builder(
							itemCount: matches.length,
							itemBuilder: (_, i) {
								final m = matches[i];
								return ExpansionTile(
									title: Text('Match ${i+1}: ${m.group(0)}'),
									subtitle: Text('Range ${m.start}-${m.end}'),
									children: [
										for (var gi = 0; gi <= m.groupCount; gi++)
											ListTile(dense: true, title: Text('Group $gi: ${m.group(gi) ?? ''}')),
									],
								);
							},
						),
					),
				]),
			),
		);
	}
}