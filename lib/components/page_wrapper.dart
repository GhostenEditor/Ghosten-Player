import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scaled_app/scaled_app.dart';

import '../constants.dart';
import '../providers/user_config.dart';
import 'theme_builder.dart';

class PageWrapper extends StatelessWidget {
  const PageWrapper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return kIsTV
        ? FocusTraversalGroup(
            policy: _TVTraversalPolicy(
              requestFocusCallback: (node, {alignmentPolicy, alignment, duration, curve}) {
                node.requestFocus();
                Scrollable.ensureVisible(
                  node.context!,
                  alignment: 0.8,
                  duration: duration ?? const Duration(milliseconds: 400),
                  curve: curve ?? Curves.easeOut,
                );
              },
            ),
            child: MediaQuery(data: MediaQuery.of(context).scale(), child: child),
          )
        : MediaQuery(
            data: MediaQuery.of(context)
                .scale()
                .copyWith(textScaler: _NoScaleTextScaler() /*, padding: const EdgeInsets.only(top: 36, bottom: 12)*/),
            child: ThemeBuilder(context.read<UserConfig>().themeColor, builder: (context) => child),
          );
  }
}

class _NoScaleTextScaler extends TextScaler {
  @override
  double scale(double fontSize) {
    return fontSize * textScaleFactor;
  }

  @override
  double get textScaleFactor => 1;
}

class _TVTraversalPolicy extends FocusTraversalPolicy with DirectionalFocusTraversalPolicyMixin {
  _TVTraversalPolicy({super.requestFocusCallback});

  @override
  bool inDirection(FocusNode currentNode, TraversalDirection direction) {
    final FocusScopeNode nearestScope = currentNode.nearestScope!;
    final FocusNode? focusedChild = nearestScope.focusedChild;
    final bool focused = super.inDirection(currentNode, direction);
    if (focused) {
      return focused;
    } else {
      final ListView? listView = focusedChild!.context!.findAncestorWidgetOfExactType<ListView>();
      if (listView != null) {
        switch ((listView.scrollDirection, direction)) {
          case (Axis.horizontal, TraversalDirection.left):
          case (Axis.horizontal, TraversalDirection.right):
          case (Axis.vertical, TraversalDirection.up):
          case (Axis.vertical, TraversalDirection.down):
            return focused;
          default:
            final FocusNode? parentNode = currentNode.nearestScope?.parent;
            if (parentNode != null) {
              return inDirection(parentNode, direction);
            }
        }
      }
      return focused;
    }
  }

  @override
  Iterable<FocusNode> sortDescendants(Iterable<FocusNode> descendants, FocusNode currentNode) {
    return descendants.toList();
  }
}
