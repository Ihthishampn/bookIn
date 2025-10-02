import 'package:flutter/widgets.dart';

class NavProvider with ChangeNotifier {
  int currentIndexNavBar = 0;

  void navIndexTracking(int index) {
    currentIndexNavBar = index;
    notifyListeners();
  }
}
