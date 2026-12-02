import 'package:dasturnomi/src/core/const/appcolors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dasturnomi/src/features/admin/admin_home/provider/home_provider.dart';

class BuildHeroHeader extends StatelessWidget {
  const BuildHeroHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Manage samsa',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w900,
            color: darkText,
            fontFamily: 'Serif',
            height: 1.1,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Add and organize your menu',
          style: TextStyle(
            fontSize: 15,
            color: mutedText,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 18),
        ElevatedButton.icon(
          onPressed: () {
            context.read<HomeProvider>().showAddSamsaDialog(context);
          },
          icon: const Icon(Icons.add, size: 20, color: Colors.white),
          label: const Text(
            'Add samsa type',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryOrange,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),
      ],
    );
  }
}