import 'package:animate_do/animate_do.dart';
import 'package:dasturnomi/src/core/const/appcolors.dart';
import 'package:dasturnomi/src/features/admin/admin_home/provider/home_provider.dart';
import 'package:dasturnomi/src/features/admin/admin_home/widgets/TopAppBar.dart';
import 'package:dasturnomi/src/features/admin/admin_home/widgets/butom_nav.dart';
import 'package:dasturnomi/src/features/admin/admin_home/widgets/header_widget.dart';
import 'package:dasturnomi/src/features/admin/admin_home/widgets/samsa_iteem_card.dart';
import 'package:dasturnomi/src/features/admin/admin_home/widgets/state_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeProvider(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    FadeInDown(
                      duration: const Duration(milliseconds: 400),
                      child: buildTopAppBar(),
                    ),
                    const SizedBox(height: 24),
                    FadeInLeft(
                      duration: const Duration(milliseconds: 500),
                      delay: const Duration(milliseconds: 100),
                      child: const BuildHeroHeader(),
                    ),
                    const SizedBox(height: 24),
                    FadeInUp(
                      duration: const Duration(milliseconds: 500),
                      delay: const Duration(milliseconds: 200),
                      child: _buildStatsRow(provider),
                    ),
                    const SizedBox(height: 24),
                    FadeIn(
                      duration: const Duration(milliseconds: 500),
                      delay: const Duration(milliseconds: 300),
                      child: const Text(
                        'Your samsa types',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: darkText,
                          fontFamily: 'Serif',
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FadeInUp(
                      duration: const Duration(milliseconds: 500),
                      delay: const Duration(milliseconds: 350),
                      child: _buildSearchBar(provider),
                    ),
                    const SizedBox(height: 16),
                    _buildSamsaList(provider, context),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            BottomNav(
              currentTab: provider.currentTab,
              onTabChanged: (index) => provider.setTab(index),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow(HomeProvider provider) {
    return Row(
      children: [
        Expanded(
          child: StatCard(
            icon: Icons.layers_rounded,
            iconColor: accentAmber,
            title: '${provider.totalCount}',
            subtitle: 'Types',
          ),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: StatCard(
            icon: Icons.monetization_on_rounded,
            iconColor: accentAmber,
            topLabel: 'From',
            title: '13,000 UZS',
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar(HomeProvider provider) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5DDD3)),
      ),
      child: TextField(
        onChanged: provider.searchSamsas,
        decoration: const InputDecoration(
          hintText: 'Search by type or ingredient...',
          hintStyle: TextStyle(color: mutedText, fontSize: 14),
          prefixIcon: Icon(Icons.search, color: mutedText),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  Widget _buildSamsaList(HomeProvider provider, BuildContext context) {
    if (provider.isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: CircularProgressIndicator(color: primaryOrange),
        ),
      );
    }

    if (provider.filteredSamsas.isEmpty) {
      return FadeIn(
        child: const Center(
          child: Padding(
            padding: EdgeInsets.all(32.0),
            child: Text(
              'No samsa types found',
              style: TextStyle(color: mutedText, fontSize: 14),
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: provider.filteredSamsas.length,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final item = provider.filteredSamsas[index];
        return FadeInUp(
          duration: const Duration(milliseconds: 400),
          delay: Duration(milliseconds: 70 * (index < 6 ? index : 6)),
          child: SamsaItemCard(
            item: item,
            onEdit: () {},
            onDelete: () => provider.deleteSamsa(item.id),
          ),
        );
      },
    );
  }
}