import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_text_field.dart';
import '../../../shared/widgets/ut_result_viewer.dart';
import '../../../shared/utils/text_utils.dart';

class CaseConvertScreen extends StatefulWidget {
	const CaseConvertScreen({super.key});

	@override
	State<CaseConvertScreen> createState() => _CaseConvertScreenState();
}

class _CaseConvertScreenState extends State<CaseConvertScreen> {
	final inputCtrl = TextEditingController();
	String upper = '';
	String lower = '';
	String snake = '';
	String camel = '';

	void _convert() {
		final text = inputCtrl.text;
		setState(() {
			upper = TextUtils.toUpper(text);
			lower = TextUtils.toLower(text);
			snake = TextUtils.toSnakeCase(text);
			camel = TextUtils.toCamelCase(text);
		});
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Text Case Conversion')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(
					children: [
						UtTextField(controller: inputCtrl, label: 'Enter text'),
						Align(
							alignment: Alignment.centerRight,
							child: FilledButton.icon(
								icon: const Icon(Icons.play_arrow),
								label: const Text('Convert'),
								onPressed: _convert,
							),
						),
						Expanded(
							child: ListView(
								children: const <Widget>[],
							),
						),
						UtResultViewer(title: 'Uppercase', result: upper, suggestFileName: 'upper.txt'),
						UtResultViewer(title: 'Lowercase', result: lower, suggestFileName: 'lower.txt'),
						UtResultViewer(title: 'snake_case', result: snake, suggestFileName: 'snake.txt'),
						UtResultViewer(title: 'camelCase', result: camel, suggestFileName: 'camel.txt'),
					],
				),
			),
		);
	}
}