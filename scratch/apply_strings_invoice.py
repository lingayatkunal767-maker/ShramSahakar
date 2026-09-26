import re

with open('lib/features/booking/views/bulk_booking_invoice_screen.dart', 'r', encoding='utf-8') as f:
    code = f.read()

# Add imports
if 'package:sih_app/l10n/customer_strings.dart' not in code:
    code = code.replace('import \'package:intl/intl.dart\';', 
'''import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';''')

# Wrap with ListenableBuilder and add `s`
if 'ListenableBuilder(' not in code:
    code = code.replace('''  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();''', 
'''  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        final s = CustomerStrings.of(languageProvider.lang);
        final now = DateTime.now();''')
    code = code.replace('''    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {''', 
'''        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, CustomerStrings s) {''')

# Update method signatures and calls
methods = ['_buildAppBar', '_buildTopBanner', '_buildInvoiceCard', '_buildActionButtons']
for m in methods:
    if m == '_buildAppBar' or m == '_buildActionButtons':
        code = code.replace(f'Widget {m}(BuildContext context)', f'Widget {m}(BuildContext context, CustomerStrings s)')
        code = code.replace(f'PreferredSizeWidget {m}(BuildContext context)', f'PreferredSizeWidget {m}(BuildContext context, CustomerStrings s)')
        code = code.replace(f'{m}(context)', f'{m}(context, s)')
    elif m == '_buildInvoiceCard':
        code = code.replace(f'Widget {m}(String invNum, String txnId)', f'Widget {m}(String invNum, String txnId, CustomerStrings s)')
        code = code.replace(f'{m}(invNum, txnId)', f'{m}(invNum, txnId, s)')
    else:
        code = code.replace(f'Widget {m}()', f'Widget {m}(CustomerStrings s)')
        code = code.replace(f'{m}()', f'{m}(s)')

# String replacements
replacements = {
    "'Invoice Generated'": 's.invoiceGenerated',
    "'Your advance payment invoice is ready'": 's.advancePaymentInvoiceReady',
    "'PAID'": 's.paid',
    "'BULK BOOKING · ADVANCE INVOICE'": 's.bulkBookingAdvanceInvoice',
    "'✓PAID'": 's.paidWithCheck',
    "'Date: '": 's.dateLabel',
    "'PARTIES'": 's.parties',
    "'Customer'": 's.customerLabel',
    "'Society'": 's.societyLabel',
    "'Seva Shram Cooperative Society'": 's.sevaShramSociety',
    "'SERVICE SUMMARY'": 's.serviceSummary',
    "'Bulk Booking - Household Work'": 's.bulkBookingHouseholdWork',
    "'3 Services • 18 Workers requested'": 's.threeServices18Workers',
    "'Advance Paid'": 's.advancePaid',
    "'ESTIMATION BREAKDOWN'": 's.estimationBreakdown',
    "'Total Labour Cost'": 's.totalLabourCost',
    "'₹36,000'": 's.rupee36000',
    "'Total Material Cost'": 's.totalMaterialCost',
    "'₹12,000'": 's.rupee12000',
    "'Cooperative Society Tax (10%)'": 's.cooperativeSocietyTax10',
    "'₹4,800'": 's.rupee4800',
    "'Visiting Charge (Adjusted)'": 's.visitingChargeAdjusted',
    "'₹200'": 's.rupee200',
    "'TOTAL ESTIMATION'": 's.totalEstimationCaps',
    "'₹53,000'": 's.rupee53000',
    "'PAYMENT SUMMARY'": 's.paymentSummaryCaps',
    "'Advance Payment (25%)'": 's.advancePayment25',
    "'TOTAL PAID NOW'": 's.totalPaidNow',
    "'TRANSACTION DETAILS'": 's.transactionDetailsCaps',
    "'Transaction ID'": 's.transactionId',
    "'Payment Method'": 's.paymentMethod',
    "'UPI'": 's.upi',
    "'Successful'": 's.successful',
    "'Downloading Invoice...'": 's.downloadingInvoice',
    "'Download Invoice'": 's.downloadInvoice',
    "'Sharing Invoice...'": 's.sharingInvoice',
    "'Share Invoice'": 's.shareInvoice',
    "'Back to Home'": 's.backToHome',
    "'Invoice'": 's.invoiceTitle',
    ".withOpacity(": ".withValues(alpha: "
}

for k, v in replacements.items():
    code = code.replace(k, v)

with open('lib/features/booking/views/bulk_booking_invoice_screen.dart', 'w', encoding='utf-8') as f:
    f.write(code)
