import sys, os, re
sys.stdout.reconfigure(encoding='utf-8')

STRING_MAP = {
    # Navigation
    "'Continue'": "languageProvider.customerStrings.continueBtnLabel",
    "'Back to Home'": "languageProvider.customerStrings.backToHome",
    "'View Invoice'": "languageProvider.customerStrings.viewInvoice",
    "'Pay Advance'": "languageProvider.customerStrings.payAdvance",
    "'Accept Estimation'": "languageProvider.customerStrings.acceptEstimation",
    "'Decline Estimation'": "languageProvider.customerStrings.declineEstimation",
    "'Submit Request'": "languageProvider.customerStrings.submitRequest",
    "'Send Emergency Request'": "languageProvider.customerStrings.sendEmergencyRequest",
    "'Save'": "languageProvider.customerStrings.save",
    "'Cancel'": "languageProvider.customerStrings.cancel",
    "'Change'": "languageProvider.customerStrings.change",
    "'Filter'": "languageProvider.customerStrings.filter",
    "'Download Invoice'": "languageProvider.customerStrings.downloadInvoice",
    "'Share Invoice'": "languageProvider.customerStrings.shareInvoice",
    
    # Status
    "'Request Submitted'": "languageProvider.customerStrings.bulkBookingRequestSent",
    "'Finding Available Workers'": "languageProvider.customerStrings.findingAvailableWorkers",
    "'Worker Assigned'": "languageProvider.customerStrings.workerAssigned",
    "'Work In Progress'": "languageProvider.customerStrings.workInProgress",
    "'Work Completed'": "languageProvider.customerStrings.workCompletedLabel",
    "'Payment Successful'": "languageProvider.customerStrings.paymentSuccessful",
    "'Estimation Declined'": "languageProvider.customerStrings.estimationDeclined",
    "'Advance Payment Confirmed!'": "languageProvider.customerStrings.advancePaymentConfirmed",
    "'Emergency Service'": "languageProvider.customerStrings.emergencyService",
    "'Bulk Booking'": "languageProvider.customerStrings.bulkBooking",
    "'Invoice'": "languageProvider.customerStrings.invoice",
    "'Society Chairman'": "languageProvider.customerStrings.societyChairman",
    
    # Estimation/Cost
    "'Total Workers'": "languageProvider.customerStrings.totalWorkers",
    "'Estimated Duration'": "languageProvider.customerStrings.estimatedDuration",
    "'Start Date'": "languageProvider.customerStrings.startDate",
    "'Total Labour Cost'": "languageProvider.customerStrings.totalLabourCost",
    "'Total Material Cost'": "languageProvider.customerStrings.totalMaterialCost",
    "'Cooperative Society Tax (10%)'": "languageProvider.customerStrings.cooperativeSocietyTax",
    "'Visiting Charge (Adjusted)'": "languageProvider.customerStrings.visitingChargeAdjusted",
    "'TOTAL ESTIMATION'": "languageProvider.customerStrings.totalEstimation",
    "'Advance Payment (25%)'": "languageProvider.customerStrings.advancePayment25Percent",
    "'TOTAL PAID NOW'": "languageProvider.customerStrings.totalPaidNow",
    "'Payment Method'": "languageProvider.customerStrings.paymentMethod",
    "'Advance Paid'": "languageProvider.customerStrings.advancePaid",
    "'Transaction ID'": "languageProvider.customerStrings.transactionId",
    "'Transaction Details'": "languageProvider.customerStrings.transactionDetails",
    "'BULK BOOKING · ADVANCE INVOICE'": "languageProvider.customerStrings.bulkBookingAdvanceInvoice",
    "'Bulk Booking - Household Work'": "languageProvider.customerStrings.bulkBookingHouseholdWork",
    "'3 Services • 18 Workers requested'": "languageProvider.customerStrings.threeServicesEighteenWorkers",
    "'Downloading Invoice...'": "languageProvider.customerStrings.downloadingInvoice",
    "'Sharing Invoice...'": "languageProvider.customerStrings.sharingInvoice",
    
    # Location
    "'Your Location'": "languageProvider.customerStrings.yourLocation",
    "'Current'": "languageProvider.customerStrings.current",
    
    # Emergency
    "'Tap to Speak'": "languageProvider.customerStrings.tapToSpeak",
    "'Listening...'": "languageProvider.customerStrings.listening",
    "'Add Photo'": "languageProvider.customerStrings.addPhoto",
    "'Select Service Type'": "languageProvider.customerStrings.selectServiceType",
    
    # Payment
    "'Customer'": "languageProvider.customerStrings.customer",
    "'Society'": "languageProvider.customerStrings.society",
    "'Select Date'": "languageProvider.customerStrings.selectDate",
    "'Work Location'": "languageProvider.customerStrings.workLocation",
    
    # Booking flow
    "'What service do you need?'": "languageProvider.customerStrings.whatServiceDoYouNeed",
    "'Describe the problem'": "languageProvider.customerStrings.describeTheProblem",
    "'Automatic Worker Matching'": "languageProvider.customerStrings.automaticWorkerMatching",
    "'NO VISITING FEE'": "languageProvider.customerStrings.noVisitingFee",
    "'Need Help Immediately?'": "languageProvider.customerStrings.needHelpImmediately",
    "'Emergency Service'": "languageProvider.customerStrings.emergencyService",
    "'Nearby Societies'": "languageProvider.customerStrings.nearbySocieties",
    "'Select Cooperative\\nSociety'": "languageProvider.customerStrings.selectCooperativeSociety",
    "'Select Services'": "languageProvider.customerStrings.selectServicesTitle",
    "'Describe Your\\nWork'": "languageProvider.customerStrings.describeYourWork",
    "'Work Purpose'": "languageProvider.customerStrings.workPurpose",
    "'Select Work Purpose'": "languageProvider.customerStrings.selectWorkPurpose",
    "'Household Work'": "languageProvider.customerStrings.purposeHouseholdWork",
    "'Private Work'": "languageProvider.customerStrings.purposePrivateWork",
    "'Government Work'": "languageProvider.customerStrings.purposeGovernmentWork",
    "'POPULAR'": "languageProvider.customerStrings.popular",
    "'Why do we ask this?'": "languageProvider.customerStrings.whyDoWeAskThis",
    "'Secure • Inclusive • Cooperative'": "languageProvider.customerStrings.secureInclusiveCooperative",
    "'Why choose a society?'": "languageProvider.customerStrings.whyChooseASociety",
    "'Filter'": "languageProvider.customerStrings.filter",
}

files_to_fix = [
    r"c:\SIH-App\lib\features\booking\views\bulk_booking_success_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\final_estimation_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\bulk_booking_payment_success_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\bulk_booking_reject_estimation_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\bulk_booking_review_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\advance_payment_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_finding_workers_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_payment_successful_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_select_payment_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_work_completed_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_work_in_progress_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_worker_assigned_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\select_services_screen.dart",
]

for filepath in files_to_fix:
    if not os.path.exists(filepath):
        continue
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    original = content
    count = 0
    
    # 1. Add import
    IMPORT_LINE = "import '../../../l10n/language_provider.dart';"
    if IMPORT_LINE not in content:
        content = content.replace("import 'package:flutter/material.dart';", f"import 'package:flutter/material.dart';\n{IMPORT_LINE}")
    
    # Just replace the exact string if it's inside Text
    for old_str, new_expr in STRING_MAP.items():
        if f"Text({old_str}" in content:
            content = content.replace(f"Text({old_str}", f"Text({new_expr}")
            count += 1
        
        # for multiline formatting
        for spaces in [4, 6, 8, 10, 12, 14, 16, 18, 20]:
            sp = " " * spaces
            if f"Text(\n{sp}{old_str}," in content:
                content = content.replace(f"Text(\n{sp}{old_str},", f"Text(\n{sp}{new_expr},")
                count += 1
            if f"Text(\r\n{sp}{old_str}," in content:
                content = content.replace(f"Text(\r\n{sp}{old_str},", f"Text(\r\n{sp}{new_expr},")
                count += 1

    if content != original:
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(content)
        print(f"Updated {os.path.basename(filepath)}")
