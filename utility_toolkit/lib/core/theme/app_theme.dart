import 'package:flutter/material.dart';

class AppTheme {
	static ThemeData get light => ThemeData(
			colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3B82F6)),
			useMaterial3: true,
			brightness: Brightness.light,
			visualDensity: VisualDensity.adaptivePlatformDensity,
		);

	static ThemeData get dark => ThemeData(
			colorScheme: ColorScheme.fromSeed(
				seedColor: const Color(0xFF60A5FA),
				brightness: Brightness.dark,
			),
			useMaterial3: true,
			visualDensity: VisualDensity.adaptivePlatformDensity,
		);
}