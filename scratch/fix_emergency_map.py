import re

with open('lib/features/worker/views/worker_emergency_request_screen.dart', 'r', encoding='utf-8') as f:
    c = f.read()

replacement = """  Widget _buildMapCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Location Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Icon(Icons.location_on_rounded, color: Color(0xFFBA1A1A), size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.customerLocation,
                        style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF0F172A)),
                      ),
                      Text(
                        s.greenwoodHeightsOnly,
                        style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF64748B)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Color(0xFF94A3B8), size: 20),
              ],
            ),
          ),
          // MapTiler Live Map
          SizedBox(
            height: 180,
            width: double.infinity,
            child: FlutterMap(
              options: const MapOptions(
                initialCenter: LatLng(19.087, 74.739),
                initialZoom: 15.0,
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
                      child: Icon(Icons.location_on, color: Color(0xFFBA1A1A), size: 40),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }"""

c = re.sub(r"  Widget _buildMapCard\(\) \{.*?// ── Contact Buttons", replacement + "\n\n  // ── Contact Buttons", c, flags=re.DOTALL)

with open('lib/features/worker/views/worker_emergency_request_screen.dart', 'w', encoding='utf-8') as f:
    f.write(c)

print("done")
