import re

file_path = 'lib/features/customer/views/booking_tracking_screen.dart'
with open(file_path, 'r', encoding='utf-8') as f:
    c = f.read()

c = c.replace("import 'package:google_maps_flutter/google_maps_flutter.dart';", "import 'package:flutter_map/flutter_map.dart';\nimport 'package:latlong2/latlong2.dart';")

marker_repl = """  final List<Marker> _markers = [
    Marker(
      point: _workerLocation,
      width: 40,
      height: 40,
      child: const Icon(Icons.location_on, color: Colors.blue, size: 40),
    ),
    Marker(
      point: _customerLocation,
      width: 40,
      height: 40,
      child: const Icon(Icons.location_on, color: Colors.green, size: 40),
    ),
  ];"""
c = re.sub(r"final Set<Marker> _markers = \{.*?\};", marker_repl, c, flags=re.DOTALL)

map_repl = """          FlutterMap(
            options: const MapOptions(
              initialCenter: LatLng(19.087, 74.739),
              initialZoom: 14.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://api.maptiler.com/maps/streets-v2/{z}/{x}/{y}.png?key=Mls35dXohsemHfInXx1P',
              ),
              MarkerLayer(markers: _markers),
            ],
          ),"""
c = re.sub(r"GoogleMap\(.*?\),", map_repl, c, flags=re.DOTALL)

with open(file_path, 'w', encoding='utf-8') as f:
    f.write(c)

print("done")
