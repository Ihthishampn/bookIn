
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:book_in/features/deatails_page/provider/detail_image.dart';
import 'package:book_in/features/deatails_page/widgets/detail_image_slider.dart';
import 'package:book_in/features/deatails_page/widgets/hotel_header.dart';
import 'package:book_in/features/deatails_page/widgets/amenities_section.dart';
import 'package:book_in/features/deatails_page/widgets/description_section.dart';
import 'package:book_in/features/deatails_page/widgets/booking_container.dart';

class DetailsScreen extends StatefulWidget {
  final List<String?> offers;
  final String price;
  final String description;
  final List<String> imageUrl;
  final String hotelName;

  const DetailsScreen({
    super.key,
    required this.imageUrl,
    required this.price,
    required this.description,
    required this.offers,
    required this.hotelName,
  });

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PageIndexProvider>().setIndex(0);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DetailImageSlider(
              imageUrl: widget.imageUrl,
              pageController: _pageController,
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HotelHeader(
                    hotelName: widget.hotelName,
                    price: widget.price,
                  ),
                  const SizedBox(height: 28),
                  AmenitiesSection(offers: widget.offers),
                  const SizedBox(height: 24),
                  DescriptionSection(description: widget.description),
                  const SizedBox(height: 24),
                  BookingContainer(
                    price: widget.price,
                    hotelName: widget.hotelName,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}