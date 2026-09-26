import re

with open('lib/features/booking/views/bulk_booking_reject_estimation_screen.dart', 'r', encoding='utf-8') as f:
    code = f.read()

# Add imports
if 'package:sih_app/l10n/customer_strings.dart' not in code:
    code = code.replace('import \'package:flutter/material.dart\';', 
'''import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';''')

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
        final s = CustomerStrings.of(languageProvider.lang);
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
methods = ['_buildHeader', '_buildAlertCard', '_buildRequestSummary', '_buildReasonSection', '_buildInfoNote', '_buildActionButtons']
for m in methods:
    if m == '_buildActionButtons':
        code = code.replace(f'Widget {m}(BuildContext context)', f'Widget {m}(BuildContext context, CustomerStrings s)')
        code = code.replace(f'{m}(context)', f'{m}(context, s)')
    else:
        code = code.replace(f'Widget {m}()', f'Widget {m}(CustomerStrings s)')
        code = code.replace(f'{m}()', f'{m}(s)')

# String replacements
replacements = {
    "'Estimation is too high'": 's.estimationTooHigh',
    "'Some services/charges are not required'": 's.someServicesNotRequired',
    "'Material cost is too high'": 's.materialCostIsTooHigh',
    "'Worker count is more than required'": 's.workerCountIsMoreThanRequired',
    "'Need changes in services or workers'": 's.needChangesInServicesOrWorkers',
    "'Other (Please specify)'": 's.otherPleaseSpecify',
    "'Reject Estimation'": 's.rejectEstimationTitle',
    "'Please let us know the reason for rejecting this estimation.'": 's.pleaseLetUsKnowTheReason',
    "'Estimation Rejected'": 's.estimationRejected',
    "'Your estimation will be sent back to the society manager for review and update.'": 's.estimationSentBack',
    "'Request ID'": 's.requestId',
    "'REQ-250520-'": 's.reqPrefix',
    "'00123'": 's.reqSuffix',
    "'Request Summary'": 's.requestSummary',
    "'Cooperative\\nSociety'": 's.cooperativeSociety',
    "'Seva Shram Cooperative\\nSociety'": 's.sevaShramCooperativeSocietyMultiline',
    "'Work Purpose'": 's.selectWorkPurpose',
    "'Household Work'": 's.householdWork',
    "'Services\\nRequested'": 's.servicesRequested',
    "'Plumbing, Electrician,\\nCarpenter'": 's.plumbingElectricianCarpenterMultiline',
    "'3 Services'": 's.threeServices',
    "'Worker\\nArrangement'": 's.workerArrangement',
    "'I will select the number of\\nworkers'": 's.iWillSelectTheNumberOfWorkers',
    "'Total Workers: 18'": 's.totalWorkers18',
    "'Preferred Date &\\nTime'": 's.preferredDateSectionTitle',
    "'20 May 2025, 10:00 AM –\\n01:00 PM'": 's.date20May10to1',
    "'Work Location'": 's.workLocation',
    "'123, Shanti Nagar, Near Sai\\nMandir, Pune, Maharashtra\\n411002'": 's.puneAddressMultiline',
    "'Total Estimation'": 's.totalEstimation',
    "'₹53,000'": 's.rupee53000',
    "'Advance Paid (25%)'": 's.advancePaid25',
    "'₹13,250'": 's.rupee13250',
    "'Reason for Rejection'": 's.reasonForRejection',
    "'Please select a reason and add any additional details.'": 's.pleaseSelectAReason',
    "'Additional Comments (Optional)'": 's.additionalCommentsOptional',
    "'Write your comments here...'": 's.writeYourCommentsHere',
    "'0/300'": 's.zeroBy300',
    "'Your feedback will help the society manager update the estimation. You will be notified once the revised estimation is ready.'": 's.yourFeedbackWillHelp',
    "'Cancel'": 's.cancel',
    "'Submit Rejection'": 's.submitRejection'
}

for k, v in replacements.items():
    code = code.replace(k, v)

with open('lib/features/booking/views/bulk_booking_reject_estimation_screen.dart', 'w', encoding='utf-8') as f:
    f.write(code)
