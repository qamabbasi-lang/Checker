import 'package:flutter/material.dart';
import '../utils/io_utils.dart';

class UtResultViewer extends StatelessWidget {
	final String title;
	final String result;
	final String? suggestFileName;
	const UtResultViewer({
		super.key,
		required this.title,
		required this.result,
		this.suggestFileName,
	});

	@override
	Widget build(BuildContext context) {
		return Card(
			margin: const EdgeInsets.symmetric(vertical: 8),
			child: Padding(
				padding: const EdgeInsets.all(12),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						Row(
							children: [
								Expanded(child: Text(title, style: Theme.of(context).textTheme.titleMedium)),
								IconButton(
									tooltip: 'Copy',
									icon: const Icon(Icons.copy),
									onPressed: () => IoUtils.copyToClipboard(context, result),
								),
								IconButton(
									tooltip: 'Share',
									icon: const Icon(Icons.share),
									onPressed: () => IoUtils.shareText(result),
								),
								IconButton(
									tooltip: 'Save',
									icon: const Icon(Icons.save_alt),
									onPressed: () => IoUtils.saveTextFile(context, result, suggestFileName ?? 'result.txt'),
								),
							],
						),
						const SizedBox(height: 8),
						Container(
							width: double.infinity,
							padding: const EdgeInsets.all(12),
							decoration: BoxDecoration(
								border: Border.all(color: Theme.of(context).dividerColor),
								borderRadius: BorderRadius.circular(8),
							),
							child: SelectableText(result.isEmpty ? '—' : result),
						),
					],
				),
			),
		);
	}
}