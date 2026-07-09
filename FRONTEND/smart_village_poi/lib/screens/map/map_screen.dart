import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../models/poi.dart';
import '../../services/api_service.dart';
import '../../utils/category_style.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final ApiService api = ApiService();

  final MapController mapController = MapController();

  List<POI> pois = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadPOIs();
  }

  Future<void> loadPOIs() async {
    try {
      pois = await api.getAllPOIs(limit: 500);

      print("==================================");
      print("POIs loaded: ${pois.length}");
      print("==================================");

      for (final p in pois.take(5)) {
        print("${p.name} -> ${p.latitude}, ${p.longitude}");
      }

      setState(() {
        loading = false;
      });
    } catch (e) {
      debugPrint("ERROR: $e");

      setState(() {
        loading = false;
      });
    }
  }

  void showPOI(POI poi) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: CategoryStyle.color(poi.category),
                      child: Icon(
                        CategoryStyle.icon(poi.category),
                        color: Colors.white,
                        size: 28,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Text(
                        poi.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.category),
                    title: const Text("Category"),
                    subtitle: Text(poi.category),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.location_on),
                    title: const Text("Address"),
                    subtitle: Text(
                      poi.address.isEmpty ? "Not available" : poi.address,
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.schedule),
                    title: const Text("Opening Hours"),
                    subtitle: Text(
                      poi.openingHours.isEmpty
                          ? "Not available"
                          : poi.openingHours,
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.phone),
                    title: const Text("Phone"),
                    subtitle: Text(
                      poi.phone.isEmpty ? "Not available" : poi.phone,
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.language),
                    title: const Text("Website"),
                    subtitle: Text(
                      poi.website.isEmpty ? "Not available" : poi.website,
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.my_location),
                    title: const Text("Coordinates"),
                    subtitle: Text("${poi.latitude}, ${poi.longitude}"),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);

                      // POI Details Screen
                    },
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text("View Details"),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Smart Village Map"), centerTitle: true),

      body: FlutterMap(
        mapController: mapController,

        options: const MapOptions(
          initialCenter: LatLng(48.1316676, 10.9938396),
          initialZoom: 14,
          minZoom: 12,
          maxZoom: 19,
        ),

        children: [
          TileLayer(
            urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            userAgentPackageName: "com.smartvillage.app",
          ),

          MarkerLayer(
            markers: pois.map((poi) {
              return Marker(
                width: 24,
                height: 24,

                point: LatLng(poi.latitude, poi.longitude),

                child: GestureDetector(
                  onTap: () => showPOI(poi),

                  child: Container(
                    width: 22,
                    height: 22,

                    decoration: BoxDecoration(
                      color: CategoryStyle.color(poi.category),

                      shape: BoxShape.circle,

                      border: Border.all(color: Colors.white, width: 2),

                      boxShadow: const [
                        BoxShadow(blurRadius: 3, color: Colors.black26),
                      ],
                    ),

                    child: Icon(
                      CategoryStyle.icon(poi.category),
                      color: Colors.white,
                      size: 12,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
