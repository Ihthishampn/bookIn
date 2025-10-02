import 'package:flutter/material.dart';
import 'package:book_in/core/hotel_list.dart';

class HotelProvider with ChangeNotifier {
  List<Map<String, dynamic>> _filteredHotels = items;

  List<Map<String, dynamic>> get filteredHotels => _filteredHotels;

  void searchHotels(String query) {
    if (query.isEmpty) {
      _filteredHotels = items;
    } else {
      _filteredHotels = items.where((hotel) {
        final title = hotel['title'].toString().toLowerCase();
        return title.contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }
}
