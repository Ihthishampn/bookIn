
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:book_in/features/deatails_page/provider/detail_image.dart';
import 'package:book_in/features/deatails_page/widgets/back_button_widget.dart';

class DetailImageSlider extends StatelessWidget {
  final List<String> imageUrl;
  final PageController pageController;

  const DetailImageSlider({
    super.key,
    required this.imageUrl,
    required this.pageController,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return  ClipRRect(
  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
  child: SizedBox(
    width: width,
    height: height / 2.2,
    child: Stack(
      children: [
        PageView.builder(
          controller: pageController,
          itemCount: imageUrl.length,
          onPageChanged: (value) {
            context.read<PageIndexProvider>().setIndex(value);
          },
          itemBuilder: (context, index) {
            return Stack(
              children: [
                Image.asset(
                  imageUrl[index],
                  width: width,
                  height: height / 2.2,
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.3),
                        Colors.transparent,
                        Colors.black.withOpacity(0.4),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        const SafeArea(child: BackButtonWidget()),
        Positioned(
          bottom: 20,
          left: 0,
          right: 0,
          child: Consumer<PageIndexProvider>(
            builder: (context, pageIndex, _) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(imageUrl.length, (index) {
                  bool isActive = pageIndex.currentIndex == index;
                  return AnimatedContainer(
                    width: isActive ? 24 : 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: isActive
                          ? Colors.white
                          : Colors.white.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(4),
                      boxShadow: isActive
                          ? [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    duration: const Duration(milliseconds: 300),
                  );
                }),
              );
            },
          ),
        ),
      ],
    ),
  ),
);
  }}