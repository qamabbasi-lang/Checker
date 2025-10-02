import 'package:flutter/material.dart';
import '../../features/home/home_screen.dart';
// Text tools
import '../../features/text/screens/url_encode_decode_screen.dart';
import '../../features/text/screens/base64_screen.dart';
import '../../features/text/screens/case_convert_screen.dart';
import '../../features/text/screens/find_replace_screen.dart';
import '../../features/text/screens/regex_tester_screen.dart';
import '../../features/text/screens/markdown_html_screen.dart';
import '../../features/text/screens/word_counter_screen.dart';
import '../../features/text/screens/string_diff_screen.dart';
import '../../features/text/screens/diff_merge_screen.dart';
// JSON tools
import '../../features/json/screens/json_convert_screen.dart';
import '../../features/json/screens/json_compare_screen.dart';
// Security tools
import '../../features/security/screens/hash_screen.dart';
import '../../features/security/screens/encryption_screen.dart';
import '../../features/security/screens/jwt_screen.dart';
// Misc
import '../../features/misc/screens/qr_screen.dart';
import '../../features/misc/screens/password_screen.dart';
// Media stubs
import '../../features/media/common/coming_soon_screen.dart';

class AppRouter {
	static const String initialRoute = '/';

	static Route<dynamic> onGenerateRoute(RouteSettings settings) {
		switch (settings.name) {
			case '/':
				return _material(const HomeScreen());
			// Text tools
			case '/text/url':
				return _material(const UrlEncodeDecodeScreen());
			case '/text/base64':
				return _material(const Base64Screen());
			case '/text/case-convert':
				return _material(const CaseConvertScreen());
			case '/text/find-replace':
				return _material(const FindReplaceScreen());
			case '/text/regex':
				return _material(const RegexTesterScreen());
			case '/text/markdown-html':
				return _material(const MarkdownHtmlScreen());
			case '/text/word-counter':
				return _material(const WordCounterScreen());
			case '/text/string-diff':
				return _material(const StringDiffScreen());
			case '/text/diff-merge':
				return _material(const DiffMergeScreen());
			// JSON tools
			case '/json/convert':
				return _material(const JsonConvertScreen());
			case '/json/compare':
				return _material(const JsonCompareScreen());
			// Security tools
			case '/security/hash':
				return _material(const HashScreen());
			case '/security/encrypt':
				return _material(const EncryptionScreen());
			case '/security/jwt':
				return _material(const JwtScreen());
			// Misc tools
			case '/misc/qr':
				return _material(const QrScreen());
			case '/misc/password':
				return _material(const PasswordScreen());
			// Media (stubs)
			case '/image/tools':
			case '/audio/tools':
			case '/video/tools':
				return _material(const ComingSoonScreen());
			default:
				return _material(
					Scaffold(
						appBar: AppBar(title: const Text('Not Found')),
						body: Center(child: Text('Route not found: ${settings.name}')),
					),
				);
		}
	}

	static MaterialPageRoute _material(Widget child) =>
			MaterialPageRoute(builder: (_) => child);
}