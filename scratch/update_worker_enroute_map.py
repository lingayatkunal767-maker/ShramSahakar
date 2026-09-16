import re

def add_imports(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        c = f.read()
    if "import 'package:flutter_map/flutter_map.dart';" not in c:
        c = c.replace("import 'package:flutter/material.dart';", "import 'package:flutter/material.dart';\nimport 'package:flutter_map/flutter_map.dart';\nimport 'package:latlong2/latlong2.dart';")
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(c)

def replace_map_preview(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        c = f.read()
        
    map_code = """  Widget _buildMapCard() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          // MapTiler Live Map
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: FlutterMap(
                options: const MapOptions(
                  initialCenter: LatLng(19.0835, 74.7345),
                  initialZoom: 14.5,
                ),
                children: [
                  TileLayer(
                    urlTemplate: 'https://api.maptiler.com/maps/streets-v2/{z}/{x}/{y}.png?key=Mls35dXohsemHfInXx1P',
                  ),
                  const MarkerLayer(
                    markers: [
                      Marker(
                        point: LatLng(19.080, 74.730),
                        width: 40,
                        height: 40,
                        child: Icon(Icons.motorcycle, color: Color(0xFF6B21A8), size: 32),
                      ),
                      Marker(
                        point: LatLng(19.087, 74.739),
                        width: 40,
                        height: 40,
                        child: Icon(Icons.location_on, color: Color(0xFFBA1A1A), size: 40),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // ETA Pill
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 4, offset: const Offset(0, 2)),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(color: Color(0xFF006A61), shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    s.eta1022AM,
                    style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                  ),
                ],
              ),
            ),
          ),"""
                    
    c = re.sub(r"  Widget _buildMapCard\(\) \{.*?// Google Maps Pill", map_code + "\n          // Google Maps Pill", c, flags=re.DOTALL)
    
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(c)

filepath = 'lib/features/worker/views/worker_enroute_screen.dart'
add_imports(filepath)
replace_map_preview(filepath)
print("done worker_enroute_screen")
