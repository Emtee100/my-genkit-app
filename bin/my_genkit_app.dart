import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:schemantic/schemantic.dart';

part 'my_genkit_app.g.dart';

@Schema()
abstract class $MenuSuggestionInput {
  String get theme;
}

@Schema()
abstract class $MenuOutput {
  String get theme;
  String get menuItem;
}

void main() async {
  final ai = Genkit(plugins: [googleAI()]);

  final menuSuggestionFlow = ai.defineFlow(
    name: 'menuSuggestionFlow',
    inputSchema: MenuSuggestionInput.$schema,
    outputSchema: MenuOutput.$schema,
    streamSchema: .string(),
    fn: (input, ctx) async {
      final stream = ai.generateStream(
        model: googleAI.gemini('gemini-2.5-flash'),
        prompt: 'Invent a menu item for a ${input.theme} themed restaurant.',
      );

      await for (final chunk in stream) {
        if (ctx.streamingRequested) {
          ctx.sendChunk(chunk.text);
        }
      }

      final response = await stream.onResult;
      return MenuOutput(theme: input.theme, menuItem: response.text);
    },
  );

  final response = menuSuggestionFlow.stream(
    MenuSuggestionInput(theme: 'bistro'),
  );

  await for (final chunk in response) {
    print('chunk: $chunk');
  }
}
