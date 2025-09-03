import 'package:flutter/material.dart';
import 'package:magazin_app/core/theme/app_colors.dart';

class HotelCard extends StatefulWidget {
  final String imageUrl;
  final String hotelName;
  const HotelCard({super.key, required this.imageUrl, required this.hotelName});

  @override
  State<HotelCard> createState() => _HotelCardState();
}

class _HotelCardState extends State<HotelCard> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 195,
      height: 231,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(widget.imageUrl, fit: BoxFit.cover),
          ),
          Positioned(
            bottom: 8,
            left: 8,
            right: 8,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  textAlign: TextAlign.center,
                  widget.hotelName,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.background,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
