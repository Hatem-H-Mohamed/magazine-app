import 'package:flutter/material.dart';
import 'package:magazin_app/core/app_assets/app_assets.dart';
import 'package:magazin_app/core/theme/app_colors.dart';
import 'package:magazin_app/features/home/widgets/hotel_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Text(
                    textAlign: TextAlign.center,
                    'Available Hotels',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.background,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Expanded(
                child: GridView(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 195 / 231,
                  ),
                  children: [
                    HotelCard(imageUrl: AppAssets.image1, hotelName: 'Hotel 1'),
                    HotelCard(imageUrl: AppAssets.image1, hotelName: 'Hotel 2'),
                    HotelCard(imageUrl: AppAssets.image2, hotelName: 'Hotel 3'),
                    HotelCard(imageUrl: AppAssets.image2, hotelName: 'Hotel 4'),
                    HotelCard(imageUrl: AppAssets.image1, hotelName: 'Hotel 5'),
                    HotelCard(imageUrl: AppAssets.image1, hotelName: 'Hotel 6'),
                    HotelCard(imageUrl: AppAssets.image2, hotelName: 'Hotel 7'),
                    HotelCard(imageUrl: AppAssets.image2, hotelName: 'Hotel 8'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
