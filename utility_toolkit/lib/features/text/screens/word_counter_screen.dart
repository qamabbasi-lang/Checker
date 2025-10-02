import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';
import '../../../shared/widgets/ut_result_viewer.dart';
import '../../../shared/utils/text_utils.dart';

class WordCounterScreen extends StatefulWidget {
	const WordCounterScreen({super.key});

	@override
	State<WordCounterScreen> createState() => _WordCounterScreenState();
}

class _WordCounterScreenState extends State<WordCounterScreen> {
	final inputCtrl = TextEditingController();
	int words = 0;
	int chars = 0;

	void _count() {
		setState(() {
			words = TextUtils.countWords(inputCtrl.text);
			chars = TextUtils.countCharacters(inputCtrl.text);
		});
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Word / Character Counter')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(
					children: [
						UtTextField(controller: inputCtrl, label: 'Enter text'),
						Align(
							alignment: Alignment.centerRight,
							child: FilledButton(onPressed: _count, child: const Text('Count')),
						),
						UtResultViewer(title: 'Words', result: words.toString(), suggestFileName: 'words.txt'),
						UtResultViewer(title: 'Characters', result: chars.toString(), suggestFileName: 'chars.txt'),
					],
				),
			),
		);
	}
}