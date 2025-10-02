import 'package:flutter/material.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:html2md/html2md.dart' as html2md;
import '../../../shared/widgets/ut_text_field.dart';
import '../../../shared/widgets/ut_result_viewer.dart';

class MarkdownHtmlScreen extends StatefulWidget {
	const MarkdownHtmlScreen({super.key});

	@override
	State<MarkdownHtmlScreen> createState() => _MarkdownHtmlScreenState();
}

class _MarkdownHtmlScreenState extends State<MarkdownHtmlScreen> {
	final inputCtrl = TextEditingController();
	String html = '';
	String markdown = '';

	void _toHtml() {
		setState(() {
			html = md.markdownToHtml(inputCtrl.text);
		});
	}

	void _toMarkdown() {
		setState(() {
			markdown = html2md.convert(inputCtrl.text);
		});
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Markdown ↔ HTML')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(children: [
					UtTextField(controller: inputCtrl, label: 'Enter Markdown or HTML'),
					Row(children:[
						Expanded(child: FilledButton(onPressed: _toHtml, child: const Text('Markdown → HTML'))),
						const SizedBox(width: 12),
						Expanded(child: OutlinedButton(onPressed: _toMarkdown, child: const Text('HTML → Markdown'))),
					]),
					Expanded(child: ListView(children: [
						UtResultViewer(title: 'HTML', result: html, suggestFileName: 'output.html'),
						UtResultViewer(title: 'Markdown', result: markdown, suggestFileName: 'output.md'),
					])),
				]),
			),
		);
	}
}