import 'package:analyzer/error/listener.dart'; // ✅ this adds ErrorReporter
import 'package:custom_lint_builder/custom_lint_builder.dart';

class SampleRule extends DartLintRule {
  const SampleRule() // ✅ make constructor const
      : super(
          code: const LintCode(
            name: 'sample_rule',
            problemMessage: 'This is a sample lint rule demonstration.',
          ),
        );

  @override
  void run(
    CustomLintResolver resolver,
    ErrorReporter reporter,
    CustomLintContext context,
  ) {
    // ✅ Example placeholder — no actual lint logic yet
  }
}
