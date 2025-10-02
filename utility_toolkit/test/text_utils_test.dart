import 'dart:convert';
import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter_test/flutter_test.dart';
import 'package:utility_toolkit/shared/utils/text_utils.dart';

void main() {
	test('Text case conversions work as expected', () {
		const input = 'Hello world ExampleText';
		expect(TextUtils.toUpper(input), 'HELLO WORLD EXAMPLETEXT');
		expect(TextUtils.toLower(input), 'hello world exampletext');
		expect(TextUtils.toSnakeCase(input), 'hello_world_example_text');
		expect(TextUtils.toCamelCase(input), 'helloWorldExampletext');
	});

	test('Word and character counts are correct', () {
		const input = 'One  two\nthree\tfour';
		expect(TextUtils.countWords(input), 4);
		expect(TextUtils.countCharacters('á'), 1);
	});

	test('SHA256 hash is deterministic', () {
		const input = 'abc';
		final hash = crypto.sha256.convert(utf8.encode(input)).toString();
		expect(hash, 'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad');
	});
}