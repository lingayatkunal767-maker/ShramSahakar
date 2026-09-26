import 'package:flutter/material.dart';
import 'package:sih_app/core/widgets/voice_guide_wrapper.dart';
import 'package:sih_app/core/services/voice_navigation_service.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/customer_strings.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'inspection_in_progress_screen.dart';
import 'chat_screen.dart';

class BookingTrackingScreen extends StatefulWidget {
  const BookingTrackingScreen({super.key});

  @override
  State<BookingTrackingScreen> createState() => _BookingTrackingScreenState();
}

class _BookingTrackingScreenState extends State<BookingTrackingScreen> {
  static const LatLng _workerLocation = LatLng(19.0948, 74.7480);
  static const LatLng _customerLocation = LatLng(19.0800, 74.7300);

    final List<Marker> _markers = [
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
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildConfirmedBanner(),
            _buildMapCard(),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildWorkerCard(context),
                  const SizedBox(height: 16),
                  _buildActionButtons(context),
                  const SizedBox(height: 16),
                  _buildVisitDetails(),
                  const SizedBox(height: 16),
                  _buildRequestProgress(),
                  const SizedBox(height: 32),

                  // --- DEMO BUTTON (simulates worker arriving) ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFF59E0B)),
                    ),
                    child: Column(
                      children: [
                        Text('🔧 Demo Mode', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF92400E))),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const InspectionInProgressScreen())),
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF59E0B), foregroundColor: Colors.white),
                            child: Text(languageProvider.customerStrings.simulateWorkerArrived, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF4B2183)),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(languageProvider.customerStrings.requests, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
      actions: [
        IconButton(icon: const Icon(Icons.notifications_none, color: Color(0xFF4B2183)), onPressed: () {}),
        const CircleAvatar(radius: 16, backgroundColor: Color(0xFF4B2183), child: Icon(Icons.person, color: Colors.white, size: 18)),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildConfirmedBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: const Color(0xFF16A34A),
      child: Column(
        children: [
          const Icon(Icons.check_circle, color: Colors.white, size: 28),
          const SizedBox(height: 8),
          Text(languageProvider.customerStrings.yourVisitIsConfirmed, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
          Text('Ramesh Patil will visit you for inspection.', style: GoogleFonts.inter(fontSize: 12, color: Colors.white70)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.check_circle, color: Colors.white, size: 14),
                const SizedBox(width: 6),
                Text('₹100 Visiting Charge — PAID', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapCard() {
    return SizedBox(
      height: 200,
      child: Stack(
        children: [
          FlutterMap(
            options: const MapOptions(
              initialCenter: LatLng(19.087, 74.739),
              initialZoom: 14.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://api.maptiler.com/maps/streets-v2/256/{z}/{x}/{y}.png?key=Mls35dXohsemHfInXx1P',
                userAgentPackageName: 'com.example.sih_app',
              ),
              MarkerLayer(markers: _markers),
            ],
          ),
          Positioned(
            bottom: 12,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 4)]),
              child: Row(
                children: [
                  const Icon(Icons.directions_car, color: Color(0xFF4B2183), size: 18),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(languageProvider.customerStrings.workerIsOnTheWay, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF4B5563))),
                      Text('ETA: 12 min', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                    ],
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(languageProvider.customerStrings.distance, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF4B5563))),
                      Text('2.4 km', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkerCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Row(
        children: [
          CircleAvatar(radius: 28, backgroundColor: Colors.grey[200], child: const Icon(Icons.person, color: Colors.grey, size: 30)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Ramesh Patil', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                    Row(children: [
                      const Icon(Icons.star, color: Color(0xFFF59E0B), size: 14),
                      const SizedBox(width: 4),
                      Text('4.8', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
                    ]),
                  ],
                ),
                Text('Plumber · Shivshakti Kamgar Seva Society', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 12),
                      const SizedBox(width: 4),
                      Text(languageProvider.customerStrings.verifiedWorker, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF166534))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _actionBtn(context, Icons.chat_bubble_outline, 'Chat', () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen(workerName: 'Ramesh Kumar')));
        }),
        _actionBtn(context, Icons.sms_outlined, 'SMS', () => _showSnack(context, 'Opening SMS...')),
        _actionBtn(context, Icons.phone_outlined, 'Call', () => _showSnack(context, 'Calling Ramesh...')),
        _actionBtn(context, Icons.location_on, 'Track', () => _showSnack(context, 'Live tracking active'), active: true),
      ],
    );
  }

  Widget _actionBtn(BuildContext context, IconData icon, String label, VoidCallback onTap, {bool active = false}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: active ? const Color(0xFF4B2183) : const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 22, color: active ? Colors.white : const Color(0xFF4B5563)),
          ),
          const SizedBox(height: 6),
          Text(label, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563), fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildVisitDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(languageProvider.customerStrings.visitDetails, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
              Text('ID: #SRV-9082', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
            ],
          ),
          const SizedBox(height: 16),
          _detailRow(Icons.build_outlined, 'Service required\nKitchen sink is leaking.'),
          const SizedBox(height: 12),
          _detailRow(Icons.calendar_today_outlined, 'Scheduled for\nToday, 6:00 PM'),
          const SizedBox(height: 12),
          _detailRow(Icons.location_on_outlined, 'Location\nAhmednagar, Maharashtra'),
          const Divider(height: 24, color: Color(0xFFE5E7EB)),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(languageProvider.customerStrings.visitingCharge, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
            Row(children: [
              Text('₹100', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF16A34A))),
              const SizedBox(width: 4),
              const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 16),
            ]),
          ]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(languageProvider.customerStrings.serviceAmount, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
            Text(languageProvider.customerStrings.notEstimatedYet, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF9CA3AF))),
          ]),
        ],
      ),
    );
  }

  Widget _detailRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: const Color(0xFF4B5563)),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151), height: 1.4))),
      ],
    );
  }

  Widget _buildRequestProgress() {
    final steps = [
      {'label': 'Request Sent', 'sub': '4:15 PM', 'done': true, 'active': false},
      {'label': 'Worker Accepted', 'sub': '4:20 PM', 'done': true, 'active': false},
      {'label': '₹100 Paid', 'sub': '4:22 PM', 'done': true, 'active': false},
      {'label': 'Worker On The Way', 'sub': 'ETA: 6:00 PM', 'done': false, 'active': true},
      {'label': 'Worker Arrived', 'sub': '', 'done': false, 'active': false},
      {'label': 'Inspection', 'sub': '', 'done': false, 'active': false},
      {'label': 'Estimate', 'sub': '', 'done': false, 'active': false},
      {'label': 'Service', 'sub': '', 'done': false, 'active': false},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(languageProvider.customerStrings.requestProgress, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 16),
          ...List.generate(steps.length, (i) {
            final s = steps[i];
            final isDone = s['done'] as bool;
            final isActive = s['active'] as bool;
            final isLast = i == steps.length - 1;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: isDone ? const Color(0xFF16A34A) : isActive ? const Color(0xFF1E3A8A) : const Color(0xFFF3F4F6),
                        shape: BoxShape.circle,
                        border: isActive ? Border.all(color: const Color(0xFF1E3A8A), width: 2) : null,
                      ),
                      child: isDone
                          ? const Icon(Icons.check, color: Colors.white, size: 14)
                          : isActive
                              ? const Icon(Icons.radio_button_checked, color: Colors.white, size: 14)
                              : Center(child: Text('${i + 1}', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF9CA3AF)))),
                    ),
                    if (!isLast) Container(width: 2, height: 28, color: isDone ? const Color(0xFF16A34A) : const Color(0xFFE5E7EB)),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s['label'] as String,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: (isDone || isActive) ? FontWeight.w600 : FontWeight.w400,
                            color: (isDone || isActive) ? const Color(0xFF111827) : const Color(0xFF9CA3AF),
                          ),
                        ),
                        if ((s['sub'] as String).isNotEmpty)
                          Text(s['sub'] as String, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFE5E7EB)))),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home_outlined, 'Home', false),
            _navItem(Icons.calendar_today_outlined, 'Bookings', false),
            ListenableBuilder(
      listenable: VoiceNavigationService.instance,
      builder: (context, _) {
        final isActive = VoiceNavigationService.instance.isVoiceNavigationActive;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const VoiceGuide(featureKey: 'booking_tracking'),
            GestureDetector(
              onTap: () => VoiceNavigationService.instance.toggleVoiceNavigation('booking_tracking'),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isActive ? Colors.green : const Color(0xFF4B2183), 
                  shape: BoxShape.circle
                ),
                child: Icon(isActive ? Icons.record_voice_over : Icons.voice_over_off, color: Colors.white, size: 24),
              ),
            ),
          ],
        );
      },
    ),
            _navItem(Icons.location_on_outlined, 'Tracking', true),
            _navItem(Icons.person_outline, 'Profile', false),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool active) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: active ? const Color(0xFF4B2183) : const Color(0xFF9CA3AF), size: 22),
        const SizedBox(height: 4),
        Text(label, style: GoogleFonts.inter(fontSize: 10, color: active ? const Color(0xFF4B2183) : const Color(0xFF9CA3AF), fontWeight: active ? FontWeight.w600 : FontWeight.w400)),
      ],
    );
  }

  void _showSnack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
