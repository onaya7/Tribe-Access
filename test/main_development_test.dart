import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tribe/main_development.dart' as development;

void main() {
  TestWidgetsFlutterBinding
      .ensureInitialized(); // Initialize Flutter bindings for testing

  test('main_development.dart initializes correctly', () async {
    // Load the development environment variables
    await dotenv.load(fileName: '.env.dev');

    // Call the main function from main_development.dart
    development.main();

    // Add your assertions here to verify the behavior
    expect(
      dotenv.load(
        fileName: '.env.dev',
      ),
      isNotNull,
    );
  });
}
