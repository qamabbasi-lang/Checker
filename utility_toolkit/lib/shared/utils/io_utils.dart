import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class IoUtils {
	static Future<void> copyToClipboard(BuildContext context, String text) async {
		await Clipboard.setData(ClipboardData(text: text));
		if (context.mounted) {
			ScaffoldMessenger.of(context).showSnackBar(
				const SnackBar(content: Text('Copied to clipboard')),
			);
		}
	}

	static Future<void> shareText(String text) async {
		await Share.share(text);
	}

	static Future<void> saveTextFile(BuildContext context, String text, String fileName) async {
		final directory = await getApplicationDocumentsDirectory();
		final file = File('${directory.path}/$fileName');
		await file.writeAsString(text);
		if (context.mounted) {
			ScaffoldMessenger.of(context).showSnackBar(
				SnackBar(content: Text('Saved to ${file.path}')),
			);
		}
	}
}