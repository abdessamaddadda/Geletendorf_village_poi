import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../models/poi.dart';
import '../../services/api_service.dart';
import '../../utils/category_style.dart';
import '../../services/map_service.dart';


class MapWidget extends StatefulWidget {
  const MapWidget({super.key});

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  final ApiService api = ApiService();
  
  final mapController = MapService.controller;

  List<POI> pois = [];

  bool loading = true;

  double zoom = 14;

  @override
  void initState() {
    super.initState();
    loadPOIs();
  }

  Future<void> loadPOIs() async {
    try {
      pois = await api.getAllPOIs(limit: 500);

      setState(() {
        loading = false;
      });
    } catch (e) {
      debugPrint(e.toString());

      setState(() {
        loading = false;
      });
    }
  }

  void zoomIn() {
    zoom++;

    mapController.move(
      mapController.camera.center,
      zoom,
    );
  }

  void zoomOut() {
    zoom--;

    mapController.move(
      mapController.camera.center,
      zoom,
    );
  }

  void goToVillage() {
    mapController.move(
      const LatLng(
        48.1316676,
        10.9938396,
      ),
      14,
    );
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
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor:
                          CategoryStyle.color(
                        poi.category,
                      ),
                      child: Icon(
                        CategoryStyle.icon(
                          poi.category,
                        ),
                        color: Colors.white,
                        size: 30,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Text(
                        poi.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                Card(
                  child: ListTile(
                    leading:
                        const Icon(Icons.category),
                    title:
                        const Text("Category"),
                    subtitle:
                        Text(poi.category),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading:
                        const Icon(Icons.place),
                    title:
                        const Text("Address"),
                    subtitle: Text(
                      poi.address.isEmpty
                          ? "Not available"
                          : poi.address,
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(
                        Icons.schedule),
                    title: const Text(
                        "Opening Hours"),
                    subtitle: Text(
                      poi.openingHours.isEmpty
                          ? "Not available"
                          : poi.openingHours,
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading:
                        const Icon(Icons.phone),
                    title:
                        const Text("Phone"),
                    subtitle: Text(
                      poi.phone.isEmpty
                          ? "Not available"
                          : poi.phone,
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(
                        Icons.language),
                    title:
                        const Text("Website"),
                    subtitle: Text(
                      poi.website.isEmpty
                          ? "Not available"
                          : poi.website,
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(
                        Icons.my_location),
                    title: const Text(
                        "Coordinates"),
                    subtitle: Text(
                      "${poi.latitude}, ${poi.longitude}",
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child:
                      ElevatedButton.icon(
                    onPressed: () {

                    },
                    icon: const Icon(
                        Icons.info),
                    label: const Text(
                        "View Details"),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
      @override
    Widget build(BuildContext context) {
      if (loading) {
        return const Center(child: CircularProgressIndicator());
      }

      return Stack(
        children: [
          /// ==========================
          /// MAP
          /// ==========================
          FlutterMap(
            mapController: mapController,
            options: MapOptions(
              initialCenter: const LatLng(48.1316676, 10.9938396),
              initialZoom: 14,
              minZoom: 13,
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
                    point: LatLng(poi.latitude, poi.longitude),

                    width: zoom >= 16 ? 35 : 20,
                    height: zoom >= 16 ? 35 : 20,

                    child: GestureDetector(
                      onTap: () => showPOI(poi),

                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,

                          shape: BoxShape.circle,

                          boxShadow: [
                            BoxShadow(color: Colors.black26, blurRadius: 5),
                          ],
                        ),

                        child: Icon(
                          CategoryStyle.icon(poi.category),

                          color: CategoryStyle.color(poi.category),

                          size: zoom >= 16 ? 22 : 14,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),

          /// ==========================
          /// Zoom +
          /// ==========================
          Positioned(
            right: 15,
            bottom: 140,

            child: FloatingActionButton.small(
              heroTag: "zoom+",

              onPressed: zoomIn,

              child: const Icon(Icons.add),
            ),
          ),

          /// ==========================
          /// Zoom -
          /// ==========================
          Positioned(
            right: 15,
            bottom: 80,

            child: FloatingActionButton.small(
              heroTag: "zoom-",

              onPressed: zoomOut,

              child: const Icon(Icons.remove),
            ),
          ),

          /// ==========================
          /// Center
          /// ==========================
          Positioned(
            right: 15,
            bottom: 20,

            child: FloatingActionButton.small(
              heroTag: "center",

              onPressed: goToVillage,

              child: const Icon(Icons.my_location),
            ),
          ),
        ],
      );
    }
  }
  }