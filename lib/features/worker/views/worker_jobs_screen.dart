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
  const WorkerJobsScreen({super.key});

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
          'Waiting for the customer to pay ₹100 visiting charges to confirm the booking.',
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
            'name': 'Amit Sharma',
            'rating': 4.9,
            'color': Color(0xFF5B1FA8),
            'initials': 'AS',
          },
          scheduledDate: languageProvider.strings.today,
          scheduledTime: '10:45 AM',
          problem: 'Pipe leak repair & inspection.',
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
                          IconButton(
                            icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF191C1E)),
                            onPressed: () => Navigator.pop(context),
                          ),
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
                'Job Requests (3)',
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
            timeText: 'Today · 10:45 AM',
            serviceIcon: Icons.plumbing_rounded,
            iconColor: primaryPurple,
            iconBgColor: const Color(0xFFF1DBFF),
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: 'Pipe Leak Repair & Inspection',
            priceRange: '₹450 - ₹800',
            location: 'Greenwood Heights, Flat 402',
            distance: '4 km',
            customerName: 'Amit Sharma',
            rating: 4.9,
            totalJobs: 32,
            duration: '2 hrs',
            flexibility: languageProvider.strings.flexible,
            onAccept: () => _acceptJob(context),
            onReschedule: () => _rescheduleJob(context),
            onViewDetails: () => _viewDetails(context),
          ),
          
          JobRequestCard(
            isUrgent: false,
            timeText: 'Today · 09:20 AM',
            serviceIcon: Icons.plumbing_rounded,
            iconColor: primaryPurple,
            iconBgColor: const Color(0xFFF1DBFF),
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: 'Bathroom Tap Replacement',
            priceRange: '₹300 - ₹550',
            location: 'Sunrise Apartments, Block B',
            distance: '1 km',
            customerName: 'Priya Sharma',
            rating: 4.7,
            totalJobs: 18,
            duration: '1.5 hrs',
            flexibility: languageProvider.strings.flexible,
            onAccept: () => _acceptJob(context),
            onReschedule: () => _rescheduleJob(context),
            onViewDetails: () => _viewDetails(context),
          ),
          
          JobRequestCard(
            isUrgent: false,
            timeText: 'Today · 08:15 AM',
            serviceIcon: Icons.plumbing_rounded,
            iconColor: primaryPurple,
            iconBgColor: const Color(0xFFF1DBFF),
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: 'Water Heater Installation',
            priceRange: '₹500 - ₹900',
            location: 'Hillside Apartments, Block C',
            distance: '3.2 km',
            customerName: 'Neha Gupta',
            rating: 4.8,
            totalJobs: 27,
            duration: '2 hrs',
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
                'Active Jobs (2)',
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
            startedTime: '09:15 AM',
            serviceIcon: Icons.plumbing_rounded,
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: 'Pipe Leak Repair & Inspection',
            address: 'Greenwood Heights, Flat 402',
            distance: '2.4 km',
            customerName: 'Amit Sharma',
            rating: 4.9,
            totalJobs: 32,
            startTime: '09:00 AM',
            endTime: '12:00 PM',
            timeElapsed: '02:15:32',
            customerNote: 'Customer requested to fix the water leakage in kitchen sink. Please bring necessary tools and materials.',
            workDetailsPreview: 'pipe leak repair, inspection, testing',
            onViewDetails: () => _viewActiveJobDetails(context),
            onMap: () {},
            onCall: () {},
            onChat: () {},
          ),
          ActiveJobCard(
            status: languageProvider.strings.inProgress,
            startedTime: '10:20 AM',
            serviceIcon: Icons.plumbing_rounded,
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: 'Drain Blockage Removal',
            address: 'Sunrise Apartments, Block B',
            distance: '1 km',
            customerName: 'Priya Sharma',
            rating: 4.7,
            totalJobs: 18,
            startTime: '10:00 AM',
            endTime: '12:30 PM',
            timeElapsed: '01:04:12',
            customerNote: 'Drain is completely blocked in the bathroom. Please bring necessary tools.',
            workDetailsPreview: 'drain removal, pipe inspection',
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
                'Completed Jobs (12)',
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
            dateText: '12 Sep 2025 • 04:30 PM',
            serviceIcon: Icons.plumbing_rounded,
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: 'Pipe Leak Repair & Inspection',
            finalPrice: '₹600',
            address: 'Greenwood Heights, Flat 402',
            distance: '2.4 km',
            customerName: 'Amit Sharma',
            rating: 4.9,
            totalJobs: 32,
            totalTime: '2.5 hrs',
            materialsCost: '₹150',
            serviceCharge: '₹450',
            paymentReceivedText: '₹600',
            paymentMethodText: 'Paid via UPI - 12 Sep 2025, 06:10 PM',
            onViewDetails: () => _viewCompletedJobDetails(context),
            onMap: () {},
          ),
          CompletedJobCard(
            dateText: '10 Sep 2025 • 11:20 AM',
            serviceIcon: Icons.plumbing_rounded,
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: 'Bathroom Tap Replacement',
            finalPrice: '₹500',
            address: 'Sunrise Apartments, Block B',
            distance: '1 km',
            customerName: 'Priya Sharma',
            rating: 4.7,
            totalJobs: 18,
            totalTime: '1.5 hrs',
            materialsCost: '₹150',
            serviceCharge: '₹350',
            paymentReceivedText: '₹500',
            paymentMethodText: 'Paid via UPI - 10 Sep 2025, 01:45 PM',
            onViewDetails: () => _viewCompletedJobDetails(context),
            onMap: () {},
          ),
          CompletedJobCard(
            dateText: '08 Sep 2025 • 09:10 AM',
            serviceIcon: Icons.plumbing_rounded,
            serviceName: languageProvider.strings.plumbingService,
            serviceDesc: 'Water Tank Cleaning & Repair',
            finalPrice: '₹700',
            address: 'Hillside Apartments, Block C',
            distance: '3.2 km',
            customerName: 'Neha Gupta',
            rating: 4.8,
            totalJobs: 27,
            totalTime: '3 hrs',
            materialsCost: '₹200',
            serviceCharge: '₹500',
            paymentReceivedText: '₹700',
            paymentMethodText: 'Paid via Cash - 08 Sep 2025, 01:30 PM',
            onViewDetails: () => _viewCompletedJobDetails(context),
            onMap: () {},
          ),
        ],
      ),
    );
  }
}
