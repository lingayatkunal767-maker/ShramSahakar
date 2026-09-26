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
        
    map_code = """                    // MapTiler Map Preview
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: FlutterMap(
                          options: const MapOptions(
                            initialCenter: LatLng(19.087, 74.739),
                            initialZoom: 14.0,
                            interactionOptions: InteractionOptions(flags: InteractiveFlag.none),
                          ),
                          children: [
                            TileLayer(
                              urlTemplate: 'https://api.maptiler.com/maps/streets-v2/{z}/{x}/{y}.png?key=Mls35dXohsemHfInXx1P',
                            ),
                            const MarkerLayer(
                              markers: [
                                Marker(
                                  point: LatLng(19.087, 74.739),
                                  width: 40,
                                  height: 40,
                                  child: Icon(Icons.location_on, color: Color(0xFF006A61), size: 40),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),"""
                    
    c = re.sub(r"// A fallback layout map preview.*?child: const Center\(\s*child: Icon\(Icons\.map_outlined, color: Colors\.blueGrey, size: 32\),\s*\),\s*\),\s*\),", map_code, c, flags=re.DOTALL)
    
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(c)

filepath = 'lib/features/worker/views/worker_service_request_screen.dart'
add_imports(filepath)
replace_map_preview(filepath)
print("done worker_service_request_screen")
