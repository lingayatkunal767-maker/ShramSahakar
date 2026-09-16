import re

with open('lib/features/booking/views/bulk_booking_reject_estimation_screen.dart', 'r', encoding='utf-8') as f:
    code = f.read()

# Fix the _reasons list and _selectedReason
if 'String _selectedReason = ' in code:
    code = code.replace("  String _selectedReason = 'Estimation is too high';", "  int _selectedReasonIndex = 0;")
    
    reasons_list_str = '''  final List<String> _reasons = [
    s.estimationTooHigh,
    s.someServicesNotRequired,
    s.materialCostIsTooHigh,
    s.workerCountIsMoreThanRequired,
    s.needChangesInServicesOrWorkers,
    s.otherPleaseSpecify,
  ];'''
    code = code.replace(reasons_list_str, '')

# Change _reasons mapping to getReasons(s) in _buildReasonSection
if '..._reasons.map((reason) {' in code:
    old_mapping = '''              ..._reasons.map((reason) {
                final isSelected = _selectedReason == reason;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _selectedReason = reason;
                      });
                    },'''
    new_mapping = '''              ...[
                s.estimationTooHigh,
                s.someServicesNotRequired,
                s.materialCostIsTooHigh,
                s.workerCountIsMoreThanRequired,
                s.needChangesInServicesOrWorkers,
                s.otherPleaseSpecify,
              ].asMap().entries.map((entry) {
                final int idx = entry.key;
                final String reason = entry.value;
                final isSelected = _selectedReasonIndex == idx;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _selectedReasonIndex = idx;
                      });
                    },'''
    code = code.replace(old_mapping, new_mapping)

with open('lib/features/booking/views/bulk_booking_reject_estimation_screen.dart', 'w', encoding='utf-8') as f:
    f.write(code)
