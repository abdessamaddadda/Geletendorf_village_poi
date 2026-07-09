import 'package:flutter/material.dart';

import '../widgets/map/map_widget.dart';
import '../widgets/search/search_bar.dart';
import '../widgets/statistics/statistics_card.dart';
import '../widgets/category/category_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FA),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 15),

            /// Search
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: SearchBarWidget(),
            ),

            const SizedBox(height: 15),

            /// Map
            const Expanded(
              flex: 6,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: MapWidget(),
              ),
            ),

            const SizedBox(height: 15),

            /// Statistics
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: StatisticsCard(),
            ),

            const SizedBox(height: 15),

            /// Categories
            const Expanded(flex: 3, child: CategoryList()),
          ],
        ),
      ),
    );
  }
}
