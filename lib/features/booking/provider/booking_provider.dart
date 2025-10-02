import 'package:flutter/widgets.dart';

class BookingProvider with ChangeNotifier {
  int selectIndex = -1;

  void setSelectIndex(int index) {
    selectIndex = index;
    notifyListeners();
  }
}
