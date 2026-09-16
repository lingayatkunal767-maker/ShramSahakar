import re

with open('lib/features/booking/views/bulk_booking_payment_success_screen.dart', 'r', encoding='utf-8') as f:
    code = f.read()

# Add imports
if 'package:sih_app/l10n/customer_strings.dart' not in code:
    code = code.replace('import \'package:flutter/material.dart\';', 
'''import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/customer_strings.dart';
import '../../../providers/language_provider.dart';''')

# Wrap with ListenableBuilder and add `s`
if 'ListenableBuilder(' not in code:
    code = code.replace('''  @override
  Widget build(BuildContext context) {
    return Scaffold(''', 
'''  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        final s = CustomerStrings.of(languageProvider.currentLanguage);
        return Scaffold(''')
    code = code.replace('''    );
  }

  Widget _buildHeader() {''', 
'''        );
      },
    );
  }

  Widget _buildHeader(CustomerStrings s) {''')

# Update method signatures and calls
methods = ['_buildHeader', '_buildSuccessAlertBox', '_buildOrderDetailsCard', '_buildConfirmationBanner', '_buildWhatHappensNext', '_buildNeedHelpCard', '_buildActionButtons']
for m in methods:
    if m == '_buildActionButtons':
        code = code.replace(f'Widget {m}(BuildContext context)', f'Widget {m}(BuildContext context, CustomerStrings s)')
        code = code.replace(f'{m}(context)', f'{m}(context, s)')
    else:
        code = code.replace(f'Widget {m}()', f'Widget {m}(CustomerStrings s)')
        code = code.replace(f'{m}()', f'{m}(s)')

# String replacements
replacements = {
    "'Payment\\nSuccessful'": 's.paymentSuccessful',
    "'Bulk Order Confirmed'": 's.bulkOrderConfirmed',
    "'Payment Successful!'": 's.paymentSuccessful',
    "'Your advance payment of '": 's.advancePaymentOf',
    "'₹13,250 (25%)'": 's.rupee13250_25percent',
    "'\\nhas been paid successfully.'": 's.hasBeenPaidSuccessfully',
    "'Date & Time: 18 May 2025, 09:41 AM'": 's.dateTime18May',
    "'Transaction ID: '": 's.transactionId',
    "'TXN250518094123'": 's.txnIdValue',
    "'Order Details'": 's.orderDetails',
    "'Order Status: Confirmed'": 's.orderStatusConfirmed',
    "'Cooperative\\nSociety'": 's.cooperativeSociety',
    "'Seva Shram Cooperative\\nSociety'": 's.sevaShramCooperativeSocietyMultiline',
    "'Services\\nRequested'": 's.servicesRequested',
    "'Plumbing, Electrician,\\nCarpenter'": 's.plumbingElectricianCarpenterMultiline',
    "'3 Services'": 's._3Services',
    "'Worker\\nArrangement'": 's.workerArrangement',
    "'I will select the number of\\nworkers'": 's.iWillSelectTheNumberOfWorkers',
    "'Total Workers: 18'": 's.totalWorkers18',
    "'Work Date &\\nTime'": 's.workDateTime',
    "'20 May 2025, 10:00 AM –\\n01:00 PM'": 's.date20May10to1',
    "'Work Location'": 's.workLocation',
    "'123, Shanti Nagar, Near Sai\\nMandir, Pune, Maharashtra\\n411002'": 's.puneAddressMultiline',
    "'Total Estimation'": 's.totalEstimation',
    "'₹53,000'": 's.rupee53000',
    "'Advance Paid (25%)'": 's.advancePaid25',
    "'₹13,250'": 's.rupee13250',
    "'Remaining Amount'": 's.remainingAmount',
    "'₹39,750'": 's.rupee39750',
    "'Your Bulk Order is Confirmed!'": 's.yourBulkOrderIsConfirmed',
    "'Your order has been confirmed with Seva Shram Cooperative Society. Work will start as scheduled on the selected date and time.'": 's.yourOrderHasBeenConfirmedWithSevaShram',
    "'What happens next?'": 's.whatHappensNext',
    "'1. Workers\\nAssigned'": 's.workersAssignedStep',
    "'Society will\\nassign workers\\nfor your order.'": 's.workersAssignedDesc',
    "'2. Notification'": 's.notificationStep2',
    "'You will get\\nupdates about\\nyour order.'": 's.notificationDesc',
    "'3. Work Starts'": 's.workStartsStep3',
    "'Work will start on\\n20 May 2025.'": 's.workStartsDesc',
    "'4. Completion'": 's.completionStep4',
    "'Pay the remaining\\namount after\\nwork completion.'": 's.completionDesc',
    "'Need Help?'": 's.needHelp',
    "'Contact society manager\\nanytime for any queries.'": 's.contactSocietyManager',
    "'Contact Society'": 's.contactSociety',
    "'Back to Home'": 's.backToHome',
    "'View Invoice'": 's.viewInvoice'
}

for k, v in replacements.items():
    code = code.replace(k, v)

with open('lib/features/booking/views/bulk_booking_payment_success_screen.dart', 'w', encoding='utf-8') as f:
    f.write(code)
