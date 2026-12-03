import 'package:material_ui/material_ui.dart';

class GlobalVariable {
  GlobalVariable._();
  static final GlobalKey<NavigatorState> navState = GlobalKey<NavigatorState>();
  static BuildContext? get currentContext => navState.currentContext;
}
