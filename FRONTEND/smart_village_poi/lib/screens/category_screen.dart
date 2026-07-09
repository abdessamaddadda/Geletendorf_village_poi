import 'package:flutter/material.dart';

import '../models/poi.dart';
import '../services/api_service.dart';

class CategoryScreen extends StatefulWidget {
  final String category;

  const CategoryScreen({super.key, required this.category});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final ApiService api = ApiService();

  List<POI> pois = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();

    loadCategory();
  }

  Future<void> loadCategory() async {
    pois = await api.getByCategory(widget.category);

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: pois.length,

              itemBuilder: (context, index) {
                final poi = pois[index];

                return Card(
                  margin: const EdgeInsets.all(10),

                  child: ListTile(
                    leading: const Icon(Icons.location_on, color: Colors.green),

                    title: Text(poi.name),

                    subtitle: Text(poi.address),

                    trailing: Text(poi.subcategory),
                  ),
                );
              },
            ),
    );
  }
}
