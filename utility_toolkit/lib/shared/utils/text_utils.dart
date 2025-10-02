class TextUtils {
	static String toUpper(String input) => input.toUpperCase();
	static String toLower(String input) => input.toLowerCase();

	static String toSnakeCase(String input) {
		final spaced = input
			.replaceAllMapped(RegExp('([a-z0-9])([A-Z])'), (m) => '${m[1]} ${m[2]}')
			.replaceAll(RegExp('[\n\t]+'), ' ')
			.trim();
		return spaced.toLowerCase().replaceAll(RegExp('[^a-z0-9]+'), '_').replaceAll(RegExp('_+'), '_');
	}

	static String toCamelCase(String input) {
		final parts = input
			.replaceAllMapped(RegExp('([a-z0-9])([A-Z])'), (m) => '${m[1]} ${m[2]}')
			.toLowerCase()
			.split(RegExp('[^a-z0-9]+'))
			.where((e) => e.isNotEmpty)
			.toList();
		if (parts.isEmpty) return '';
		return parts.first + parts.skip(1).map((p) => p[0].toUpperCase() + p.substring(1)).join();
	}

	static int countCharacters(String input) => input.runes.length;
	static int countWords(String input) => input.trim().isEmpty ? 0 : input.trim().split(RegExp(r'\s+')).length;
}