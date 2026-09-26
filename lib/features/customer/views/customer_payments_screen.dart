import 'package:flutter/material.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/customer_strings.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../booking/views/bulk_booking_invoice_screen.dart';
import 'manual_invoice_screen.dart';

class CustomerPaymentsScreen extends StatefulWidget {
  final VoidCallback? onBack;
  const CustomerPaymentsScreen({super.key, this.onBack});

  @override
  State<CustomerPaymentsScreen> createState() => _CustomerPaymentsScreenState();
}

class _CustomerPaymentsScreenState extends State<CustomerPaymentsScreen> {
  int _selectedTabIndex = 0; // Default to Overview

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopHeader(),
            _buildTabs(),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 80),
                child: _buildCurrentTab(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentTab() {
    switch (_selectedTabIndex) {
      case 0:
        return _buildOverviewTab();
      case 1:
        return _buildPaymentHistoryTab();
      case 2:
        return _buildInvoicesTab();
      case 3:
        return _buildPaymentMethodsTab();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildTopHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                if (widget.onBack != null)
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
                    onPressed: widget.onBack,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                if (widget.onBack != null) const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(languageProvider.customerStrings.payments,
                        style: GoogleFonts.inter(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF111827),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(languageProvider.customerStrings.manageYourPaymentsAndInvoices,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Stack(
            children: [
              const Icon(Icons.notifications_none, size: 28, color: Color(0xFF111827)),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Color(0xFFEF4444),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '3',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFF3F4F6)),
        ),
        child: Row(
          children: [
            _buildTab(0, 'Overview', Icons.pie_chart_outline),
            _buildTab(1, 'Payment History', Icons.credit_card_outlined),
            _buildTab(2, 'Invoices', Icons.receipt_long_outlined),
            _buildTab(3, 'Payment Methods', Icons.account_balance_wallet_outlined),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(int index, String label, IconData icon) {
    final isSelected = _selectedTabIndex == index;
    final color = isSelected ? const Color(0xFF3812A6) : const Color(0xFF6B7280);

    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: isSelected
              ? const Border(bottom: BorderSide(color: Color(0xFF3812A6), width: 2))
              : null,
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- OVERVIEW TAB ---
  Widget _buildOverviewTab() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              colors: [Color(0xFFF3E8FF), Color(0xFFE0E7FF)], // Light purple to light blue
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(languageProvider.customerStrings.totalSpent,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: const Color(0xFF4B5563),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₹12,450',
                    style: GoogleFonts.inter(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(languageProvider.customerStrings.allTime,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
              const Icon(Icons.bar_chart, size: 48, color: Colors.white),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildStatBox('₹10,850', 'Paid', Icons.check_circle_outline, const Color(0xFF10B981), const Color(0xFFD1FAE5)),
            const SizedBox(width: 8),
            _buildStatBox('₹1,200', 'Pending', Icons.access_time, const Color(0xFFF59E0B), const Color(0xFFFEF3C7)),
            const SizedBox(width: 8),
            _buildStatBox('₹400', 'Refunded', Icons.autorenew, const Color(0xFFEF4444), const Color(0xFFFEE2E2)),
            const SizedBox(width: 8),
            _buildStatBox('28', 'Total Orders', Icons.shopping_bag_outlined, const Color(0xFF3B82F6), const Color(0xFFDBEAFE)),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(languageProvider.customerStrings.recentTransactions,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF111827),
              ),
            ),
            Row(
              children: [
                Text(languageProvider.customerStrings.viewAll,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF3812A6),
                  ),
                ),
                const Icon(Icons.chevron_right, size: 16, color: Color(0xFF3812A6)),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildPaymentCard(
          serviceName: 'Plumbing Service',
          providerName: 'Suresh Kumar',
          date: '28 May 2025',
          amount: '₹1,250',
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.plumbing,
          iconBgColor: const Color(0xFFF3E8FF),
          iconColor: const Color(0xFF7E22CE),
          trailingWidget: const Icon(Icons.chevron_right, color: Color(0xFF3812A6)),
        ),
        const SizedBox(height: 12),
        _buildPaymentCard(
          serviceName: 'Electrical Service',
          providerName: 'Ramesh Patil',
          date: '29 May 2025',
          amount: '₹850',
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.electrical_services,
          iconBgColor: const Color(0xFFFEF3C7),
          iconColor: const Color(0xFFD97706),
          trailingWidget: const Icon(Icons.chevron_right, color: Color(0xFF3812A6)),
        ),
        const SizedBox(height: 12),
        _buildPaymentCard(
          serviceName: 'Carpentry Service',
          providerName: 'Akash Verma',
          date: '25 May 2025',
          amount: '₹1,600',
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.carpenter,
          iconBgColor: const Color(0xFFD1FAE5),
          iconColor: const Color(0xFF059669),
          trailingWidget: const Icon(Icons.chevron_right, color: Color(0xFF3812A6)),
        ),
        const SizedBox(height: 12),
        _buildPaymentCard(
          serviceName: 'Painting Service',
          providerName: 'Vikram Singh',
          date: '30 May 2025',
          amount: '₹2,200',
          status: 'Pending',
          statusColor: const Color(0xFFFEF3C7),
          statusTextColor: const Color(0xFFB45309),
          icon: Icons.format_paint,
          iconBgColor: const Color(0xFFFEF3C7),
          iconColor: const Color(0xFFD97706),
          trailingWidget: const Icon(Icons.chevron_right, color: Color(0xFF3812A6)),
        ),
        const SizedBox(height: 12),
        _buildPaymentCard(
          serviceName: 'AC Repair Service',
          providerName: 'Suresh Kumar',
          date: '18 May 2025',
          amount: '₹1,150',
          status: 'Refunded',
          statusColor: const Color(0xFFFEE2E2),
          statusTextColor: const Color(0xFFB91C1C),
          icon: Icons.ac_unit,
          iconBgColor: const Color(0xFFDBEAFE),
          iconColor: const Color(0xFF2563EB),
          trailingWidget: const Icon(Icons.chevron_right, color: Color(0xFF3812A6)),
        ),
        const SizedBox(height: 24),
        _buildBanner(
          title: 'Need an invoice?',
          subtitle: 'Download invoices for any of your payments anytime.',
          buttonText: 'View Invoices',
          icon: Icons.receipt_long,
          iconBgColor: const Color(0xFFDDD6FE),
          iconColor: const Color(0xFF5B21B6),
          bannerBgColor: const Color(0xFFF5F3FF),
          buttonIcon: Icons.play_circle_outline,
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildStatBox(String value, String label, IconData icon, Color iconColor, Color iconBg) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFF3F4F6)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: iconBg,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 16),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 10,
                color: const Color(0xFF6B7280),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // --- PAYMENT HISTORY TAB ---
  Widget _buildPaymentHistoryTab() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(languageProvider.customerStrings.paymentHistory,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(languageProvider.customerStrings.allYourTransactionsInOnePlace,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            _buildFilterButton(),
          ],
        ),
        const SizedBox(height: 16),
        _buildFullPaymentCard(
          serviceName: 'Bulk Booking Advance',
          providerName: 'Seva Shram Cooperative Society',
          date: '15 Sep 2026, 10:30 AM',
          statusMessage: 'Paid on 15 Sep 2026, 10:35 AM',
          statusMessageColor: const Color(0xFF6B7280),
          amount: '₹13,250',
          subAmountLabel: 'Booking Fee',
          subAmountValue: '₹0',
          subAmountColor: const Color(0xFF10B981),
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.business_center,
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const BulkBookingInvoiceScreen()));
          },
        ),
        const SizedBox(height: 12),
        _buildFullPaymentCard(
          serviceName: 'Plumbing Service',
          providerName: 'Suresh Kumar',
          date: '28 May 2025, 10:00 AM',
          statusMessage: 'Paid on 28 May 2025, 10:35 AM',
          statusMessageColor: const Color(0xFF6B7280),
          amount: '₹1,250',
          subAmountLabel: 'Visiting Charge',
          subAmountValue: '₹100',
          subAmountColor: const Color(0xFF10B981),
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.person,
        ),
        const SizedBox(height: 12),
        _buildFullPaymentCard(
          serviceName: 'Electrical Service',
          providerName: 'Ramesh Patil',
          date: '29 May 2025, 02:00 PM',
          statusMessage: 'Paid on 29 May 2025, 02:45 PM',
          statusMessageColor: const Color(0xFF6B7280),
          amount: '₹850',
          subAmountLabel: 'Visiting Charge',
          subAmountValue: '₹100',
          subAmountColor: const Color(0xFF10B981),
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.person,
        ),
        const SizedBox(height: 12),
        _buildFullPaymentCard(
          serviceName: 'Carpentry Service',
          providerName: 'Akash Verma',
          date: '25 May 2025, 11:00 AM',
          statusMessage: 'Paid on 25 May 2025, 11:30 AM',
          statusMessageColor: const Color(0xFF6B7280),
          amount: '₹1,600',
          subAmountLabel: 'Visiting Charge',
          subAmountValue: '₹100',
          subAmountColor: const Color(0xFF10B981),
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.person,
        ),
        const SizedBox(height: 12),
        _buildFullPaymentCard(
          serviceName: 'Cleaning Service',
          providerName: 'Mahesh Verma',
          date: '22 May 2025, 09:30 AM',
          statusMessage: 'Paid on 22 May 2025, 09:50 AM',
          statusMessageColor: const Color(0xFF6B7280),
          amount: '₹650',
          subAmountLabel: 'Visiting Charge',
          subAmountValue: '₹100',
          subAmountColor: const Color(0xFF10B981),
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.person,
        ),
        const SizedBox(height: 12),
        _buildFullPaymentCard(
          serviceName: 'Painting Service',
          providerName: 'Vikram Singh',
          date: '30 May 2025, 04:00 PM',
          statusMessage: 'Payment Pending',
          statusMessageColor: const Color(0xFFF59E0B),
          amount: '₹2,200',
          subAmountLabel: 'Visiting Charge',
          subAmountValue: '₹100',
          subAmountColor: const Color(0xFF10B981),
          status: 'Pending',
          statusColor: const Color(0xFFFEF3C7),
          statusTextColor: const Color(0xFFB45309),
          icon: Icons.person,
          hideDownload: true,
        ),
        const SizedBox(height: 12),
        _buildFullPaymentCard(
          serviceName: 'AC Repair Service',
          providerName: 'Suresh Kumar',
          date: '18 May 2025, 03:00 PM',
          statusMessage: 'Refunded on 19 May 2025, 10:20 AM',
          statusMessageColor: const Color(0xFF6B7280),
          amount: '₹1,150',
          subAmountLabel: 'Refunded',
          subAmountValue: '-₹1,150',
          subAmountColor: const Color(0xFFEF4444),
          status: 'Refunded',
          statusColor: const Color(0xFFFEE2E2),
          statusTextColor: const Color(0xFFB91C1C),
          icon: Icons.person,
        ),
        const SizedBox(height: 24),
        _buildBanner(
          title: 'Need an invoice?',
          subtitle: 'Download invoices for any of your payments anytime.',
          buttonText: 'View All Invoices',
          icon: Icons.receipt_long,
          iconBgColor: const Color(0xFFDDD6FE),
          iconColor: const Color(0xFF5B21B6),
          bannerBgColor: const Color(0xFFF5F3FF),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  // --- INVOICES TAB ---
  Widget _buildInvoicesTab() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(languageProvider.customerStrings.myInvoices,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(languageProvider.customerStrings.downloadAndManageAllYourInvoices,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            _buildFilterButton(),
          ],
        ),
        const SizedBox(height: 16),
        _buildPaymentCard(
          serviceName: 'INV-2026-00045 (Bulk)',
          providerName: 'Society Estimation Advance',
          date: '15 Sep 2026',
          amount: '₹13,250',
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.receipt_long,
          iconBgColor: const Color(0xFFF3E8FF),
          iconColor: const Color(0xFF7E22CE),
          trailingWidget: _buildDownloadButton(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const BulkBookingInvoiceScreen()));
            },
          ),
        ),
        const SizedBox(height: 12),
        _buildPaymentCard(
          serviceName: 'INV-2025-00028',
          providerName: 'Plumbing Service',
          date: '28 May 2025',
          amount: '₹1,250',
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.receipt_long,
          iconBgColor: const Color(0xFFF3E8FF),
          iconColor: const Color(0xFF7E22CE),
          trailingWidget: _buildDownloadButton(),
        ),
        const SizedBox(height: 12),
        _buildPaymentCard(
          serviceName: 'INV-2025-00027',
          providerName: 'Electrical Service',
          date: '29 May 2025',
          amount: '₹850',
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.receipt_long,
          iconBgColor: const Color(0xFFFEF3C7),
          iconColor: const Color(0xFFD97706),
          trailingWidget: _buildDownloadButton(),
        ),
        const SizedBox(height: 12),
        _buildPaymentCard(
          serviceName: 'INV-2025-00025',
          providerName: 'Carpentry Service',
          date: '25 May 2025',
          amount: '₹1,600',
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.receipt_long,
          iconBgColor: const Color(0xFFD1FAE5),
          iconColor: const Color(0xFF059669),
          trailingWidget: _buildDownloadButton(),
        ),
        const SizedBox(height: 12),
        _buildPaymentCard(
          serviceName: 'INV-2025-00022',
          providerName: 'Cleaning Service',
          date: '22 May 2025',
          amount: '₹650',
          status: 'Paid',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          icon: Icons.receipt_long,
          iconBgColor: const Color(0xFFD1FAE5),
          iconColor: const Color(0xFF059669),
          trailingWidget: _buildDownloadButton(),
        ),
        const SizedBox(height: 12),
        _buildPaymentCard(
          serviceName: 'INV-2025-00020',
          providerName: 'Painting Service',
          date: '30 May 2025',
          amount: '₹2,200',
          status: 'Pending',
          statusColor: const Color(0xFFFEF3C7),
          statusTextColor: const Color(0xFFB45309),
          icon: Icons.receipt_long,
          iconBgColor: const Color(0xFFFEF3C7),
          iconColor: const Color(0xFFD97706),
          trailingWidget: _buildDownloadButton(),
        ),
        const SizedBox(height: 12),
        _buildPaymentCard(
          serviceName: 'INV-2025-00018',
          providerName: 'AC Repair Service',
          date: '18 May 2025',
          amount: '₹1,150',
          status: 'Refunded',
          statusColor: const Color(0xFFFEE2E2),
          statusTextColor: const Color(0xFFB91C1C),
          icon: Icons.receipt_long,
          iconBgColor: const Color(0xFFDBEAFE),
          iconColor: const Color(0xFF2563EB),
          trailingWidget: _buildDownloadButton(),
        ),
        const SizedBox(height: 24),
        _buildBanner(
          title: 'Need help?',
          subtitle: 'If you have any issues with your invoices, contact our support team.',
          buttonText: 'Contact Support',
          icon: Icons.support_agent,
          iconBgColor: const Color(0xFFE0E7FF),
          iconColor: const Color(0xFF4338CA),
          bannerBgColor: const Color(0xFFEEF2FF),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  // --- PAYMENT METHODS TAB ---
  Widget _buildPaymentMethodsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(languageProvider.customerStrings.savedPaymentMethods,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 2),
        Text(languageProvider.customerStrings.manageYourCardsUpiAndWallets,
          style: GoogleFonts.inter(
            fontSize: 12,
            color: const Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFF3F4F6)),
          ),
          child: Column(
            children: [
              _buildPaymentMethodItem(
                title: 'UPI AutoPay',
                subtitle: 'Manage automatic payments',
                iconLabel: 'UPI',
                iconColor: const Color(0xFF1D4ED8),
              ),
              const Divider(height: 1, color: Color(0xFFF3F4F6)),
              _buildPaymentMethodItem(
                title: 'Default Payment Method',
                subtitle: 'Visa **** 4242',
                iconLabel: 'VISA',
                iconColor: const Color(0xFFB91C1C),
              ),
              const Divider(height: 1, color: Color(0xFFF3F4F6)),
              _buildPaymentMethodItem(
                title: 'Payment Alerts',
                subtitle: 'Get notified for payments',
                iconLabel: 'Alerts',
                iconColor: const Color(0xFF4338CA),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethodItem({
    required String title,
    required String subtitle,
    required String iconLabel,
    required Color iconColor,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                iconLabel.length > 4 ? iconLabel.substring(0, 3) : iconLabel,
                style: GoogleFonts.inter(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: iconColor,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Color(0xFF9CA3AF)),
        ],
      ),
    );
  }

  // --- REUSABLE WIDGETS ---

  Widget _buildFilterButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.filter_alt_outlined, size: 16, color: Color(0xFF4B5563)),
          const SizedBox(width: 4),
          Text(languageProvider.customerStrings.filter,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF4B5563),
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down, size: 16, color: Color(0xFF4B5563)),
        ],
      ),
    );
  }

  Widget _buildDownloadButton({VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE5E7EB)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.file_download_outlined, color: Color(0xFF3812A6), size: 20),
      ),
    );
  }

  Widget _buildPaymentCard({
    required String serviceName,
    required String providerName,
    required String date,
    required String amount,
    required String status,
    required Color statusColor,
    required Color statusTextColor,
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required Widget trailingWidget,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  serviceName,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  providerName,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  status,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: statusTextColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          trailingWidget,
        ],
      ),
    );
  }

  Widget _buildFullPaymentCard({
    required String serviceName,
    required String providerName,
    required String date,
    required String statusMessage,
    required Color statusMessageColor,
    required String amount,
    required String subAmountLabel,
    required String subAmountValue,
    required Color subAmountColor,
    required String status,
    required Color statusColor,
    required Color statusTextColor,
    required IconData icon,
    bool hideDownload = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar mockup
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: Color(0xFFF3F4F6),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF9CA3AF), size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  serviceName,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  providerName,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, color: Color(0xFF9CA3AF), size: 12),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        date,
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  statusMessage,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: statusMessageColor,
                    fontWeight: statusMessageColor != const Color(0xFF6B7280) ? FontWeight.w500 : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subAmountLabel,
                style: GoogleFonts.inter(
                  fontSize: 10,
                  color: const Color(0xFF6B7280),
                ),
              ),
              Text(
                subAmountValue,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: subAmountColor,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  status,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: statusTextColor,
                  ),
                ),
              ),
            ],
          ),
          if (!hideDownload) ...[
            const SizedBox(width: 12),
            Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE5E7EB)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.file_download_outlined, color: Color(0xFF6B7280), size: 20),
            ),
          ],
        ],
      ),
    ));
  }

  Widget _buildBanner({
    required String title,
    required String subtitle,
    required String buttonText,
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required Color bannerBgColor,
    IconData buttonIcon = Icons.add,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bannerBgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: bannerBgColor == const Color(0xFFF5F3FF) ? const Color(0xFFEDE9FE) : const Color(0xFFE0E7FF)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF4B5563),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF3812A6)), // Purple border
              backgroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Row(
              children: [
                Icon(buttonIcon, color: const Color(0xFF3812A6), size: 16),
                const SizedBox(width: 6),
                Text(
                  buttonText,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF3812A6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
