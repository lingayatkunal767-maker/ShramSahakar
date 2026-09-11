import 'package:flutter/foundation.dart';

class CustomerStrings {
  final String lang;
  CustomerStrings(this.lang);

  static CustomerStrings of(String lang) => CustomerStrings(lang);

  String _t(String en, String hi, String mr) {
    String value;
    switch (lang) {
      case 'hi': value = hi; break;
      case 'mr': value = mr; break;
      default:   value = en; break;
    }

    const exemptions = ['UPI', 'OTP', 'AI', 'GPS', 'Google Maps', 'ID'];
    if (exemptions.contains(en.trim())) return value;

    if (value.trim().isEmpty) {
      throw StateError('Missing $lang translation for: "$en"');
    }

    assert(() {
      if (lang != 'en') {
        if (hi.trim().isEmpty) throw StateError('Missing Hindi translation for: "$en"');
        if (mr.trim().isEmpty) throw StateError('Missing Marathi translation for: "$en"');
        if (hi == en) throw StateError('Hindi translation is identical to English for: "$en"');
        if (mr == en) throw StateError('Marathi translation is identical to English for: "$en"');
      }
      return true;
    }(), 'Translation validation failed');

    return value;
  }

  // Common mapping
  String get unknownService => _t('Unknown Service', 'अज्ञात सेवा', 'अज्ञात सेवा');
  String serviceNameOf(String key) {
    switch (key.toLowerCase()) {
      case 'plumbing': return _t('Plumbing Service', 'प्लंबिंग सेवा', 'प्लंबिंग सेवा');
      default: return unknownService;
    }
  }

  String get unknownStatus => _t('Unknown Status', 'अज्ञात स्थिति', 'अज्ञात स्थिती');
  String statusNameOf(String key) {
    switch (key.toLowerCase()) {
      case 'confirmed': return _t('Confirmed', 'पुष्टि', 'पुष्टी');
      case 'completed': return _t('Completed', 'पूरा', 'पूर्ण');
      default: return unknownStatus;
    }
  }

  // Dynamic / Interpolated Strings
  String hiName(String name) => _t('Hi, $name \ud83d\udc4b', 'नमस्ते, $name \ud83d\udc4b', 'नमस्कार, $name \ud83d\udc4b');
  String serviceCompletedDesc(String name) => _t('$name has completed your service.', 'आपकी सेवा पूरी हो गई है।', 'तुमची सेवा पूर्ण झाली आहे.');
  String stageOf(int s, int t) => _t('Stage $s of $t', 'चरण $s/$t', 'टप्पा $s/$t');

  // ─── Batch 2-7 Extracted Strings ─────────────────────────────────────
  String get kitchenSinkIsLeaking => _t('Kitchen sink is leaking.', '[HI] Kitchen sink is leaking.', '[MR] Kitchen sink is leaking.');
  String get veryProfessionalAndCompleted => _t('Very professional and completed the work properly.', '[HI] Very professional and completed the work properly.', '[MR] Very professional and completed the work properly.');
  String get num2DaysAgo => _t('2 days ago', '[HI] 2 days ago', '[MR] 2 days ago');
  String get num2mAgo => _t('2m ago', '[HI] 2m ago', '[MR] 2m ago');
  String get num485 => _t('4.8/5', '[HI] 4.8/5', '[MR] 4.8/5');
  String get num5Years => _t('5+ Years', '[HI] 5+ Years', '[MR] 5+ Years');
  String get num5YrsExpTap => _t('5+ Yrs Exp • Tap Repair, Pipe Fitting, Leak Repair', '[HI] 5+ Yrs Exp • Tap Repair, Pipe Fitting, Leak Repair', '[MR] 5+ Yrs Exp • Tap Repair, Pipe Fitting, Leak Repair');
  String get aPhotoHelpsThe => _t('A photo helps the worker understand your request better.', '[HI] A photo helps the worker understand your request better.', '[MR] A photo helps the worker understand your request better.');
  String get aiRecommended => _t('AI Recommended', '[HI] AI Recommended', '[MR] AI Recommended');
  String get amountDueNow => _t('AMOUNT DUE NOW', '[HI] AMOUNT DUE NOW', '[MR] AMOUNT DUE NOW');
  String get acceptStartService => _t('Accept & Start Service', '[HI] Accept & Start Service', '[MR] Accept & Start Service');
  String get activeMemberAhmednagarnmaharashtra => _t('Active Member • Ahmednagar,\nMaharashtra', '[HI] Active Member • Ahmednagar,\nMaharashtra', '[MR] Active Member • Ahmednagar,\nMaharashtra');
  String get addAPhoto => _t('Add a photo', '[HI] Add a photo', '[MR] Add a photo');
  String get ahmednagar => _t('Ahmednagar', '[HI] Ahmednagar', '[MR] Ahmednagar');
  String get ahmednagarMh => _t('Ahmednagar, MH', '[HI] Ahmednagar, MH', '[MR] Ahmednagar, MH');
  String get ahmednagarMaharashtra => _t('Ahmednagar, Maharashtra', '[HI] Ahmednagar, Maharashtra', '[MR] Ahmednagar, Maharashtra');
  String get allProfessionalsAreBackground => _t('All professionals are background verified for your safety and peace of mind.', '[HI] All professionals are background verified for your safety and peace of mind.', '[MR] All professionals are background verified for your safety and peace of mind.');
  String get allTime => _t('All time', '[HI] All time', '[MR] All time');
  String get allWorkersAreBackground => _t('All workers are background verified and trusted', '[HI] All workers are background verified and trusted', '[MR] All workers are background verified and trusted');
  String get allYourTransactionsIn => _t('All your transactions in one place', '[HI] All your transactions in one place', '[MR] All your transactions in one place');
  String get alreadyPaidTotal => _t('Already Paid Total', '[HI] Already Paid Total', '[MR] Already Paid Total');
  String get amountDueNowAlt => _t('Amount Due Now', '[HI] Amount Due Now', '[MR] Amount Due Now');
  String get approvedEstimate => _t('Approved Estimate', '[HI] Approved Estimate', '[MR] Approved Estimate');
  String get approvedServiceEstimate => _t('Approved Service Estimate', '[HI] Approved Service Estimate', '[MR] Approved Service Estimate');
  String get areYouSureYou => _t('Are you sure you want to decline? The worker will be notified.', '[HI] Are you sure you want to decline? The worker will be notified.', '[MR] Are you sure you want to decline? The worker will be notified.');
  String get autoAssign => _t('Auto Assign', '[HI] Auto Assign', '[MR] Auto Assign');
  String get autoAssignAWorker => _t('Auto Assign a Worker', '[HI] Auto Assign a Worker', '[MR] Auto Assign a Worker');
  String get autoMatchWorkers => _t('Auto Match Workers', '[HI] Auto Match Workers', '[MR] Auto Match Workers');
  String get baseWorkingCharges => _t('Base Working Charges', '[HI] Base Working Charges', '[MR] Base Working Charges');
  String get basedOnYourRequirements => _t('Based on your requirements, we found the best matches.', '[HI] Based on your requirements, we found the best matches.', '[MR] Based on your requirements, we found the best matches.');
  String get basicLabour => _t('Basic Labour', '[HI] Basic Labour', '[MR] Basic Labour');
  String get bestMatch => _t('Best Match', '[HI] Best Match', '[MR] Best Match');
  String get billIncludesTheApproved => _t('Bill includes the approved service work and any additional work/materials recorded by the worker.', '[HI] Bill includes the approved service work and any additional work/materials recorded by the worker.', '[MR] Bill includes the approved service work and any additional work/materials recorded by the worker.');
  String get book => _t('Book', '[HI] Book', '[MR] Book');
  String get bookService => _t('Book Service', '[HI] Book Service', '[MR] Book Service');
  String get charges => _t('CHARGES', '[HI] CHARGES', '[MR] CHARGES');
  String get customer => _t('CUSTOMER', '[HI] CUSTOMER', '[MR] CUSTOMER');
  String get callingWorker => _t('Calling worker...', '[HI] Calling worker...', '[MR] Calling worker...');
  String get calling => _t('Calling...', '[HI] Calling...', '[MR] Calling...');
  String get cancelRequest => _t('Cancel Request', '[HI] Cancel Request', '[MR] Cancel Request');
  String get change => _t('Change', '[HI] Change', '[MR] Change');
  String get choosePaymentMethod => _t('Choose Payment Method', '[HI] Choose Payment Method', '[MR] Choose Payment Method');
  String get chooseWorker => _t('Choose Worker', '[HI] Choose Worker', '[MR] Choose Worker');
  String get chooseFromVerifiedProfessionals => _t('Choose from verified professionals', '[HI] Choose from verified professionals', '[MR] Choose from verified professionals');
  String get completedToday => _t('Completed: Today', '[HI] Completed: Today', '[MR] Completed: Today');
  String get completionWorkDetails => _t('Completion & Work Details', '[HI] Completion & Work Details', '[MR] Completion & Work Details');
  String get due => _t('DUE', '[HI] DUE', '[MR] DUE');
  String get damagedPipeReplacedWater => _t('Damaged pipe replaced, water connection repaired, and sink leakage tested successfully.', '[HI] Damaged pipe replaced, water connection repaired, and sink leakage tested successfully.', '[MR] Damaged pipe replaced, water connection repaired, and sink leakage tested successfully.');
  String get declineService => _t('Decline Service', '[HI] Decline Service', '[MR] Decline Service');
  String get declineServiceAlt => _t('Decline Service?', '[HI] Decline Service?', '[MR] Decline Service?');
  String get deleteCitizenAccount => _t('Delete Citizen Account', '[HI] Delete Citizen Account', '[MR] Delete Citizen Account');
  String get describeWhatYouNeed => _t('Describe what you need help with', '[HI] Describe what you need help with', '[MR] Describe what you need help with');
  String get detailedAssessment => _t('Detailed Assessment', '[HI] Detailed Assessment', '[MR] Detailed Assessment');
  String get distance => _t('Distance', '[HI] Distance', '[MR] Distance');
  String get downloadAndManageAll => _t('Download and manage all your invoices', '[HI] Download and manage all your invoices', '[MR] Download and manage all your invoices');
  String get downloadingInvoice => _t('Downloading invoice...', '[HI] Downloading invoice...', '[MR] Downloading invoice...');
  String get dueNow => _t('Due Now', '[HI] Due Now', '[MR] Due Now');
  String get eta12Min => _t('ETA: 12 min', '[HI] ETA: 12 min', '[MR] ETA: 12 min');
  String get editRequest => _t('Edit Request', '[HI] Edit Request', '[MR] Edit Request');
  String get estimateReady => _t('Estimate Ready', '[HI] Estimate Ready', '[MR] Estimate Ready');
  String get estimatedCompletion23Hours => _t('Estimated Completion: 2–3 hours (Expected today)', '[HI] Estimated Completion: 2–3 hours (Expected today)', '[MR] Estimated Completion: 2–3 hours (Expected today)');
  String get estimatedServiceCost => _t('Estimated Service Cost', '[HI] Estimated Service Cost', '[MR] Estimated Service Cost');
  String get experiencedPlumberSpecializingIn => _t('Experienced plumber specializing in household plumbing, tap repair, pipe fitting and leakage repair.', '[HI] Experienced plumber specializing in household plumbing, tap repair, pipe fitting and leakage repair.', '[MR] Experienced plumber specializing in household plumbing, tap repair, pipe fitting and leakage repair.');
  String get experiencedPlumberWith8 => _t('Experienced plumber with 8+ years of work experience. Specializes in leak repair, pipe installation and bathroom fitting.', '[HI] Experienced plumber with 8+ years of work experience. Specializes in leak repair, pipe installation and bathroom fitting.', '[MR] Experienced plumber with 8+ years of work experience. Specializes in leak repair, pipe installation and bathroom fitting.');
  String get finalServiceAmount => _t('FINAL SERVICE AMOUNT', '[HI] FINAL SERVICE AMOUNT', '[MR] FINAL SERVICE AMOUNT');
  String get english => _t('English', '[HI] English', '[MR] English');
  String get language => _t('Language', 'भाषा', 'भाषा');
  String get languageSubtitle => _t('English • हिन्दी • मराठी', 'English • हिन्दी • मराठी', 'English • हिन्दी • मराठी');
  String get filter => _t('Filter', '[HI] Filter', '[MR] Filter');
  String get finalBillReady => _t('Final Bill Ready', '[HI] Final Bill Ready', '[MR] Final Bill Ready');
  String get finalPayment => _t('Final Payment', '[HI] Final Payment', '[MR] Final Payment');
  String get finalServiceAmountAlt => _t('Final Service Amount', '[HI] Final Service Amount', '[MR] Final Service Amount');
  String get finalServicenpayment => _t('Final Service\nPayment', '[HI] Final Service\nPayment', '[MR] Final Service\nPayment');
  String get finalChargesWillBe => _t('Final charges will be shown before service begins. You can review the estimate before approving.', '[HI] Final charges will be shown before service begins. You can review the estimate before approving.', '[MR] Final charges will be shown before service begins. You can review the estimate before approving.');
  String get finalServiceCostWill => _t('Final service cost will be provided after inspection.', '[HI] Final service cost will be provided after inspection.', '[MR] Final service cost will be provided after inspection.');
  String get findMyWorker => _t('Find My Worker', '[HI] Find My Worker', '[MR] Find My Worker');
  String get goBack => _t('Go Back', '[HI] Go Back', '[MR] Go Back');
  String get goodMatch => _t('Good Match', '[HI] Good Match', '[MR] Good Match');
  String get greatServiceFixedThe => _t('Great service! Fixed the leak quickly and professionally. Highly recommended.', '[HI] Great service! Fixed the leak quickly and professionally. Highly recommended.', '[MR] Great service! Fixed the leak quickly and professionally. Highly recommended.');
  String get helpUsFindThe => _t('Help us find the right worker', '[HI] Help us find the right worker', '[MR] Help us find the right worker');
  String get howWasYourExperience => _t('How was your experience?', '[HI] How was your experience?', '[MR] How was your experience?');
  String get iHaveReviewedThe => _t('I have reviewed the final bill and confirm the work is completed satisfactorily.', '[HI] I have reviewed the final bill and confirm the work is completed satisfactorily.', '[MR] I have reviewed the final bill and confirm the work is completed satisfactorily.');
  String get invoice => _t('INVOICE', '[HI] INVOICE', '[MR] INVOICE');
  String get identityVerified => _t('Identity Verified', '[HI] Identity Verified', '[MR] Identity Verified');
  String get innprogress => _t('In\nProgress', '[HI] In\nProgress', '[MR] In\nProgress');
  String get inspectionCompleted => _t('Inspection Completed', '[HI] Inspection Completed', '[MR] Inspection Completed');
  String get invoiceGenerated => _t('Invoice Generated', '[HI] Invoice Generated', '[MR] Invoice Generated');
  String get invoiceDownloaded => _t('Invoice downloaded!', '[HI] Invoice downloaded!', '[MR] Invoice downloaded!');
  String get invoiceWillBeAvailable => _t('Invoice will be available after review.', '[HI] Invoice will be available after review.', '[MR] Invoice will be available after review.');
  String get journeyComplete => _t('Journey Complete', '[HI] Journey Complete', '[MR] Journey Complete');
  String get kitchenSinkIsLeakingAlt => _t('Kitchen sink is leaking', '[HI] Kitchen sink is leaking', '[MR] Kitchen sink is leaking');
  String get manageYourCardsUpi => _t('Manage your cards, UPI and wallets', '[HI] Manage your cards, UPI and wallets', '[MR] Manage your cards, UPI and wallets');
  String get matchReasonPlumbingSpecialist => _t('Match reason: Plumbing specialist.', '[HI] Match reason: Plumbing specialist.', '[MR] Match reason: Plumbing specialist.');
  String get material => _t('Material', '[HI] Material', '[MR] Material');
  String get myInvoices => _t('My Invoices', '[HI] My Invoices', '[MR] My Invoices');
  String get nextSteps => _t('NEXT STEPS', '[HI] NEXT STEPS', '[MR] NEXT STEPS');
  String get noAdditionalCharges => _t('No additional charges.', '[HI] No additional charges.', '[MR] No additional charges.');
  String get notPaidYet => _t('Not Paid Yet', '[HI] Not Paid Yet', '[MR] Not Paid Yet');
  String get notPaidYetnpayAfter => _t('Not Paid Yet\nPay after completion', '[HI] Not Paid Yet\nPay after completion', '[MR] Not Paid Yet\nPay after completion');
  String get notEstimatedYet => _t('Not estimated yet', '[HI] Not estimated yet', '[MR] Not estimated yet');
  String get notifyMeWhenThe => _t('Notify me when the worker responds', '[HI] Notify me when the worker responds', '[MR] Notify me when the worker responds');
  String get originalRequestDetails => _t('ORIGINAL REQUEST DETAILS', '[HI] ORIGINAL REQUEST DETAILS', '[MR] ORIGINAL REQUEST DETAILS');
  String get openingSchedule => _t('Opening Schedule...', '[HI] Opening Schedule...', '[MR] Opening Schedule...');
  String get openingAllReviews => _t('Opening all reviews...', '[HI] Opening all reviews...', '[MR] Opening all reviews...');
  String get openingBookingDetails => _t('Opening booking details...', '[HI] Opening booking details...', '[MR] Opening booking details...');
  String get paid => _t('PAID', '[HI] PAID', '[MR] PAID');
  String get paymentBreakdown => _t('PAYMENT BREAKDOWN', '[HI] PAYMENT BREAKDOWN', '[MR] PAYMENT BREAKDOWN');
  String get payAfterWorkIs => _t('Pay after work is complete', '[HI] Pay after work is complete', '[MR] Pay after work is complete');
  String get payToBook => _t('Pay to book', '[HI] Pay to book', '[MR] Pay to book');
  String get paymentBreakdownAlt => _t('Payment Breakdown', '[HI] Payment Breakdown', '[MR] Payment Breakdown');
  String get paymentMethod => _t('Payment Method', '[HI] Payment Method', '[MR] Payment Method');
  String get paymentPending => _t('Payment Pending', '[HI] Payment Pending', '[MR] Payment Pending');
  String get paymentSummary => _t('Payment Summary', '[HI] Payment Summary', '[MR] Payment Summary');
  String get pendingFinalnbill => _t('Pending Final\nBill', '[HI] Pending Final\nBill', '[MR] Pending Final\nBill');
  String get pleaseCheckTheCompleted => _t('Please check the completed work before proceeding to the final payment. Final bill will be generated next.', '[HI] Please check the completed work before proceeding to the final payment. Final bill will be generated next.', '[MR] Please check the completed work before proceeding to the final payment. Final bill will be generated next.');
  String get pleaseConfirmYouHave => _t('Please confirm you have reviewed the bill first.', '[HI] Please confirm you have reviewed the bill first.', '[MR] Please confirm you have reviewed the bill first.');
  String get pleaseDescribeTheProblem => _t('Please describe the problem.', '[HI] Please describe the problem.', '[MR] Please describe the problem.');
  String get pleaseReviewTheEstimate => _t('Please review the estimate carefully. Service will begin only after you accept.', '[HI] Please review the estimate carefully. Service will begin only after you accept.', '[MR] Please review the estimate carefully. Service will begin only after you accept.');
  String get postMyReviewAnonymously => _t('Post my review anonymously', '[HI] Post my review anonymously', '[MR] Post my review anonymously');
  String get problem => _t('Problem', '[HI] Problem', '[MR] Problem');
  String get problemKitchenSinkIs => _t('Problem: Kitchen sink is leaking.', '[HI] Problem: Kitchen sink is leaking.', '[MR] Problem: Kitchen sink is leaking.');
  String get projectSummary => _t('Project Summary', '[HI] Project Summary', '[MR] Project Summary');
  String get rateReviewWorker => _t('Rate & Review Worker', '[HI] Rate & Review Worker', '[MR] Rate & Review Worker');
  String get readyForInspection => _t('Ready for Inspection', '[HI] Ready for Inspection', '[MR] Ready for Inspection');
  String get recordingVoiceMessage => _t('Recording voice message...', '[HI] Recording voice message...', '[MR] Recording voice message...');
  String get remove => _t('Remove', '[HI] Remove', '[MR] Remove');
  String get replace => _t('Replace', '[HI] Replace', '[MR] Replace');
  String get requestSent => _t('Request Sent', '[HI] Request Sent', '[MR] Request Sent');
  String get requestVisit => _t('Request Visit', '[HI] Request Visit', '[MR] Request Visit');
  String get requestedTime600Pm => _t('Requested Time: 6:00 PM', '[HI] Requested Time: 6:00 PM', '[MR] Requested Time: 6:00 PM');
  String get requests => _t('Requests', '[HI] Requests', '[MR] Requests');
  String get serviceDetails => _t('SERVICE DETAILS', '[HI] SERVICE DETAILS', '[MR] SERVICE DETAILS');
  String get services => _t('SERVICES', '[HI] SERVICES', '[MR] SERVICES');
  String get servicesServiceInvoice => _t('SERVICES · SERVICE INVOICE', '[HI] SERVICES · SERVICE INVOICE', '[MR] SERVICES · SERVICE INVOICE');
  String get savedPaymentMethods => _t('Saved Payment Methods', '[HI] Saved Payment Methods', '[MR] Saved Payment Methods');
  String get securePayment => _t('Secure Payment', '[HI] Secure Payment', '[MR] Secure Payment');
  String get securePaymentYourPayment => _t('Secure Payment · Your payment information is protected.', '[HI] Secure Payment · Your payment information is protected.', '[MR] Secure Payment · Your payment information is protected.');
  String get secureInclusiveCooperative => _t('Secure • Inclusive • Cooperative', '[HI] Secure • Inclusive • Cooperative', '[MR] Secure • Inclusive • Cooperative');
  String get sendRequest => _t('Send Request', '[HI] Send Request', '[MR] Send Request');
  String get servicePricing => _t('Service & Pricing', '[HI] Service & Pricing', '[MR] Service & Pricing');
  String get serviceCharge => _t('Service Charge', '[HI] Service Charge', '[MR] Service Charge');
  String get serviceCompletedBillPaid => _t('Service Completed & Bill Paid', '[HI] Service Completed & Bill Paid', '[MR] Service Completed & Bill Paid');
  String get serviceCost => _t('Service Cost', '[HI] Service Cost', '[MR] Service Cost');
  String get serviceLocation => _t('Service Location', '[HI] Service Location', '[MR] Service Location');
  String get servicePayment => _t('Service Payment', '[HI] Service Payment', '[MR] Service Payment');
  String get serviceProgress => _t('Service Progress', '[HI] Service Progress', '[MR] Service Progress');
  String get serviceSummary => _t('Service Summary', '[HI] Service Summary', '[MR] Service Summary');
  String get serviceTotal => _t('Service Total', '[HI] Service Total', '[MR] Service Total');
  String get serviceHasBeenCancelled => _t('Service has been cancelled.', '[HI] Service has been cancelled.', '[MR] Service has been cancelled.');
  String get shareInvoice => _t('Share Invoice', '[HI] Share Invoice', '[MR] Share Invoice');
  String get shareAFewDetails => _t('Share a few details about your problem and our AI will find suitable cooperative workers for you.', '[HI] Share a few details about your problem and our AI will find suitable cooperative workers for you.', '[MR] Share a few details about your problem and our AI will find suitable cooperative workers for you.');
  String get sharingInvoice => _t('Sharing invoice...', '[HI] Sharing invoice...', '[MR] Sharing invoice...');
  String get skillsExpertise => _t('Skills & Expertise', '[HI] Skills & Expertise', '[MR] Skills & Expertise');
  String get skillsVerified => _t('Skills Verified', '[HI] Skills Verified', '[MR] Skills Verified');
  String get smartIdMh268842 => _t('Smart ID #MH-26-8842', '[HI] Smart ID #MH-26-8842', '[MR] Smart ID #MH-26-8842');
  String get startsAt => _t('Starts at', '[HI] Starts at', '[MR] Starts at');
  String get startsFrom => _t('Starts from', '[HI] Starts from', '[MR] Starts from');
  String get submitRating => _t('Submit Rating', '[HI] Submit Rating', '[MR] Submit Rating');
  String get successful => _t('Successful', '[HI] Successful', '[MR] Successful');
  String get totalAmountPaid => _t('TOTAL AMOUNT PAID', '[HI] TOTAL AMOUNT PAID', '[MR] TOTAL AMOUNT PAID');
  String get totalPaid => _t('TOTAL PAID', '[HI] TOTAL PAID', '[MR] TOTAL PAID');
  String get totalProjectCost => _t('TOTAL PROJECT COST', '[HI] TOTAL PROJECT COST', '[MR] TOTAL PROJECT COST');
  String get takePhoto => _t('Take Photo', '[HI] Take Photo', '[MR] Take Photo');
  String get tapToAddPhoto => _t('Tap to add photo', '[HI] Tap to add photo', '[MR] Tap to add photo');
  String get tellUsAboutYour => _t('Tell us about your problem', '[HI] Tell us about your problem', '[MR] Tell us about your problem');
  String get tellUsYourProblem => _t('Tell us your problem', '[HI] Tell us your problem', '[MR] Tell us your problem');
  String get thankYouForUsing => _t('Thank you for using Services Cooperative Gig Platform.', '[HI] Thank you for using Services Cooperative Gig Platform.', '[MR] Thank you for using Services Cooperative Gig Platform.');
  String get theWorkerWillInspect => _t('The worker will inspect the problem and prepare an estimate.', '[HI] The worker will inspect the problem and prepare an estimate.', '[MR] The worker will inspect the problem and prepare an estimate.');
  String get thisChargeWasPaid => _t('This charge was paid for the worker\\', '[HI] This charge was paid for the worker\\', '[MR] This charge was paid for the worker\\');
  String get tier1 => _t('Tier 1', '[HI] Tier 1', '[MR] Tier 1');
  String get todayAvailable => _t('Today Available', '[HI] Today Available', '[MR] Today Available');
  String get today600Pm => _t('Today • 6:00 PM', '[HI] Today • 6:00 PM', '[MR] Today • 6:00 PM');
  String get today600PmAlt => _t('Today, 6:00 PM', '[HI] Today, 6:00 PM', '[MR] Today, 6:00 PM');
  String get todayn600Pm => _t('Today\n• 6:00 PM', '[HI] Today\n• 6:00 PM', '[MR] Today\n• 6:00 PM');
  String get topRated => _t('Top Rated', '[HI] Top Rated', '[MR] Top Rated');
  String get topMatchesForYour => _t('Top matches for your request', '[HI] Top matches for your request', '[MR] Top matches for your request');
  String get totalDueNow => _t('Total Due Now', '[HI] Total Due Now', '[MR] Total Due Now');
  String get trySelectingADifferent => _t('Try selecting a different category.', '[HI] Try selecting a different category.', '[MR] Try selecting a different category.');
  String get uploadPhoto => _t('Upload Photo', '[HI] Upload Photo', '[MR] Upload Photo');
  String get verifiedCooperativeWorker => _t('VERIFIED COOPERATIVE WORKER', '[HI] VERIFIED COOPERATIVE WORKER', '[MR] VERIFIED COOPERATIVE WORKER');
  String get verifiedTrustedProfessionals => _t('Verified & Trusted Professionals', '[HI] Verified & Trusted Professionals', '[MR] Verified & Trusted Professionals');
  String get verifiedCitizenMember => _t('Verified Citizen Member', '[HI] Verified Citizen Member', '[MR] Verified Citizen Member');
  String get verifiedCooperativeWorkerAlt => _t('Verified Cooperative Worker', '[HI] Verified Cooperative Worker', '[MR] Verified Cooperative Worker');
  String get verifiedCustomer => _t('Verified Customer', '[HI] Verified Customer', '[MR] Verified Customer');
  String get verifyPay => _t('Verify & Pay', '[HI] Verify & Pay', '[MR] Verify & Pay');
  String get viewAllReviews => _t('View All Reviews->', '[HI] View All Reviews->', '[MR] View All Reviews->');
  String get viewAllReviewsAlt => _t('View All Reviews→', '[HI] View All Reviews→', '[MR] View All Reviews→');
  String get viewBookingDetails => _t('View Booking Details >', '[HI] View Booking Details >', '[MR] View Booking Details >');
  String get viewFinalBill => _t('View Final Bill', '[HI] View Final Bill', '[MR] View Final Bill');
  String get viewSchedule => _t('View Schedule >', '[HI] View Schedule >', '[MR] View Schedule >');
  String get visitingInspection => _t('Visiting / Inspection', '[HI] Visiting / Inspection', '[MR] Visiting / Inspection');
  String get visitingInspectionCharge => _t('Visiting / Inspection Charge', '[HI] Visiting / Inspection Charge', '[MR] Visiting / Inspection Charge');
  String get visitingCharges => _t('Visiting Charges', '[HI] Visiting Charges', '[MR] Visiting Charges');
  String get visitinginspection => _t('Visiting/Inspection', '[HI] Visiting/Inspection', '[MR] Visiting/Inspection');
  String get voiceMessageSent => _t('Voice message sent!', '[HI] Voice message sent!', '[MR] Voice message sent!');
  String get worker => _t('WORKER', '[HI] WORKER', '[MR] WORKER');
  String get workerIsChecking => _t('WORKER IS CHECKING:', '[HI] WORKER IS CHECKING:', '[MR] WORKER IS CHECKING:');
  String get waitingForWorkerResponse => _t('Waiting for worker response', '[HI] Waiting for worker response', '[MR] Waiting for worker response');
  String get waitingForYourApproval => _t('Waiting for your approval', '[HI] Waiting for your approval', '[MR] Waiting for your approval');
  String get weMatchedWorkersBased => _t('We matched workers based on skills, availability, location, experience and ratings.', '[HI] We matched workers based on skills, availability, location, experience and ratings.', '[MR] We matched workers based on skills, availability, location, experience and ratings.');
  String get wellMatchTheBest => _t('We\'ll match the best available professional instantly.', '[HI] We\'ll match the best available professional instantly.', '[MR] We\'ll match the best available professional instantly.');
  String get whenDoYouNeed => _t('When do you need the worker?', '[HI] When do you need the worker?', '[MR] When do you need the worker?');
  String get workIncluded => _t('Work Included:', '[HI] Work Included:', '[MR] Work Included:');
  String get workPhotos => _t('Work Photos', '[HI] Work Photos', '[MR] Work Photos');
  String get workSummary => _t('Work Summary', '[HI] Work Summary', '[MR] Work Summary');
  String get workerAcceptedYournrequest => _t('Worker Accepted Your\nRequest!', '[HI] Worker Accepted Your\nRequest!', '[MR] Worker Accepted Your\nRequest!');
  String get workerHasArrived => _t('Worker Has Arrived', '[HI] Worker Has Arrived', '[MR] Worker Has Arrived');
  String get workingCharge => _t('Working Charge', '[HI] Working Charge', '[MR] Working Charge');
  String get wouldYouRecommendThis => _t('Would you recommend this worker?', '[HI] Would you recommend this worker?', '[MR] Would you recommend this worker?');
  String get yourRequestSummary => _t('YOUR REQUEST SUMMARY', '[HI] YOUR REQUEST SUMMARY', '[MR] YOUR REQUEST SUMMARY');
  String get yesDecline => _t('Yes, Decline', '[HI] Yes, Decline', '[MR] Yes, Decline');
  String get yourInvoiceHasBeen => _t('Your invoice has been generated and saved.', '[HI] Your invoice has been generated and saved.', '[MR] Your invoice has been generated and saved.');
  String get yourPaymentHasBeen => _t('Your payment has been recorded successfully. No dues remain.', '[HI] Your payment has been recorded successfully. No dues remain.', '[MR] Your payment has been recorded successfully. No dues remain.');
  String get yourSafetyIsOur => _t('Your safety is our priority', '[HI] Your safety is our priority', '[MR] Your safety is our priority');
  String get yourServiceHasBeen => _t('Your service has been completed.', '[HI] Your service has been completed.', '[MR] Your service has been completed.');
  String get yourServiceHasBeenAlt => _t('Your service has been completed. Please review the final charges.', '[HI] Your service has been completed. Please review the final charges.', '[MR] Your service has been completed. Please review the final charges.');
  String get yourServiceInvoiceIs => _t('Your service invoice is ready', '[HI] Your service invoice is ready', '[MR] Your service invoice is ready');
  String get yourServiceIsCurrently => _t('Your service is currently in progress. You will receive the final bill after the worker completes the work.', '[HI] Your service is currently in progress. You will receive the final bill after the worker completes the work.', '[MR] Your service is currently in progress. You will receive the final bill after the worker completes the work.');
  String get atCost => _t('at cost', '[HI] at cost', '[MR] at cost');
  String get paidAlt => _t('— PAID ✓', '[HI] — PAID ✓', '[MR] — PAID ✓');
  String get completed => _t('✓ Completed', '[HI] ✓ Completed', '[MR] ✓ Completed');
  String get demoMode => _t('🔧 Demo Mode', '[HI] 🔧 Demo Mode', '[MR] 🔧 Demo Mode');

  String get paymentSuccessful => _t('Payment Successful', '[HI] Payment Successful', '[MR] Payment Successful');
  String get trackWorker => _t('Track Worker', '[HI] Track Worker', '[MR] Track Worker');
  String get listeningForVoiceCommands => _t('Listening for voice commands...', '[HI] Listening for voice commands...', '[MR] Listening for voice commands...');
  String get no => _t('No', '[HI] No', '[MR] No');
}
