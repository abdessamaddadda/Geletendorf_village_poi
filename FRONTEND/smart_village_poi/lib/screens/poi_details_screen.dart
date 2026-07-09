import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/poi.dart';

class PoiDetailsScreen extends StatelessWidget {
  final POI poi;

  const PoiDetailsScreen({super.key, required this.poi});

  Future<void> _openWebsite() async {
    if (poi.website.isEmpty) return;

    final Uri url = Uri.parse(poi.website);

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _callPhone() async {
    if (poi.phone.isEmpty) return;

    final Uri phone = Uri.parse("tel:${poi.phone}");

    if (await canLaunchUrl(phone)) {
      await launchUrl(phone);
    }
  }

  Future<void> _openMaps() async {
    final Uri map = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=${poi.latitude},${poi.longitude}",
    );

    if (await canLaunchUrl(map)) {
      await launchUrl(map, mode: LaunchMode.externalApplication);
    }
  }

  Widget infoTile(IconData icon, String title, String value) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.green),
        title: Text(title),
        subtitle: Text(value.isEmpty ? "Not available" : value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(poi.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.location_on, size: 90, color: Colors.green),

          const SizedBox(height: 20),

          Center(
            child: Text(
              poi.name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 30),

          infoTile(Icons.category, "Category", poi.category),

          infoTile(Icons.place, "Address", poi.address),

          infoTile(Icons.phone, "Phone", poi.phone),

          infoTile(Icons.public, "Website", poi.website),

          infoTile(Icons.access_time, "Opening Hours", poi.openingHours),

          infoTile(
            Icons.gps_fixed,
            "Coordinates",
            "${poi.latitude}, ${poi.longitude}",
          ),

          const SizedBox(height: 20),

          ElevatedButton.icon(
            onPressed: _openMaps,
            icon: const Icon(Icons.map),
            label: const Text("Open in Google Maps"),
          ),

          const SizedBox(height: 10),

          ElevatedButton.icon(
            onPressed: _callPhone,
            icon: const Icon(Icons.phone),
            label: const Text("Call"),
          ),

          const SizedBox(height: 10),

          ElevatedButton.icon(
            onPressed: _openWebsite,
            icon: const Icon(Icons.language),
            label: const Text("Website"),
          ),
        ],
      ),
    );
  }
}
