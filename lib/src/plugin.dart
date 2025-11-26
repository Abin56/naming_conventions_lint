import 'package:custom_lint_builder/custom_lint_builder.dart';
import 'rules/sample_rule.dart';
import 'rules/no_print_rule.dart'; // ✅ Add this import

class NamingConventionsPlugin extends PluginBase {
  @override
  List<LintRule> getLintRules(CustomLintConfigs _) => [
        SampleRule(),
        NoPrintRule(), // ✅ Add this line
      ];
}
