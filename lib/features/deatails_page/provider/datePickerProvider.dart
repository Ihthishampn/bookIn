import 'package:flutter/material.dart';

class Datepickerprovider with ChangeNotifier {
  DateTime? startDate;
  DateTime? endDate;
  int diffOfDays = 1;
  int guest = 1;

  void setStartDate(DateTime date) {
    startDate = date;

    // Ensure end date is at least 1 day after start
    if (endDate != null &&
        endDate!.isBefore(startDate!.add(Duration(days: 1)))) {
      endDate = startDate!.add(Duration(days: 1));
      diffOfDays = 1;
    } else if (endDate != null) {
      diffOfDays = endDate!.difference(startDate!).inDays;
    }

    notifyListeners();
  }

  void setEndDate(DateTime date, BuildContext context) {
    if (startDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please select start date first")));
      return;
    }

    if (date.isBefore(startDate!.add(Duration(days: 1)))) {
      endDate = startDate!.add(Duration(days: 1));
      diffOfDays = 1;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("End date must be at least 1 day after start date"),
        ),
      );
    } else {
      endDate = date;
      diffOfDays = endDate!.difference(startDate!).inDays;
    }

    notifyListeners();
  }

  void setGuest(int count, BuildContext context) {
    if (count < 1 || count > 6) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Guests must be between 1 and 6")));
      return;
    }
    guest = count;
    notifyListeners();
  }
}
