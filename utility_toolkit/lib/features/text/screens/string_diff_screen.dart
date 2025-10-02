import 'package:diff_match_patch/diff_match_patch.dart';
import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';

class StringDiffScreen extends StatefulWidget {
	const StringDiffScreen({super.key});

	@override
	State<StringDiffScreen> createState() => _StringDiffScreenState();
}

class _StringDiffScreenState extends State<StringDiffScreen> {
	final leftCtrl = TextEditingController();
	final rightCtrl = TextEditingController();
	List<Diff> diffs = const [];

	void _compute() {
		final dmp = DiffMatchPatch();
		setState(() {
			diffs = dmp.diff(leftCtrl.text, rightCtrl.text);
		});
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('String Difference')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(children: [
					Row(children: [
						Expanded(child: UtTextField(controller: leftCtrl, label: 'Left')),
						const SizedBox(width: 12),
						Expanded(child: UtTextField(controller: rightCtrl, label: 'Right')),
					]),
					Align(alignment: Alignment.centerRight, child: FilledButton(onPressed: _compute, child: const Text('Diff'))),
					Expanded(
						child: ListView.builder(
							itemCount: diffs.length,
							itemBuilder: (_, i) {
								final d = diffs[i];
								Color bg;
								String label;
								switch (d.operation) {
									case DIFF_INSERT:
										bg = Colors.green.withOpacity(0.2);
										label = '+ ';
										break;
									case DIFF_DELETE:
										bg = Colors.red.withOpacity(0.2);
										label = '- ';
										break;
									case DIFF_EQUAL:
									default:
										bg = Colors.transparent;
										label = '  ';
								}
								return Container(
									color: bg,
									padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
									child: Text('$label${d.text}'),
								);
							},
						),
					),
				]),
			),
		);
	}
}