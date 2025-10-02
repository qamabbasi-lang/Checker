import 'package:diff_match_patch/diff_match_patch.dart';
import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';
import '../../../shared/widgets/ut_result_viewer.dart';

class DiffMergeScreen extends StatefulWidget {
	const DiffMergeScreen({super.key});

	@override
	State<DiffMergeScreen> createState() => _DiffMergeScreenState();
}

class _DiffMergeScreenState extends State<DiffMergeScreen> {
	final baseCtrl = TextEditingController();
	final leftCtrl = TextEditingController();
	final rightCtrl = TextEditingController();
	String merged = '';

	void _merge() {
		final dmp = DiffMatchPatch();
		final patchLeft = dmp.patchMake(baseCtrl.text, leftCtrl.text);
		final patchRight = dmp.patchMake(baseCtrl.text, rightCtrl.text);

		String current = baseCtrl.text;
		final resLeft = dmp.patchApply(patchLeft, current);
		current = resLeft.first as String;
		final resRight = dmp.patchApply(patchRight, current);
		final resultText = resRight.first as String;

		setState(() {
			merged = resultText;
		});
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Diff / Merge Tool')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: ListView(children: [
					UtTextField(controller: baseCtrl, label: 'Base'),
					UtTextField(controller: leftCtrl, label: 'Left'),
					UtTextField(controller: rightCtrl, label: 'Right'),
					FilledButton(onPressed: _merge, child: const Text('Auto Merge')),
					const SizedBox(height: 8),
					UtResultViewer(title: 'Merged Result', result: merged, suggestFileName: 'merged.txt'),
				]),
			),
		);
	}
}