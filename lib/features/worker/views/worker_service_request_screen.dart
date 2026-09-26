import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../home/views/worker_home_screen.dart';
import 'worker_decline_request_screen.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';
import '../../../core/widgets/voice_guide_wrapper.dart';

class WorkerServiceRequestScreen extends StatelessWidget {
  final Map<String, dynamic> worker;
  final String scheduledDate;
  final String scheduledTime;
  final String problem;

  const WorkerServiceRequestScreen({
    super.key,
    required this.worker,
    required this.scheduledDate,
    required this.scheduledTime,
    required this.problem,
  });

  // Changed to GoogleFonts.inter to match the rest of the app and fix ₹ symbol rendering.
  TextStyle _appText({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
    FontStyle? fontStyle,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
      fontStyle: fontStyle,
    );
  }

  WorkerStrings get s => languageProvider.strings;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        return _buildContent(context);
      },
    );
  }

  Widget _buildContent(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const VoiceGuide(featureKey: 'worker_service_request_screen'),
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    _buildTopTags(),
                    const SizedBox(height: 16),
                    _buildScheduleConflictCard(),
                    const SizedBox(height: 16),
                    _buildServiceHeaderCard(),
                    const SizedBox(height: 24),
                    _buildCustomerRequestSection(),
                    const SizedBox(height: 24),
                    _buildVisitingFeeCard(),
                    const SizedBox(height: 16),
                    _buildAdvisoryNote(),
                    const SizedBox(height: 32),
                    _buildBottomDock(context),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FB).withValues(alpha: 0.95),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: Color(0xFF191C1E)),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  languageProvider.strings.newRequest,
                  style: _appText(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF191C1E),
                    letterSpacing: -0.45,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFF006A61),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      s.coopDispatch8492,
                      style: _appText(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF4C4452),
                        letterSpacing: 0.44,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Stack(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: const Icon(Icons.notifications_none, size: 24, color: Color(0xFF191C1E)),
              ),
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF6B21A8),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopTags() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1DBFF),
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.flash_on, size: 11, color: Color(0xFF2D0050)),
                      const SizedBox(width: 4),
                      Text(
                        languageProvider.strings.newCall,
                        style: _appText(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF2D0050),
                          letterSpacing: 0.275,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  s.recd3mAgo,
                  style: _appText(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF4C4452),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFFFFDAD6).withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(9999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.timer_outlined, size: 11, color: Color(0xFFBA1A1A)),
                const SizedBox(width: 4),
                Text(
                  s.expiresIn1141,
                  style: _appText(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFBA1A1A),
                    letterSpacing: 0.13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleConflictCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFDAD6).withValues(alpha: 0.4),
        border: Border.all(color: const Color(0xFFFFDAD6)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2.0),
            child: Icon(Icons.warning_amber_rounded, size: 16, color: Color(0xFFBA1A1A)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      languageProvider.strings.scheduleConflict,
                      style: _appText(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFBA1A1A),
                        letterSpacing: 0.325,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFBA1A1A),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        languageProvider.strings.scheduleOverlap,
                        style: _appText(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.44,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    style: _appText(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF191C1E),
                      height: 1.5,
                    ),
                    children: [
                      TextSpan(text: s.alreadyHaveActiveBooking),
                      TextSpan(
                        text: s.time10to1115,
                        style: _appText(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: s.booking7921Overlap),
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

  Widget _buildServiceHeaderCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1DBFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.plumbing, color: Color(0xFF6B21A8), size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      languageProvider.strings.plumbingService,
                      style: _appText(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF191C1E),
                      ),
                    ),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Icon(Icons.verified, size: 11, color: Color(0xFF006A61)),
                        const SizedBox(width: 4),
                        Text(
                          languageProvider.strings.coopDispatch,
                          style: _appText(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF006A61),
                            letterSpacing: 0.55,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF86F2E4),
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.near_me, size: 11, color: Color(0xFF006F66)),
                    const SizedBox(width: 4),
                    Text(
                      s.distance2_4km,
                      style: _appText(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF006F66),
                        letterSpacing: 0.44,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F4F6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.person_outline, size: 13, color: Color(0xFF4C4452)),
                        const SizedBox(width: 6),
                        Text(languageProvider.strings.customer, style: _appText(fontSize: 12, color: const Color(0xFF4C4452))),
                      ],
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Flexible(
                            child: Text(
                              s.amitSharma,
                              style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.verified, size: 11, color: Color(0xFF006A61)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 13, color: Color(0xFF4C4452)),
                        const SizedBox(width: 6),
                        Text(languageProvider.strings.schedule, style: _appText(fontSize: 12, color: const Color(0xFF4C4452))),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Wrap(
                        alignment: WrapAlignment.end,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 4,
                        runSpacing: 4,
                        children: [
                          Text(s.today1030AM, style: _appText(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFFBA1A1A)), textAlign: TextAlign.right),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFDAD6).withValues(alpha: 0.4),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.info_outline, size: 11, color: Color(0xFFBA1A1A)),
                                const SizedBox(width: 2),
                                Text(languageProvider.strings.conflict, style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFFBA1A1A))),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 13, color: Color(0xFF4C4452)),
                        const SizedBox(width: 6),
                        Text(languageProvider.strings.location, style: _appText(fontSize: 12, color: const Color(0xFF4C4452))),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        s.greenwoodHeights,
                        textAlign: TextAlign.right,
                        style: _appText(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF191C1E),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerRequestSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                languageProvider.strings.customerRequest,
                style: _appText(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF191C1E),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              languageProvider.strings.reportedIssue,
              style: _appText(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF500088),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF2F4F6),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            s.kitchenTapLeaking,
            style: _appText(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF191C1E),
              height: 1.62,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Container(
                height: 112,
                decoration: BoxDecoration(
                  color: const Color(0xFFECEEF0),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Stack(
                  children: [
                    // A fallback container to prevent missing asset errors
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Icon(Icons.image, color: Colors.grey, size: 32),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              const Color(0xFF191C1E).withValues(alpha: 0.8),
                              const Color(0xFF191C1E).withValues(alpha: 0),
                              const Color(0xFF191C1E).withValues(alpha: 0),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 8,
                      left: 8,
                      right: 8,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              s.photo1,
                              style: _appText(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Icon(Icons.zoom_in, size: 13, color: Colors.white),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                height: 112,
                decoration: BoxDecoration(
                  color: const Color(0xFFECEEF0),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Stack(
                  children: [
                                        // MapTiler Map Preview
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
                              urlTemplate: 'https://api.maptiler.com/maps/streets-v2/256/{z}/{x}/{y}.png?key=Mls35dXohsemHfInXx1P',
                              userAgentPackageName: 'com.example.sih_app',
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
                    ),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              const Color(0xFF191C1E).withValues(alpha: 0.8),
                              const Color(0xFF191C1E).withValues(alpha: 0),
                              const Color(0xFF191C1E).withValues(alpha: 0),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.directions_car, size: 11, color: Color(0xFF006A61)),
                            const SizedBox(width: 4),
                            Text(
                              s.about8Mins,
                              style: _appText(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF191C1E),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 8,
                      left: 8,
                      right: 8,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              languageProvider.strings.viewOnMap,
                              style: _appText(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Icon(Icons.open_in_new, size: 13, color: Colors.white),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVisitingFeeCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F5FF),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  languageProvider.strings.upfrontVisitingFee,
                  style: _appText(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF661AA3),
                    letterSpacing: 0.65,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFE9D5FF),
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: Text(
                  s.preAuthorized,
                  style: _appText(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF500088),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              Text(
                '₹100',
                style: _appText(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF500088),
                  letterSpacing: -0.72,
                  height: 1,
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 6.0),
                child: Text(
                  languageProvider.strings.inspectionDiagnosis,
                  style: _appText(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF4C4452),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            s.amitSharmaFeeText,
            style: _appText(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF4C4452),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvisoryNote() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFECEEF0),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info, size: 16, color: Color(0xFF006A61)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  languageProvider.strings.finalServiceAmount,
                  style: _appText(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF191C1E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  s.finalRepairQuotationNote,
                  style: _appText(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF4C4452),
                    height: 1.62,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomDock(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              flex: 1,
              child: SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => WorkerDeclineRequestScreen(
                          worker: worker,
                          serviceName: s.acRepairServicing,
                          requestId: s.sr4092,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE6E8EA),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                  child: Text(
                    languageProvider.strings.decline,
                    style: _appText(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF191C1E),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 1,
              child: SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Implement Reschedule logic
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE6E8EA),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                  child: Text(
                    languageProvider.strings.reschedule,
                    style: _appText(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF191C1E),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 1,
              child: SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const WorkerHomeScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6B21A8),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          languageProvider.strings.acceptRequest,
                          style: _appText(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock, size: 11, color: Color(0xFF006A61)),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                s.acceptingNotifiesCustomer,
                style: _appText(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF4C4452),
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
