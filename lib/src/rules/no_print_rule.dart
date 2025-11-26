import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/listener.dart';
import 'package:custom_lint_builder/custom_lint_builder.dart';

/// Lint rule that forbids using print() or debugPrint().
class NoPrintRule extends DartLintRule {
  const NoPrintRule()
      : super(
          code: const LintCode(
            name: 'no_print',
            problemMessage:
                'Avoid using print() or debugPrint(). Use a logger instead.',
          ),
        );

  @override
  void run(
    CustomLintResolver resolver,
    ErrorReporter reporter,
    CustomLintContext context,
  ) {
    // ✅ Correct for analyzer 6.x (returns a Future)
    resolver.getResolvedUnitResult().then((resolvedUnit) {
      // visitChildren expects an AstVisitor (GeneralizingAstVisitor works)
      resolvedUnit.unit.accept(_NoPrintVisitor(reporter, code));
    });
  }
}

/// Visits all method invocations and flags print()/debugPrint().
class _NoPrintVisitor extends GeneralizingAstVisitor<void> {
  final ErrorReporter reporter;
  final LintCode code;

  _NoPrintVisitor(this.reporter, this.code);

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final name = node.methodName.name;

    if (name == 'print' || name == 'debugPrint') {
      reporter.reportErrorForNode(code, node.methodName);
    }

    // continue visiting deeper nodes
    super.visitMethodInvocation(node);
  }
}
