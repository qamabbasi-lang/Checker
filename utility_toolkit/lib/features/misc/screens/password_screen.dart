import 'dart:math';
import 'package:flutter/material.dart';
import '../../../shared/widgets/ut_result_viewer.dart';

class PasswordScreen extends StatefulWidget {
	const PasswordScreen({super.key});

	@override
	State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
	int length = 16;
	bool useUpper = true;
	bool useLower = true;
	bool useDigits = true;
	bool useSymbols = true;
	String password = '';

	void _generate() {
		const upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
		const lower = 'abcdefghijklmnopqrstuvwxyz';
		const digits = '0123456789';
		const symbols = '!@#\$%^&*()_+-=[]{}|;:,.<>?';
		String pool = '';
		if (useUpper) pool += upper;
		if (useLower) pool += lower;
		if (useDigits) pool += digits;
		if (useSymbols) pool += symbols;
		if (pool.isEmpty) pool = lower;
		final rand = Random.secure();
		final chars = List.generate(length, (_) => pool[rand.nextInt(pool.length)]).join();
		setState(() => password = chars);
	}

	double _strength(String pwd) {
		int score = 0;
		if (pwd.length >= 8) score++;
		if (pwd.length >= 12) score++;
		if (RegExp(r'[A-Z]').hasMatch(pwd)) score++;
		if (RegExp(r'[a-z]').hasMatch(pwd)) score++;
		if (RegExp(r'[0-9]').hasMatch(pwd)) score++;
		if (RegExp(r'[!@#\$%^&*()_+\-=`~\[\]{}|;:\\"\',.<>/?]').hasMatch(pwd)) score++;
		return score / 6.0;
	}

	@override
	Widget build(BuildContext context) {
		final strength = _strength(password);
		return Scaffold(
			appBar: AppBar(title: const Text('Password Generator & Strength')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: ListView(children: [
					Row(children: [
						Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
							const Text('Length'),
							Slider(value: length.toDouble(), min: 6, max: 64, divisions: 58, label: length.toString(), onChanged: (v){ setState(()=> length = v.round()); }),
						])),
					]),
					Wrap(spacing: 12, children: [
						FilterChip(label: const Text('Uppercase'), selected: useUpper, onSelected: (v){ setState(()=> useUpper = v); }),
						FilterChip(label: const Text('Lowercase'), selected: useLower, onSelected: (v){ setState(()=> useLower = v); }),
						FilterChip(label: const Text('Digits'), selected: useDigits, onSelected: (v){ setState(()=> useDigits = v); }),
						FilterChip(label: const Text('Symbols'), selected: useSymbols, onSelected: (v){ setState(()=> useSymbols = v); }),
					]),
					const SizedBox(height: 8),
					FilledButton(onPressed: _generate, child: const Text('Generate')),
					const SizedBox(height: 12),
					UtResultViewer(title: 'Password', result: password, suggestFileName: 'password.txt'),
					const SizedBox(height: 12),
					LinearProgressIndicator(value: strength),
					Padding(padding: const EdgeInsets.only(top: 8), child: Text('Strength: ${(strength*100).round()}%')),
				]),
			),
		);
	}
}