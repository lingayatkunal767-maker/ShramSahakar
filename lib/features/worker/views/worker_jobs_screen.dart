import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../l10n/language_provider.dart';

import '../widgets/job_request_card.dart';
import '../widgets/active_job_card.dart';
import '../widgets/completed_job_card.dart';
import 'worker_service_request_screen.dart';
import 'worker_reschedule_screen.dart';
import 'worker_job_details_screen.dart';
import 'worker_completed_job_details_screen.dart';

class WorkerJobsScreen extends StatefulWidget {
  final VoidCallback? onBack;

  const WorkerJobsScreen({super.key, this.onBack});

  @override
  State<WorkerJobsScreen> createState() => _WorkerJobsScreenState();
}

class _WorkerJobsScreenState extends State<WorkerJobsScreen> {
  static const Color primaryPurple = Color(0xFF5B1FA8);
  static const Color bgGray = Color(0xFFF4F6F9);

  void _acceptJob(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(languageProvider.strings.jobAccepted, style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
        content: Text(
          languageProvider.strings.waitingForCustomerToPay,
          style: GoogleFonts.inter(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(languageProvider.strings.ok, style: GoogleFonts.inter(color: primaryPurple, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  void _rescheduleJob(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const WorkerRescheduleScreen()),
    );
  }

  void _viewDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WorkerServiceRequestScreen(
          worker: {
            'name': languageProvider.strings.amitSharma,
            'rating': 4.9,
            'color': const Color(0xFF5B1FA8),
            'initials': languageProvider.strings.amitSharmaInitials,
          },
          scheduledDate: languageProvider.strings.today,
          scheduledTime: languageProvider.strings.time1045AM,
          problem: languageProvider.strings.pipeLeakRepairDesc,
        ),
      ),
    );
  }

  void _viewActiveJobDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const WorkerJobDetailsScreen()),
    );
  }

  void _viewCompletedJobDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const WorkerCompletedJobDetailsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        
        return Scaffold(
          backgroundColor: bgGray,
          body: DefaultTabController(
            length: 3,
            child: SafeArea(
              child: Column(
              children: [
                // Custom App Bar Area
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  color: bgGray,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          if (widget.onBack != null)
                            IconButton(
                              icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF191C1E)),
                              onPressed: widget.onBack,
                            ),
                          if (widget.onBack != null)
                            const SizedBox(width: 4),
                          Text(
                            languageProvider.strings.jobs,
                            style: GoogleFonts.inter(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF191C1E),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.search_rounded, color: Color(0xFF191C1E)),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(Icons.filter_list_rounded, color: Color(0xFF191C1E)),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Tab Bar
            Container(
              color: bgGray,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 4, offset: Offset(0, 2))],
                ),
                child: TabBar(
                  indicator: BoxDecoration(
                    color: primaryPurple,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: const Color(0xFF6B7280),
                  labelStyle: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700),
                  unselectedLabelStyle: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600),
                  dividerColor: Colors.transparent,
                  indicatorSize: TabBarIndicatorSize.tab,
                  tabs: [
                    Tab(text: languageProvider.strings.upcoming),
                    Tab(text: languageProvider.strings.active),
                    Tab(text: languageProvider.strings.completed),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Tab Views
            Expanded(
              child: TabBarView(
                children: [
                  _buildUpcomingTab(),
                  _buildActiveTab(),
                  _buildCompletedTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
        );
      },
    );
  }

  Widget _buildUpcomingTab() {
    return Container(
      color: bgGray,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Banner
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1DBFF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.assignment_ind_rounded, color: primaryPurple, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        languageProvider.strings.newJobRequests,
                        style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF2D0050)),
                      ),
                      Text(
                        languageProvider.strings.checkDetailsAccept,
                        style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF4C4452)),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: primaryPurple, size: 18),
              ],
            ),
          ),
          const SizedBox(height: 20),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                languageProvider.strings.jobRequests3,
                style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
              ),
              Row(
                children: [
                  Text(
                    languageProvider.strings.sortByLatest,
                    style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)),
                  ),
                  const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: Color(0xFF6B7280)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          JobRequestCard(
            isUrgent: true,
            timeText: languageProvider.strings.today1045AM,
            serviceIcon: Icons.plumbing_rounded,
            iconColor: primaryPurple,
            iconBgColor: const Color(0xFFF1DBFF),
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: languageProvider.strings.pipeLeakRepairTitle,
            priceRange: languageProvider.strings.priceRange450to800,
            location: languageProvider.strings.greenwoodHeights,
            distance: languageProvider.strings.distance4km,
            customerName: languageProvider.strings.amitSharma,
            rating: 4.9,
            totalJobs: 32,
            duration: languageProvider.strings.duration2hrs,
            flexibility: languageProvider.strings.flexible,
            onAccept: () => _acceptJob(context),
            onReschedule: () => _rescheduleJob(context),
            onViewDetails: () => _viewDetails(context),
          ),
          
          JobRequestCard(
            isUrgent: false,
            timeText: languageProvider.strings.today0920AM,
            serviceIcon: Icons.plumbing_rounded,
            iconColor: primaryPurple,
            iconBgColor: const Color(0xFFF1DBFF),
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: languageProvider.strings.bathroomTapReplacement,
            priceRange: languageProvider.strings.priceRange300to550,
            location: languageProvider.strings.sunriseApartments,
            distance: languageProvider.strings.distance1km,
            customerName: languageProvider.strings.priyaSharma,
            rating: 4.7,
            totalJobs: 18,
            duration: languageProvider.strings.duration1_5hrs,
            flexibility: languageProvider.strings.flexible,
            onAccept: () => _acceptJob(context),
            onReschedule: () => _rescheduleJob(context),
            onViewDetails: () => _viewDetails(context),
          ),
          
          JobRequestCard(
            isUrgent: false,
            timeText: languageProvider.strings.today0815AM,
            serviceIcon: Icons.plumbing_rounded,
            iconColor: primaryPurple,
            iconBgColor: const Color(0xFFF1DBFF),
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: languageProvider.strings.waterHeaterInstallation,
            priceRange: languageProvider.strings.priceRange500to900,
            location: languageProvider.strings.hillsideApartments,
            distance: languageProvider.strings.distance3_2km,
            customerName: languageProvider.strings.nehaGupta,
            rating: 4.8,
            totalJobs: 27,
            duration: languageProvider.strings.duration2hrs,
            flexibility: languageProvider.strings.flexible,
            onAccept: () => _acceptJob(context),
            onReschedule: () => _rescheduleJob(context),
            onViewDetails: () => _viewDetails(context),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveTab() {
    return Container(
      color: bgGray,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                languageProvider.strings.activeJobs2,
                style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
              ),
              Row(
                children: [
                  Text(
                    languageProvider.strings.sortByNearest,
                    style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)),
                  ),
                  const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: Color(0xFF6B7280)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          ActiveJobCard(
            status: languageProvider.strings.inProgress,
            startedTime: languageProvider.strings.time0915AM,
            serviceIcon: Icons.plumbing_rounded,
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: languageProvider.strings.pipeLeakRepairTitle,
            address: languageProvider.strings.greenwoodHeights,
            distance: languageProvider.strings.distance2_4km,
            customerName: languageProvider.strings.amitSharma,
            rating: 4.9,
            totalJobs: 32,
            startTime: languageProvider.strings.time0900AM,
            endTime: languageProvider.strings.time1200PM,
            timeElapsed: languageProvider.strings.time021532,
            customerNote: languageProvider.strings.customerNote1,
            workDetailsPreview: languageProvider.strings.workDetailsPreview1,
            onViewDetails: () => _viewActiveJobDetails(context),
            onMap: () {},
            onCall: () {},
            onChat: () {},
          ),
          ActiveJobCard(
            status: languageProvider.strings.inProgress,
            startedTime: languageProvider.strings.time1020AM,
            serviceIcon: Icons.plumbing_rounded,
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: languageProvider.strings.drainBlockageRemoval,
            address: languageProvider.strings.sunriseApartments,
            distance: languageProvider.strings.distance1km,
            customerName: languageProvider.strings.priyaSharma,
            rating: 4.7,
            totalJobs: 18,
            startTime: languageProvider.strings.time1000AM,
            endTime: languageProvider.strings.time1230PM,
            timeElapsed: languageProvider.strings.time010412,
            customerNote: languageProvider.strings.customerNote2,
            workDetailsPreview: languageProvider.strings.workDetailsPreview2,
            onViewDetails: () => _viewActiveJobDetails(context),
            onMap: () {},
            onCall: () {},
            onChat: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedTab() {
    return Container(
      color: bgGray,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                languageProvider.strings.completedJobs12,
                style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
              ),
              Row(
                children: [
                  Text(
                    languageProvider.strings.sortByLatest,
                    style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)),
                  ),
                  const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: Color(0xFF6B7280)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          CompletedJobCard(
            dateText: languageProvider.strings.date12Sep0430PM,
            serviceIcon: Icons.plumbing_rounded,
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: languageProvider.strings.pipeLeakRepairTitle,
            finalPrice: languageProvider.strings.rs600,
            address: languageProvider.strings.greenwoodHeights,
            distance: languageProvider.strings.distance2_4km,
            customerName: languageProvider.strings.amitSharma,
            rating: 4.9,
            totalJobs: 32,
            totalTime: languageProvider.strings.duration2_5hrs,
            materialsCost: languageProvider.strings.rs150,
            serviceCharge: languageProvider.strings.rs450,
            paymentReceivedText: languageProvider.strings.rs600,
            paymentMethodText: languageProvider.strings.paidUpi12Sep,
            onViewDetails: () => _viewCompletedJobDetails(context),
            onMap: () {},
          ),
          CompletedJobCard(
            dateText: languageProvider.strings.date10Sep1120AM,
            serviceIcon: Icons.plumbing_rounded,
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: languageProvider.strings.bathroomTapReplacement,
            finalPrice: languageProvider.strings.rs500,
            address: languageProvider.strings.sunriseApartments,
            distance: languageProvider.strings.distance1km,
            customerName: languageProvider.strings.priyaSharma,
            rating: 4.7,
            totalJobs: 18,
            totalTime: languageProvider.strings.duration1_5hrs,
            materialsCost: languageProvider.strings.rs150,
            serviceCharge: languageProvider.strings.rs350,
            paymentReceivedText: languageProvider.strings.rs500,
            paymentMethodText: languageProvider.strings.paidUpi10Sep,
            onViewDetails: () => _viewCompletedJobDetails(context),
            onMap: () {},
          ),
          CompletedJobCard(
            dateText: languageProvider.strings.date08Sep0910AM,
            serviceIcon: Icons.plumbing_rounded,
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: languageProvider.strings.waterTankCleaning,
            finalPrice: languageProvider.strings.rs700,
            address: languageProvider.strings.hillsideApartments,
            distance: languageProvider.strings.distance3_2km,
            customerName: languageProvider.strings.nehaGupta,
            rating: 4.8,
            totalJobs: 27,
            totalTime: languageProvider.strings.duration3hrs,
            materialsCost: languageProvider.strings.rs200,
            serviceCharge: languageProvider.strings.rs500,
            paymentReceivedText: languageProvider.strings.rs700,
            paymentMethodText: languageProvider.strings.paidCash08Sep,
            onViewDetails: () => _viewCompletedJobDetails(context),
            onMap: () {},
          ),
        ],
      ),
    );
  }
}
