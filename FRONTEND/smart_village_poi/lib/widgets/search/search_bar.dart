import 'package:flutter/material.dart';

import '../../models/poi.dart';
import '../../services/api_service.dart';

class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({super.key});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  final ApiService api = ApiService();

  final TextEditingController controller = TextEditingController();

  List<POI> results = [];

  bool loading = false;

  Future<void> search(String keyword) async {
    if (keyword.trim().isEmpty) {
      setState(() {
        results = [];
      });
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      results = await api.searchPOIs(keyword);
    } catch (e) {
      debugPrint(e.toString());
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          elevation: 4,
          borderRadius: BorderRadius.circular(20),
          child: TextField(
            controller: controller,
            onChanged: search,
            decoration: InputDecoration(
              hintText: "Search POIs...",
              prefixIcon: const Icon(Icons.search),
              suffixIcon: loading
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : controller.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        controller.clear();

                        setState(() {
                          results = [];
                        });
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
        ),

        if (results.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 8),
            constraints: const BoxConstraints(maxHeight: 250),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: results.length,
              itemBuilder: (context, index) {
                final poi = results[index];

                return ListTile(
                  leading: const Icon(Icons.location_on, color: Colors.green),
                  title: Text(poi.name),
                  subtitle: Text(poi.category),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    FocusScope.of(context).unfocus();

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(poi.name)));

                    /// المرحلة القادمة:
                    /// تحريك الخريطة إلى الـ POI
                    /// وفتح Bottom Sheet
                  },
                );
              },
            ),
          ),
      ],
    );
  }
}
