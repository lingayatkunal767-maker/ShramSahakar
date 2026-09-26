import sys, os, re
sys.stdout.reconfigure(encoding='utf-8')

REPLACEMENTS = {
    # ai_worker_matching_screen equivalents in manual booking
    r"'Describe the Work / Problem'": "languageProvider.customerStrings.describeWorkProblem",
    r"'e.g. Kitchen sink pipe is leaking heavily...'": "languageProvider.customerStrings.egKitchenSinkLeaking",
    r"'Upload Image (Optional)'": "languageProvider.customerStrings.uploadImageOptional",
    r"'Schedule Date & Time'": "languageProvider.customerStrings.scheduleDateTime",
    r"'You will be asked to pay ₹100 only if the worker accepts your request.'": "languageProvider.customerStrings.pay100IfAccepted",
    r"'Book \${worker['name']}'": "languageProvider.customerStrings.bookWorker(worker['name'] ?? '')",
    r"'\${_filteredWorkers.length} workers found'": "languageProvider.customerStrings.workersFoundCount(_filteredWorkers.length.toString())",
    r"'Waiting for \${widget.worker['name']}...'": "languageProvider.customerStrings.waitingForWorker(widget.worker['name'] ?? '')",
    r"'Your service request has been sent to \${widget.worker['name']}'": "languageProvider.customerStrings.serviceRequestSentTo(widget.worker['name'] ?? '')",
    r"'Date: \${DateFormat(\'dd MMM, yyyy\').format(DateTime.now())}'": "languageProvider.customerStrings.dateValue(DateFormat('dd MMM, yyyy').format(DateTime.now()))",
    r"'\${widget.scheduledDate}, \${widget.scheduledTime}'": "languageProvider.customerStrings.dateAndTimeValue(widget.scheduledDate, widget.scheduledTime)",
    r"'Edit Request'": "languageProvider.customerStrings.editRequest",
    r"'Back to Home'": "languageProvider.customerStrings.backToHome",
    r"'Verify & Pay'": "languageProvider.customerStrings.verifyAndPay",
    r"'Payment Method'": "languageProvider.customerStrings.paymentMethod",
    r"'Choose Payment Method'": "languageProvider.customerStrings.choosePaymentMethod",
    r"'UPI'": "languageProvider.customerStrings.upi",
    r"'Total Due Now'": "languageProvider.customerStrings.totalDueNow",
    r"'Total Due'": "languageProvider.customerStrings.totalDue",
    r"'Amount Due Now'": "languageProvider.customerStrings.amountDueNow",
    r"'AMOUNT DUE NOW'": "languageProvider.customerStrings.amountDueNowCaps",
    r"'Final Payment'": "languageProvider.customerStrings.finalPayment",
    r"'Final service cost will be provided after inspection.'": "languageProvider.customerStrings.finalCostAfterInspection",
    r"'Payment Breakdown'": "languageProvider.customerStrings.paymentBreakdown",
    r"'Visiting / Inspection Charge'": "languageProvider.customerStrings.visitingInspectionCharge",
    r"'Visiting / Inspection'": "languageProvider.customerStrings.visitingInspection",
    r"'Service Charge'": "languageProvider.customerStrings.serviceCharge",
    r"'Secure Payment · Your payment information is protected.'": "languageProvider.customerStrings.securePaymentInfo",
    r"'Your service has been completed.'": "languageProvider.customerStrings.serviceCompleted",
    r"'Your service invoice is ready'": "languageProvider.customerStrings.serviceInvoiceReady",
    r"'Invoice Generated'": "languageProvider.customerStrings.invoiceGenerated",
    r"'Download Invoice'": "languageProvider.customerStrings.downloadInvoice",
    r"'Share Invoice'": "languageProvider.customerStrings.shareInvoice",
    r"'Payment Pending'": "languageProvider.customerStrings.paymentPending",
    r"'Successful'": "languageProvider.customerStrings.successful",
    r"'PAID'": "languageProvider.customerStrings.paidCaps",
    r"'\$value PAID'": "languageProvider.customerStrings.valuePaid(value.toString())",
    r"'TOTAL PAID'": "languageProvider.customerStrings.totalPaidCaps",
    r"'TOTAL PROJECT COST'": "languageProvider.customerStrings.totalProjectCostCaps",
    r"'DUE'": "languageProvider.customerStrings.dueCaps",
    r"'Not estimated yet'": "languageProvider.customerStrings.notEstimatedYet",
    r"'SERVICES · SERVICE INVOICE'": "languageProvider.customerStrings.servicesServiceInvoiceCaps",
    r"'Journey Complete'": "languageProvider.customerStrings.journeyComplete",
    r"'Experience'": "languageProvider.customerStrings.experience",
    r"'Total Jobs'": "languageProvider.customerStrings.totalJobs",
    r"'Requests'": "languageProvider.customerStrings.requests",
    r"'Identity Verified'": "languageProvider.customerStrings.identityVerified",
    r"'Skills Verified'": "languageProvider.customerStrings.skillsVerified",
    r"'Verified Cooperative Worker'": "languageProvider.customerStrings.verifiedCooperativeWorker",
    r"'Verified Customer'": "languageProvider.customerStrings.verifiedCustomer",
    r"'Today Available'": "languageProvider.customerStrings.todayAvailable",
    r"'Plumbing'": "languageProvider.customerStrings.plumbingService",
    r"'Plumber'": "languageProvider.customerStrings.plumberWorker",
    r"'Plumbing (\$service)'": "languageProvider.customerStrings.plumbingServiceDyn(service)",
    r"'\$step'": "languageProvider.customerStrings.stepDyn(step.toString())",
    r"'\${worker[\'rating\']} / 5'": "languageProvider.customerStrings.ratingDyn(worker['rating'].toString())",
    r"'\${worker[\'rating\']}/5'": "languageProvider.customerStrings.ratingDynNoSpace(worker['rating'].toString())",
    r"'\${widget.worker[\'rating\']}/5'": "languageProvider.customerStrings.ratingDynNoSpace(widget.worker['rating'].toString())",
    r"'4.8/5'": "languageProvider.customerStrings.rating4_8",
    r"'Kitchen sink is leaking'": "languageProvider.customerStrings.kitchenSinkLeakingNoDot",
    r"'Service & Pricing'": "languageProvider.customerStrings.serviceAndPricing",
    r"'₹100'": "languageProvider.customerStrings.rupee100",
    r"'₹550'": "languageProvider.customerStrings.rupee550",
    r"'₹650'": "languageProvider.customerStrings.rupee650",
    r"'✓ Completed'": "languageProvider.customerStrings.checkCompleted",
    r"'✓PAID'": "languageProvider.customerStrings.checkPaid",
}

NEW_STRINGS_DART = """
  // Phase 2: Manual Booking Flow
  String get describeWorkProblem => _t('Describe the Work / Problem', 'कार्य / समस्या का वर्णन करें', 'काम / समस्येचे वर्णन करा');
  String get egKitchenSinkLeaking => _t('e.g. Kitchen sink pipe is leaking heavily...', 'उदा. किचन सिंक का पाइप बहुत लीक हो रहा है...', 'उदा. स्वयंपाकघरातील सिंक पाईप खूप गळत आहे...');
  String get uploadImageOptional => _t('Upload Image (Optional)', 'छवि अपलोड करें (वैकल्पिक)', 'प्रतिमा अपलोड करा (पर्यायी)');
  String get scheduleDateTime => _t('Schedule Date & Time', 'दिनांक और समय निर्धारित करें', 'तारीख आणि वेळ शेड्यूल करा');
  String get pay100IfAccepted => _t('You will be asked to pay ₹100 only if the worker accepts your request.', 'वर्कर द्वारा आपका अनुरोध स्वीकार करने के बाद ही आपसे ₹100 का भुगतान करने के लिए कहा जाएगा।', 'कामगाराने तुमची विनंती स्वीकारल्यानंतरच तुम्हाला ₹100 भरण्यास सांगितले जाईल.');
  String bookWorker(String name) => _t('Book $name', 'बुक करें $name', 'बुक करा $name');
  String workersFoundCount(String count) => _t('$count workers found', '$count वर्कर मिले', '$count कामगार सापडले');
  String waitingForWorker(String name) => _t('Waiting for $name...', '$name की प्रतीक्षा की जा रही है...', '$name ची वाट पाहत आहे...');
  String serviceRequestSentTo(String name) => _t('Your service request has been sent to $name', 'आपका सेवा अनुरोध $name को भेज दिया गया है', 'तुमची सेवा विनंती $name ला पाठवली आहे');
  String dateValue(String date) => _t('Date: $date', 'दिनांक: $date', 'तारीख: $date');
  String dateAndTimeValue(String date, String time) => _t('$date, $time', '$date, $time', '$date, $time');
  String get editRequest => _t('Edit Request', 'अनुरोध संपादित करें', 'विनंती संपादित करा');
  String get backToHome => _t('Back to Home', 'होम पर वापस जाएं', 'होमवर परत जा');
  String get verifyAndPay => _t('Verify & Pay', 'सत्यापित करें और भुगतान करें', 'पडताळणी करा आणि पैसे द्या');
  String get paymentMethod => _t('Payment Method', 'भुगतान का तरीका', 'पेमेंट पद्धत');
  String get choosePaymentMethod => _t('Choose Payment Method', 'भुगतान का तरीका चुनें', 'पेमेंट पद्धत निवडा');
  String get upi => _t('UPI', 'UPI', 'UPI');
  String get totalDueNow => _t('Total Due Now', 'कुल देय अब', 'आता एकूण बाकी');
  String get totalDue => _t('Total Due', 'कुल देय', 'एकूण बाकी');
  String get amountDueNow => _t('Amount Due Now', 'अब देय राशि', 'आता देय रक्कम');
  String get amountDueNowCaps => _t('AMOUNT DUE NOW', 'अब देय राशि', 'आता देय रक्कम');
  String get finalPayment => _t('Final Payment', 'अंतिम भुगतान', 'अंतिम पेमेंट');
  String get finalCostAfterInspection => _t('Final service cost will be provided after inspection.', 'निरीक्षण के बाद अंतिम सेवा लागत प्रदान की जाएगी।', 'तपासणीनंतर अंतिम सेवा खर्च दिला जाईल.');
  String get paymentBreakdown => _t('Payment Breakdown', 'भुगतान विवरण', 'पेमेंट तपशील');
  String get visitingInspectionCharge => _t('Visiting / Inspection Charge', 'विजिटिंग / निरीक्षण शुल्क', 'भेट / तपासणी शुल्क');
  String get visitingInspection => _t('Visiting / Inspection', 'विजिटिंग / निरीक्षण', 'भेट / तपासणी');
  String get serviceCharge => _t('Service Charge', 'सेवा शुल्क', 'सेवा शुल्क');
  String get securePaymentInfo => _t('Secure Payment · Your payment information is protected.', 'सुरक्षित भुगतान · आपकी भुगतान जानकारी सुरक्षित है।', 'सुरक्षित पेमेंट · तुमची पेमेंट माहिती सुरक्षित आहे.');
  String get serviceCompleted => _t('Your service has been completed.', 'आपकी सेवा पूरी हो गई है।', 'तुमची सेवा पूर्ण झाली आहे.');
  String get serviceInvoiceReady => _t('Your service invoice is ready', 'आपका सेवा चालान तैयार है', 'तुमचे सेवा बीजक तयार आहे');
  String get invoiceGenerated => _t('Invoice Generated', 'चालान उत्पन्न', 'बीजक तयार केले');
  String get downloadInvoice => _t('Download Invoice', 'चालान डाउनलोड करें', 'इनव्हॉइस डाउनलोड करा');
  String get shareInvoice => _t('Share Invoice', 'चालान साझा करें', 'इनव्हॉइस शेअर करा');
  String get paymentPending => _t('Payment Pending', 'भुगतान लंबित', 'पेमेंट प्रलंबित');
  String get successful => _t('Successful', 'सफल', 'यशस्वी');
  String get paidCaps => _t('PAID', 'भुगतान किया', 'पैसे दिले');
  String valuePaid(String value) => _t('$value PAID', '$value भुगतान किया', '$value पैसे दिले');
  String get totalPaidCaps => _t('TOTAL PAID', 'कुल भुगतान', 'एकूण भरलेले');
  String get totalProjectCostCaps => _t('TOTAL PROJECT COST', 'कुल परियोजना लागत', 'एकूण प्रकल्प खर्च');
  String get dueCaps => _t('DUE', 'देय', 'बाकी');
  String get notEstimatedYet => _t('Not estimated yet', 'अभी अनुमानित नहीं', 'अजून अंदाज नाही');
  String get servicesServiceInvoiceCaps => _t('SERVICES · SERVICE INVOICE', 'सेवाएं · सेवा चालान', 'सेवा · सेवा बीजक');
  String get journeyComplete => _t('Journey Complete', 'यात्रा पूरी', 'प्रवास पूर्ण');
  String get experience => _t('Experience', 'अनुभव', 'अनुभव');
  String get totalJobs => _t('Total Jobs', 'कुल नौकरियां', 'एकूण नोकर्‍या');
  String get requests => _t('Requests', 'अनुरोध', 'विनंत्या');
  String get identityVerified => _t('Identity Verified', 'पहचान सत्यापित', 'ओळख पडताळली');
  String get skillsVerified => _t('Skills Verified', 'कौशल सत्यापित', 'कौशल्ये सत्यापित');
  String get verifiedCooperativeWorker => _t('Verified Cooperative Worker', 'सत्यापित सहकारी वर्कर', 'सत्यापित सहकारी कामगार');
  String get verifiedCustomer => _t('Verified Customer', 'सत्यापित ग्राहक', 'सत्यापित ग्राहक');
  String get todayAvailable => _t('Today Available', 'आज उपलब्ध', 'आज उपलब्ध');
  String get plumbingService => _t('Plumbing', 'प्लंबिंग', 'प्लंबिंग');
  String get plumberWorker => _t('Plumber', 'प्लंबर', 'प्लंबर');
  String plumbingServiceDyn(String service) => _t('Plumbing ($service)', 'प्लंबिंग ($service)', 'प्लंबिंग ($service)');
  String stepDyn(String step) => _t('$step', '$step', '$step');
  String ratingDyn(String rating) => _t('$rating / 5', '$rating / 5', '$rating / 5');
  String ratingDynNoSpace(String rating) => _t('$rating/5', '$rating/5', '$rating/5');
  String get rating4_8 => _t('4.8/5', '4.8/5', '4.8/5');
  String get kitchenSinkLeakingNoDot => _t('Kitchen sink is leaking', 'किचन सिंक लीक हो रहा है', 'स्वयंपाकघरातील सिंक गळत आहे');
  String get serviceAndPricing => _t('Service & Pricing', 'सेवा और मूल्य निर्धारण', 'सेवा आणि किंमत');
  String get rupee100 => _t('₹100', '₹100', '₹100');
  String get rupee550 => _t('₹550', '₹550', '₹550');
  String get rupee650 => _t('₹650', '₹650', '₹650');
  String get checkCompleted => _t('✓ Completed', '✓ पूर्ण', '✓ पूर्ण');
  String get checkPaid => _t('✓PAID', '✓भुगतान किया', '✓पैसे दिले');
"""

def append_strings():
    with open(r"c:\SIH-App\lib\l10n\customer_strings.dart", "r", encoding="utf-8") as f:
        content = f.read()
    
    insert_pos = content.rfind("String _t(")
    
    new_content = content[:insert_pos] + NEW_STRINGS_DART + "\n  " + content[insert_pos:]
    with open(r"c:\SIH-App\lib\l10n\customer_strings.dart", "w", encoding="utf-8") as f:
        f.write(new_content)
        
def process_files():
    files = [
        r"c:\SIH-App\lib\features\customer\views\manual_booking_screen.dart",
        r"c:\SIH-App\lib\features\customer\views\manual_booking_form_screen.dart",
        r"c:\SIH-App\lib\features\customer\views\manual_confirm_visit_screen.dart",
        r"c:\SIH-App\lib\features\customer\views\manual_request_sent_screen.dart",
        r"c:\SIH-App\lib\features\customer\views\manual_worker_profile_screen.dart",
        r"c:\SIH-App\lib\features\customer\views\manual_final_payment_screen.dart",
        r"c:\SIH-App\lib\features\customer\views\manual_invoice_screen.dart"
    ]
    
    for filepath in files:
        if not os.path.exists(filepath):
            continue
        with open(filepath, 'r', encoding='utf-8') as f:
            content = f.read()
            
        original = content
        
        IMPORT_LINE = "import '../../../l10n/language_provider.dart';"
        if IMPORT_LINE not in content:
            content = content.replace("import 'package:flutter/material.dart';", f"import 'package:flutter/material.dart';\n{IMPORT_LINE}")
        
        sorted_items = sorted(REPLACEMENTS.items(), key=lambda x: len(x[0]), reverse=True)
        
        for k, v in sorted_items:
            content = content.replace(f"Text({k}", f"Text({v}")
            content = content.replace(f"hintText: {k}", f"hintText: {v}")
            content = content.replace(f"labelText: {k}", f"labelText: {v}")
            content = content.replace(f"_buildSectionTitle({k}", f"_buildSectionTitle({v}")
            
            for sp in [4, 6, 8, 10, 12, 14, 16, 18, 20]:
                spaces = " " * sp
                content = content.replace(f"Text(\n{spaces}{k},", f"Text(\n{spaces}{v},")
                content = content.replace(f"Text(\r\n{spaces}{k},", f"Text(\r\n{spaces}{v},")
                
        if content != original:
            with open(filepath, 'w', encoding='utf-8') as f:
                f.write(content)
            print(f"Updated {os.path.basename(filepath)}")

if __name__ == "__main__":
    append_strings()
    process_files()
