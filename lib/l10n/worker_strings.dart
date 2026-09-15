// ignore_for_file: non_constant_identifier_names

/// Central translation table for ALL worker-facing screens.
/// Supports English (en), Hindi (hi), and Marathi (mr).
/// 200+ keys covering every screen, dialog, snackbar, status, and label.
class WorkerStrings {
  final String lang;
  const WorkerStrings._(this.lang);

  static const WorkerStrings _en = WorkerStrings._('en');
  static const WorkerStrings _hi = WorkerStrings._('hi');
  static const WorkerStrings _mr = WorkerStrings._('mr');

  factory WorkerStrings.of(String lang) {
    switch (lang) {
      case 'hi': return _hi;
      case 'mr': return _mr;
      default:   return _en;
    }
  }

  // ─── App Bar / Logo ────────────────────────────────────────────────────────
  String get appName           => _t('ShramSahakar',    'श्रमसहकार',      'श्रमसहाकर');
  String get sos               => _t('SOS', 'एसओएस', 'एसओएस');
  String get servicesPro       => _t('SERVICES PRO',    'सेवाएं प्रो',     'सेवा प्रो');
  String get societyMember     => _t('Society Member Co-op', 'सोसाइटी सदस्य सहकारी', 'सोसायटी सदस्य सहकारी');

  // ─── Greeting ──────────────────────────────────────────────────────────────
  String get goodMorning       => _t('Good morning',    'सुप्रभात',        'शुभ सकाळ');
  String get goodAfternoon     => _t('Good afternoon',  'शुभ दोपहर',       'शुभ दुपार');
  String get goodEvening       => _t('Good evening',    'शुभ संध्या',      'शुभ संध्याकाळ');
  String get verifiedWorker    => _t('Verified Worker Member', 'सत्यापित कर्मचारी सदस्य', 'सत्यापित कामगार सदस्य');
  String get activeMember      => _t('Active Member',   'सक्रिय सदस्य',   'सक्रिय सदस्य');

  // ─── Availability Card ─────────────────────────────────────────────────────
  String get availability      => _t('Availability',    'उपलब्धता',       'उपलब्धता');
  String get online            => _t('Online',          'ऑनलाइन',         'ऑनलाइन');
  String get offline           => _t('Offline',         'ऑफलाइन',         'ऑफलाइन');
  String get available         => _t('Available',       'उपलब्ध',         'उपलब्ध');
  String get unavailable       => _t('Unavailable',     'अनुपलब्ध',       'अनुपलब्ध');

  // ─── Emergency Card ────────────────────────────────────────────────────────
  String get emergency         => _t('Emergency',       'आपातकाल',        'आणीबाणी');
  String get active            => _t('Active',          'सक्रिय',         'सक्रिय');
  String get standby           => _t('Standby',         'प्रतीक्षा में',  'प्रतीक्षेत');

  // ─── Today Summary ─────────────────────────────────────────────────────────
  String get todaysSummary     => _t("Today's Summary", 'आज का सारांश',   'आजचा सारांश');
  String get shift             => _t('Shift',           'शिफ्ट',          'शिफ्ट');
  String get jobs              => _t('Jobs',            'काम',            'कामे');
  String get assigned          => _t('Assigned',        'सौंपे गए',       'नियुक्त');
  String get done              => _t('Done',            'पूर्ण',          'पूर्ण');
  String get completed         => _t('Completed',       'पूर्ण हुए',      'पूर्ण झाले');
  String get earnings          => _t('Earnings',        'कमाई',           'कमाई');
  String get dividendPool      => _t('+ Dividend pool', '+ लाभांश पूल',  '+ लाभांश पूल');

  // ─── Current Job ───────────────────────────────────────────────────────────
  String get currentJob        => _t('Current Job',     'वर्तमान कार्य',  'सध्याचे काम');
  String get activeDispatch    => _t('Active dispatch', 'सक्रिय प्रेषण', 'सक्रिय प्रेषण');
  String get onTheWay          => _t('On The Way',      'रास्ते में',     'वाटेत');
  String get viewJobDetails    => _t('View Job Details','कार्य विवरण देखें','काम तपशील पहा');

  // ─── Upcoming Booking ──────────────────────────────────────────────────────
  String get upcomingBooking   => _t('Upcoming Booking','आगामी बुकिंग',   'आगामी बुकिंग');
  String get oneNew            => _t('1 new',           '1 नया',          '1 नवीन');

  // ─── New Service Request (Home) ────────────────────────────────────────────
  String get newServiceRequest => _t('New Service Request','नई सेवा अनुरोध','नवीन सेवा विनंती');
  String get coopDirect        => _t('Co-op Direct',    'सहकारी प्रत्यक्ष','सहकारी थेट');
  String get estPayout         => _t('Est. Payout: Standard rate','अनुमानित भुगतान: मानक दर','अंदाजित पेमेंट: मानक दर');
  String get viewRequest       => _t('View Request',    'अनुरोध देखें',  'विनंती पहा');
  String get newJobRequests    => _t('New job requests from customers','ग्राहकों से नए काम के अनुरोध','ग्राहकांकडून नवीन काम विनंत्या');
  String get checkDetailsAccept=> _t('Check the details, accept the job and get started!','विवरण जांचें, काम स्वीकार करें और शुरू करें!','तपशील तपासा, काम स्वीकारा आणि सुरू करा!');

  // ─── Bottom Navigation ─────────────────────────────────────────────────────
  String get navHome           => _t('Home',            'होम',            'मुख्यपृष्ठ');
  String get navJobs           => _t('Jobs',            'काम',            'कामे');
  String get navEarnings       => _t('Earnings',        'कमाई',           'कमाई');
  String get navWelfare        => _t('Welfare',         'कल्याण',         'कल्याण');
  String get navProfile        => _t('Profile',         'प्रोफ़ाइल',      'प्रोफाइल');

  // ─── Service Request Screen ────────────────────────────────────────────────
  String get newRequest        => _t('New Request',     'नया अनुरोध',    'नवीन विनंती');
  String get coopDispatch      => _t('Co-op Dispatch',  'सहकारी प्रेषण', 'सहकारी प्रेषण');
  String get newCall           => _t('NEW CALL',        'नई कॉल',         'नवीन कॉल');
  String get expiresIn         => _t('Expires in',      'समाप्त होता है', 'कालबाह्य होतो');
  String get scheduleConflict  => _t('SCHEDULE CONFLICT','समय सारिणी टकराव','वेळापत्रक संघर्ष');
  String get scheduleOverlap   => _t('Overlap',         'ओवरलैप',        'आच्छादन');
  String get plumbingService   => _t('Plumbing Service','प्लंबिंग सेवा',  'प्लंबिंग सेवा');
  String get customerRequest   => _t('Customer Request','ग्राहक अनुरोध', 'ग्राहक विनंती');
  String get visitingFee       => _t('Visiting Fee',    'भ्रमण शुल्क',   'भेट शुल्क');
  String get upfrontVisitingFee=> _t('UPFRONT VISITING FEE','अग्रिम भ्रमण शुल्क','आगाऊ भेट शुल्क');
  String get accept            => _t('Accept',          'स्वीकार करें',  'स्वीकार करा');
  String get acceptRequest     => _t('Accept Request',  'अनुरोध स्वीकार करें','विनंती स्वीकार करा');
  String get decline           => _t('Decline',         'अस्वीकार करें', 'नकार द्या');
  String get callCustomer      => _t('Call Customer',   'ग्राहक को कॉल करें','ग्राहकाला कॉल करा');
  String get messageCustomer   => _t('Message Customer','ग्राहक को संदेश करें','ग्राहकाला संदेश करा');
  String get reportedIssue     => _t('Reported issue',  'रिपोर्ट की गई समस्या','नोंदवलेली समस्या');
  String get viewOnMap         => _t('View on Map',     'मानचित्र पर देखें','नकाशावर पहा');
  String get reschedule        => _t('Reschedule',      'समय बदलें',      'वेळ बदला');
  String get location          => _t('Location',        'स्थान',           'स्थान');
  String get customer          => _t('Customer',        'ग्राहक',          'ग्राहक');
  String get schedule          => _t('Schedule',        'समय सारिणी',     'वेळापत्रक');
  String get conflict          => _t('Conflict',        'टकराव',           'संघर्ष');
  String get inspectionDiagnosis=> _t('Inspection & diagnosis','निरीक्षण और निदान','तपासणी आणि निदान');
  String get finalServiceAmount=> _t('Final service amount','अंतिम सेवा राशि','अंतिम सेवा रक्कम');

  // ─── Enroute Screen ────────────────────────────────────────────────────────
  String get enroute           => _t('En Route',        'रास्ते में',     'वाटेत');
  String get arrived           => _t("I've Arrived",  'मैं पहुँच गया',  'मी पोहोचलो');
  String get startNavigation   => _t('Start Navigation','नेविगेशन शुरू करें','नेव्हिगेशन सुरू करा');
  String get callNow           => _t('Call Now',        'अभी कॉल करें',  'आत्ता कॉल करा');
  String get distanceAway      => _t('away',            'दूर',            'दूर');
  String get estimatedArrival  => _t('Estimated Arrival','अनुमानित आगमन', 'अंदाजित आगमन');
  String get nextStepEnroute   => _t('Next step: Safety inspection & on-site transparent rate estimate after arrival.','अगला कदम: सुरक्षा निरीक्षण और आगमन के बाद पारदर्शी दर अनुमान।','पुढील पाऊल: सुरक्षा तपासणी आणि आगमनानंतर पारदर्शी दर अंदाज.');
  String get tapOnArrival      => _t('Tap this when you reach the location to notify the customer.','जब आप स्थान पर पहुंचें तो ग्राहक को सूचित करने के लिए इसे टैप करें।','स्थानावर पोहोचल्यावर ग्राहकाला सूचित करण्यासाठी हे टॅप करा.');
  String get onTheWayStatus2   => _t('On The Way',      'रास्ते में',     'वाटेत');
  String get arrivedStatus     => _t('Arrived',         'पहुँचे',         'पोहोचले');
  String get messageCustomerInApp => _t('In-app chat',  'इन-ऐप चैट',     'इन-ॲप चॅट');
  String get maskedLine        => _t('Masked Co-op Line','मास्क्ड सहकारी लाइन','मास्क्ड सहकारी लाइन');

  // ─── Arrived Screen ────────────────────────────────────────────────────────
  String get arrivedTitle      => _t('Arrived at Location','स्थान पर पहुँचे','स्थानावर पोहोचलो');
  String get sendStartRequest  => _t('Send Start Request','प्रारंभ अनुरोध भेजें','प्रारंभ विनंती पाठवा');
  String get beforeYouGo       => _t('BEFORE YOU GO',  'जाने से पहले',   'जाण्यापूर्वी');
  String get safetyFirst       => _t('Safety First',   'सुरक्षा पहले',   'सुरक्षा प्रथम');
  String get safetyFirstDesc   => _t('Assess hazards before entering the site. Do not rush into dangerous conditions.','साइट में प्रवेश से पहले खतरों का मूल्यांकन करें।','साइटमध्ये प्रवेश करण्यापूर्वी धोक्यांचे मूल्यांकन करा.');
  String get documentJob       => _t('Document the job','काम का दस्तावेज़ करें','कामाचे दस्तऐवजीकरण करा');
  String get documentJobDesc   => _t('Take before & after photos. This protects you in case of disputes.','पहले और बाद की तस्वीरें लें।','आधी आणि नंतरचे फोटो घ्या.');

  // ─── Active Service / In Progress ─────────────────────────────────────────
  String get serviceInProgress => _t('Service In Progress','सेवा जारी है',  'सेवा सुरू आहे');
  String get activeService     => _t('Active Service',  'सक्रिय सेवा',   'सक्रिय सेवा');
  String get markComplete      => _t('Mark as Complete','पूर्ण के रूप में चिह्नित करें','पूर्ण म्हणून चिन्हांकित करा');
  String get timeElapsedLabel  => _t('Time Elapsed',    'बीता हुआ समय',  'वेळ निघाला');
  String get addMaterial       => _t('Add Material',    'सामग्री जोड़ें', 'साहित्य जोडा');
  String get inspectionDetails => _t('Inspection Details','निरीक्षण विवरण','तपासणी तपशील');
  String get jobTimeline       => _t('JOB TIMELINE',    'काम की समयरेखा','कामाची टाइमलाइन');
  String get inspectionComplete=> _t('Inspection Complete','निरीक्षण पूर्ण','तपासणी पूर्ण');
  String get whatDidYouFind    => _t('What did you find?','आपको क्या मिला?','तुम्हाला काय आढळले?');
  String get diagnosticLog     => _t('Diagnostic Fault Log','निदान दोष लॉग','निदान दोष लॉग');
  String get documentFaults    => _t('Document issues observed during diagnostic check','निदान के दौरान देखी गई समस्याओं को दस्तावेज़ करें','निदानादरम्यान दिसलेल्या समस्या नोंदवा');
  String get voiceNote         => _t('Voice Note',      'वॉयस नोट',       'व्हॉइस नोट');
  String get requiredWork      => _t('Required Work',   'आवश्यक कार्य',  'आवश्यक काम');
  String get selectAllApply    => _t('Select all that apply','सभी लागू करें','सर्व लागू करा');
  String get repair            => _t('Repair',          'मरम्मत',         'दुरुस्ती');
  String get replacement       => _t('Replacement',     'बदलाव',          'बदली');
  String get installation      => _t('Installation',    'स्थापना',        'स्थापना');
  String get maintenance       => _t('Maintenance',     'रखरखाव',         'देखभाल');
  String get other             => _t('Other',           'अन्य',           'इतर');
  String get materialsTools    => _t('Materials & Tools Required','आवश्यक सामग्री और उपकरण','आवश्यक साहित्य आणि साधने');

  // ─── Estimate Screen ───────────────────────────────────────────────────────
  String get estimate          => _t('Estimate',        'अनुमान',         'अंदाज');
  String get serviceEstimate   => _t('Service Estimate','सेवा अनुमान',    'सेवा अंदाज');
  String get laborCharges      => _t('Labour Charges',  'श्रम शुल्क',    'मजूरी शुल्क');
  String get laborCost         => _t('Labour Cost',     'श्रम लागत',     'मजुरी खर्च');
  String get materialCharges   => _t('Material Charges','सामग्री शुल्क', 'साहित्य शुल्क');
  String get totalEstimate     => _t('Total Estimate',  'कुल अनुमान',    'एकूण अंदाज');
  String get sendEstimate      => _t('Send Estimate to Customer','ग्राहक को अनुमान भेजें','ग्राहकाला अंदाज पाठवा');
  String get estimateApproved  => _t('Estimate Approved!','अनुमान स्वीकृत!','अंदाज मंजूर!');
  String get startWork         => _t('Start Work',      'काम शुरू करें', 'काम सुरू करा');
  String get draft             => _t('DRAFT',           'मसौदा',          'मसुदा');
  String get estimatePrepared  => _t('Estimate Prepared','अनुमान तैयार',  'अंदाज तयार');
  String get actionNeeded      => _t('Action Needed',   'कार्रवाई की जरूरत','कृती आवश्यक');
  String get edit              => _t('Edit',            'संपादित करें',  'संपादित करा');
  String get materials         => _t('Materials',       'सामग्री',        'साहित्य');
  String get fixedRate         => _t('Fixed Rate',      'निश्चित दर',    'निश्चित दर');
  String get standardTaskWage  => _t('Standard cooperative task wage','मानक सहकारी कार्य वेतन','मानक सहकारी काम वेतन');
  String get urgent            => _t('Urgent',          'जरूरी',          'तातडीचे');

  // ─── Estimate Approval Screen ──────────────────────────────────────────────
  String get estimateApproval  => _t('Estimate Approval','अनुमान अनुमोदन','अंदाज मंजुरी');
  String get pendingDecision   => _t('Pending Decision','निर्णय लंबित',   'निर्णय प्रलंबित');
  String get pendingCustomerReview=> _t('Pending Customer Review','ग्राहक समीक्षा लंबित','ग्राहक समीक्षा प्रलंबित');
  String get waitingForApproval=> _t('Waiting for Customer Approval','ग्राहक अनुमोदन की प्रतीक्षा','ग्राहकाच्या मंजुरीची प्रतीक्षा');
  String get customerDecisionFlow=> _t('Customer Decision Flow','ग्राहक निर्णय प्रक्रिया','ग्राहक निर्णय प्रवाह');
  String get awaitingResponse  => _t('Awaiting response','प्रतिक्रिया की प्रतीक्षा','प्रतिसादाची प्रतीक्षा');
  String get ifApproved        => _t('If Approved',     'यदि स्वीकृत',   'मंजूर झाल्यास');
  String get request           => _t('Request',         'अनुरोध',         'विनंती');
  String get onWayStatus       => _t('On Way',          'रास्ते में',     'वाटेत');
  String get inspect           => _t('Inspect',         'निरीक्षण',       'तपासणी');
  String get work              => _t('Work',            'काम',            'काम');
  String get est               => _t('Est.',            'अनु.',           'अं.');

  // ─── Complete / Success Screen ─────────────────────────────────────────────
  String get jobComplete       => _t('Job Complete!',   'कार्य पूर्ण!',  'काम पूर्ण!');
  String get jobCompletedSuccessfully=> _t('Job Completed Successfully','काम सफलतापूर्वक पूर्ण हुआ','काम यशस्वीरित्या पूर्ण झाले');
  String get collectPayment    => _t('Collect Payment', 'भुगतान एकत्र करें','पेमेंट गोळा करा');
  String get paymentReceived   => _t('Payment Received','भुगतान प्राप्त हुआ','पेमेंट मिळाले');
  String get backToHome        => _t('Back to Home',    'होम पर वापस जाएं','होमवर परत जा');
  String get jobSummary        => _t('JOB SUMMARY',     'काम का सारांश', 'कामाचा सारांश');
  String get approvedServiceAmount=> _t('Approved Service Amount','स्वीकृत सेवा राशि','मंजूर सेवा रक्कम');
  String get yourEarnings      => _t('Your Earnings',   'आपकी कमाई',     'तुमची कमाई');
  String get labourEarnings    => _t('Labour Earnings', 'श्रम कमाई',     'मजुरी कमाई');
  String get materialAmount    => _t('Material Amount', 'सामग्री राशि',  'साहित्य रक्कम');
  String get reimbursement     => _t('Reimbursement',   'प्रतिपूर्ति',   'परतफेड');
  String get visitingCharge    => _t('Visiting Charge', 'भ्रमण शुल्क',   'भेट शुल्क');
  String get totalJobValue     => _t('Total Job Value', 'कुल काम मूल्य', 'एकूण काम मूल्य');
  String get customerPayment   => _t('Customer Payment','ग्राहक भुगतान', 'ग्राहक पेमेंट');
  String get processingPending => _t('Processing / Pending','प्रक्रिया / लंबित','प्रक्रिया / प्रलंबित');
  String get jobEvidence       => _t('Job Evidence',    'काम का प्रमाण', 'कामाचा पुरावा');
  String get before            => _t('Before',          'पहले',           'आधी');
  String get after             => _t('After',           'बाद',            'नंतर');
  String get submissionNote    => _t('Your completed job has been submitted. Customer confirmation and final payment will be handled through the Customer App.','आपका पूर्ण काम सबमिट हो गया है। ग्राहक पुष्टि और अंतिम भुगतान ग्राहक ऐप के माध्यम से होगा।','तुमचे पूर्ण केलेले काम सबमिट केले आहे.');
  String get guildRate         => _t('Guild Rate',      'संघ दर',         'संघ दर');

  // ─── Jobs Screen ───────────────────────────────────────────────────────────
  String get myJobs            => _t('My Jobs',         'मेरे काम',       'माझी कामे');
  String get upcoming          => _t('Upcoming',        'आगामी',          'आगामी');
  String get inProgress        => _t('In Progress',     'जारी',           'प्रगतीत');
  String get history           => _t('History',         'इतिहास',         'इतिहास');
  String get noJobsFound       => _t('No jobs found',   'कोई काम नहीं मिला','कोणतेही काम आढळले नाही');
  String get jobAccepted       => _t('Job Accepted',    'काम स्वीकार किया','काम स्वीकार केले');
  String get jobAcceptedMsg    => _t('Waiting for the customer to pay the visiting charges to confirm the booking.','बुकिंग की पुष्टि के लिए ग्राहक के भ्रमण शुल्क की प्रतीक्षा।','बुकिंगची पुष्टी करण्यासाठी ग्राहकाच्या भेट शुल्काची प्रतीक्षा.');
  String get sortByLatest      => _t('Sort by: Latest', 'क्रमबद्ध: नवीनतम','क्रमवारी: नवीनतम');
  String get sortByNearest     => _t('Sort by: Nearest first','क्रमबद्ध: निकटतम पहले','क्रमवारी: जवळचे प्रथम');
  String get jobRequests       => _t('Job Requests',    'काम के अनुरोध', 'काम विनंत्या');
  String get activeJobs        => _t('Active Jobs',     'सक्रिय काम',    'सक्रिय कामे');
  String get completedJobs     => _t('Completed Jobs',  'पूर्ण काम',     'पूर्ण कामे');
  String get flexible          => _t('Flexible',        'लचीला',          'लवचिक');

  // ─── Job Details Screen ────────────────────────────────────────────────────
  String get jobDetails        => _t('Job Details',     'काम का विवरण',  'कामाचे तपशील');
  String get jobCompleted      => _t('Job Completed',   'काम पूर्ण',     'काम पूर्ण');
  String get youHaveSuccessfully=> _t('You have successfully marked this job as completed.','आपने इस काम को सफलतापूर्वक पूर्ण चिह्नित किया।','तुम्ही हे काम यशस्वीरित्या पूर्ण म्हणून चिन्हांकित केले.');
  String get viewMap           => _t('View Map',        'नकाशा पहा',     'नकाशा पहा');
  String get jobSchedule       => _t('Job Schedule',    'काम का समय',    'कामाचे वेळापत्रक');
  String get startTime         => _t('Start Time',      'प्रारंभ समय',   'सुरुवात वेळ');
  String get endTime           => _t('End Time',        'समाप्ति समय',   'समाप्ती वेळ');
  String get estimatedDuration => _t('Estimated Duration','अनुमानित अवधि','अंदाजित कालावधी');
  String get customerNotes     => _t('Customer Notes',  'ग्राहक नोट्स', 'ग्राहक नोट्स');
  String get contactCustomer   => _t('Contact Customer','ग्राहक से संपर्क करें','ग्राहकाशी संपर्क करा');
  String get call              => _t('Call',            'कॉल',            'कॉल');
  String get needHelp          => _t('Need Help?',      'मदद चाहिए?',    'मदत हवी आहे?');
  String get contactCoordinator=> _t('Facing any issue? Contact your coordinator.','कोई समस्या? अपने समन्वयक से संपर्क करें।','काही समस्या? तुमच्या समन्वयकाशी संपर्क करा.');

  // ─── Earnings Screen ───────────────────────────────────────────────────────
  String get myEarnings        => _t('My Earnings',     'मेरी कमाई',     'माझी कमाई');
  String get thisMonth         => _t('This Month',      'इस महीने',      'या महिन्यात');
  String get thisWeek          => _t('This Week',       'इस हफ्ते',      'या आठवड्यात');
  String get today             => _t('Today',           'आज',             'आज');
  String get totalJobsCount    => _t('Total Jobs',      'कुल काम',        'एकूण कामे');
  String get avgPerJob         => _t('Avg. Per Job',    'प्रति काम औसत', 'कामाप्रति सरासरी');
  String get recentTransactions=> _t('Recent Transactions','हालिया लेनदेन','अलीकडील व्यवहार');
  String get withdraw          => _t('Withdraw',        'निकासी',         'काढा');
  String get withdrawEarnings  => _t('Withdraw Earnings','कमाई निकालें',  'कमाई काढा');
  String get pendingEarnings   => _t('Pending Earnings','लंबित कमाई',    'प्रलंबित कमाई');
  String get paid              => _t('Paid',            'भुगतान किया',    'भरले');
  String get pending           => _t('Pending',         'लंबित',          'प्रलंबित');
  String get bankTransfer      => _t('Bank Transfer',   'बैंक हस्तांतरण','बँक हस्तांतरण');

  // ─── Transaction Details ────────────────────────────────────────────────────
  String get transactionDetails=> _t('Transaction Details','लेनदेन विवरण','व्यवहार तपशील');

  String get serviceDetails    => _t('Service Details', 'सेवा विवरण',    'सेवा तपशील');
  String get earningsBreakdown => _t('Earnings Breakdown','कमाई विवरण',   'कमाई तपशील');
  String get visitingInspectionCharges=> _t('Visiting / Inspection Charges','भ्रमण / निरीक्षण शुल्क','भेट / तपासणी शुल्क');
  String get totalEarnings     => _t('Total Earnings',  'कुल कमाई',      'एकूण कमाई');
  String get paymentStatus     => _t('Payment Status',  'भुगतान स्थिति', 'पेमेंट स्थिती');
  String get note              => _t('Note',            'नोट',            'नोट');

  // ─── Emergency Request Screen ──────────────────────────────────────────────
  String get emergencyRequest  => _t('Emergency Request','आपातकालीन अनुरोध','आणीबाणी विनंती');
  String get urgentService     => _t('Urgent Service',  'जरूरी सेवा',    'तातडीची सेवा');
  String get acceptEmergency   => _t('Accept Emergency','आपातकाल स्वीकार करें','आणीबाणी स्वीकारा');

  // ─── Decline Request Screen ────────────────────────────────────────────────
  String get declineRequest    => _t('Decline Request', 'अनुरोध अस्वीकार करें','विनंती नाकारा');
  String get reasonForDecline  => _t('Reason for Declining','अस्वीकार का कारण','नकाराचे कारण');
  String get submitDecline     => _t('Submit & Decline','जमा करें और अस्वीकार करें','सबमिट करा आणि नाकारा');
  String get alreadyBooked     => _t('Already have a booking','पहले से बुकिंग है','आधीच बुकिंग आहे');
  String get notAvailableNow   => _t('Not available right now','अभी उपलब्ध नहीं हूं','आत्ता उपलब्ध नाही');
  String get tooFar            => _t('Location is too far','स्थान बहुत दूर है','स्थान खूप दूर आहे');
  String get services          => _t('Services',        'सेवाएं',         'सेवा');

  // ─── Reschedule Screen ─────────────────────────────────────────────────────
  String get rescheduleJob     => _t('Reschedule Job',  'काम का समय बदलें','कामाची वेळ बदला');
  String get proposedDateTime  => _t('Proposed Date & Time','प्रस्तावित तारीख और समय','प्रस्तावित तारीख आणि वेळ');
  String get reasonForReschedule=> _t('Reason for Rescheduling','समय बदलने का कारण','वेळ बदलण्याचे कारण');
  String get sendRescheduleRequest=> _t('Send Reschedule Request','समय परिवर्तन अनुरोध भेजें','वेळ बदल विनंती पाठवा');
  String get requestSentSuccess=> _t('Request Sent Successfully!','अनुरोध सफलतापूर्वक भेजा गया!','विनंती यशस्वीरित्या पाठवली!');
  String get rescheduleHint    => _t('E.g., I am currently occupied with another job...','उदा., मैं किसी अन्य काम में व्यस्त हूं...','उदा., मी दुसऱ्या कामात व्यस्त आहे...');

  // ─── Profile Screen ────────────────────────────────────────────────────────
  String get myProfile         => _t('My Profile',      'मेरी प्रोफ़ाइल','माझी प्रोफाइल');
  String get editProfile       => _t('Edit Profile',    'प्रोफ़ाइल संपादित करें','प्रोफाइल संपादित करा');
  String get documents         => _t('Documents',       'दस्तावेज़',      'कागदपत्रे');
  String get settings          => _t('Settings',        'सेटिंग',         'सेटिंग');
  String get language          => _t('Language',        'भाषा',           'भाषा');
  String get logout            => _t('Logout',          'लॉग आउट',        'लॉग आउट');
  String get rating            => _t('Rating',          'रेटिंग',         'रेटिंग');
  String get totalJobsDone     => _t('Jobs Done',       'काम पूर्ण',      'कामे पूर्ण');
  String get memberSince       => _t('Member Since',    'सदस्य कब से',   'सदस्य पासून');
  String get changeLanguage    => _t('Change Language', 'भाषा बदलें',    'भाषा बदला');
  String get cooperative       => _t('COOPERATIVE',     'सहकारी',         'सहकारी');
  String get workerSupport     => _t('WORKER SUPPORT',  'कर्मचारी सहायता','कामगार सहाय्य');
  String get appSettings       => _t('APP SETTINGS',    'ऐप सेटिंग',     'ॲप सेटिंग');
  String get servicesWorkerGuild=> _t('SERVICES WORKER GUILD','सेवा कर्मचारी संघ','सेवा कामगार संघ');
  String get membershipId      => _t('Membership ID',   'सदस्यता आईडी',  'सदस्यता आयडी');
  String get cooperativeSociety=> _t('Cooperative Society','सहकारी समिति','सहकारी संस्था');
  String get membership        => _t('Membership',      'सदस्यता',        'सदस्यता');
  String get mySociety         => _t('My Society',      'मेरी समिति',    'माझी संस्था');
  String get societyAnnouncements=> _t('Society Announcements','समिति घोषणाएं','संस्था घोषणा');
  String get welfareInsurance  => _t('Welfare & Insurance','कल्याण और बीमा','कल्याण आणि विमा');
  String get complaintsDisputes=> _t('Complaints & Disputes','शिकायतें और विवाद','तक्रारी आणि वाद');
  String get activeMemberStatus=> _t('Active',          'सक्रिय',         'सक्रिय');

  // ─── Welfare Screen ────────────────────────────────────────────────────────
  String get welfare           => _t('Welfare',         'कल्याण',         'कल्याण');
  String get availableSchemes  => _t('Available Schemes','उपलब्ध योजनाएं','उपलब्ध योजना');
  String get myApplications    => _t('My Applications', 'मेरे आवेदन',    'माझे अर्ज');
  String get applyNow          => _t('Apply Now',       'अभी आवेदन करें','आत्ता अर्ज करा');
  String get viewDetails       => _t('View Details',    'विवरण देखें',   'तपशील पहा');
  String get applicationStatus => _t('Application Status','आवेदन स्थिति', 'अर्जाची स्थिती');
  String get approved          => _t('Approved',        'स्वीकृत',        'मंजूर');
  String get rejected          => _t('Rejected',        'अस्वीकृत',       'नाकारले');
  String get myBenefits        => _t('My Benefits',     'मेरे लाभ',      'माझे फायदे');
  String get viewManageBenefits=> _t('View and manage your welfare benefits','अपने कल्याण लाभ देखें और प्रबंधित करें','तुमचे कल्याण फायदे पहा आणि व्यवस्थापित करा');
  String get availableBenefits => _t('Available Benefits','उपलब्ध लाभ',   'उपलब्ध फायदे');
  String get medicalCoverage   => _t('Medical coverage for you and your family','आपके और परिवार के लिए चिकित्सा कवरेज','तुमच्या आणि कुटुंबासाठी वैद्यकीय कव्हरेज');
  String get accidentInsurance => _t('Accident Insurance','दुर्घटना बीमा','अपघात विमा');
  String get accidentFinancialSupport=> _t('Financial support in case of accident','दुर्घटना में वित्तीय सहायता','अपघात झाल्यास आर्थिक सहाय्य');
  String get longTermSecurity  => _t('Long term financial security','दीर्घकालीन वित्तीय सुरक्षा','दीर्घकालीन आर्थिक सुरक्षा');
  String get educationSupport  => _t('Education Support','शिक्षा सहायता', 'शिक्षण सहाय्य');
  String get welfareSchemes    => _t('Welfare Schemes', 'कल्याण योजनाएं','कल्याण योजना');
  String get schemesDescription=> _t('Government & cooperative welfare schemes for registered workers','पंजीकृत कर्मचारियों के लिए सरकारी और सहकारी कल्याण योजनाएं','नोंदणीकृत कामगारांसाठी सरकारी आणि सहकारी कल्याण योजना');
  String get pensionSchemeName => _t('Pradhan Mantri Shram Yogi Maan-dhan Yojana','प्रधानमंत्री श्रम योगी मानधन योजना','प्रधानमंत्री श्रम योगी मानधन योजना');
  String get pensionSchemeDesc => _t('Pension scheme for unorganized workers','असंगठित कर्मचारियों के लिए पेंशन योजना','असंघटित कामगारांसाठी पेन्शन योजना');
  String get ayushmanName      => _t('Ayushman Bharat Health Scheme','आयुष्मान भारत स्वास्थ्य योजना','आयुष्मान भारत आरोग्य योजना');
  String get skillSchemeName   => _t('Skill Development Scheme','कौशल विकास योजना','कौशल्य विकास योजना');
  String get skillSchemeDesc   => _t('Free training & certification','निःशुल्क प्रशिक्षण और प्रमाणीकरण','मोफत प्रशिक्षण आणि प्रमाणपत्र');
  String get housingSchemeName => _t('Housing Scheme',  'आवास योजना',    'गृहनिर्माण योजना');
  String get housingSchemeDesc => _t('Affordable housing for workers','कर्मचारियों के लिए किफायती आवास','कामगारांसाठी परवडणारे घर');
  String get trackApplications => _t('Track your welfare scheme applications','अपनी कल्याण योजना आवेदनों को ट्रैक करें','तुमच्या कल्याण योजना अर्जांचा मागोवा ठेवा');
  String get underReview       => _t('Under Review',    'समीक्षाधीन',    'समीक्षाधीन');

  // ─── Welfare Scheme Details Screen ─────────────────────────────────────────
  String get schemeDetails     => _t('Scheme Details',  'योजना विवरण',   'योजना तपशील');
  String get overview          => _t('Overview',        'अवलोकन',        'आढावा');
  String get applicationRequestSent=> _t('Application Request Sent','आवेदन अनुरोध भेजा गया','अर्ज विनंती पाठवली');
  String get applicationSentMsg=> _t('Your request has been forwarded to the cooperative office.','आपका अनुरोध सहकारी कार्यालय को भेज दिया गया है।','तुमची विनंती सहकारी कार्यालयाला पाठवली आहे.');
  String get gotIt             => _t('Got it',          'समझ गया',       'समजले');
  String get coverage          => _t('Coverage',        'कवरेज',          'कव्हरेज');
  String get family            => _t('Family',          'परिवार',         'कुटुंब');
  String get hospitals         => _t('Hospitals',       'अस्पताल',        'रुग्णालये');

  // ─── Welfare Profile Screen ─────────────────────────────────────────────────
  String get yourRegisteredDetails=> _t('Your registered details','आपकी पंजीकृत जानकारी','तुमची नोंदणीकृत माहिती');
  String get memberId          => _t('Member ID',       'सदस्य आईडी',    'सदस्य आयडी');
  String get registrationDate  => _t('Registration Date','पंजीकरण तिथि',  'नोंदणी तारीख');
  String get contactNumber     => _t('Contact Number',  'संपर्क नंबर',   'संपर्क क्रमांक');
  String get welfareQuery      => _t('For any welfare related queries, contact your cooperative office.','किसी भी कल्याण संबंधी प्रश्न के लिए, सहकारी कार्यालय से संपर्क करें।','कोणत्याही कल्याण संबंधित प्रश्नांसाठी, सहकारी कार्यालयाशी संपर्क करा.');
  String get callSupport       => _t('Call Support',    'सहायता को कॉल करें','सहाय्यकाला कॉल करा');

  // ─── SOS Screen ────────────────────────────────────────────────────────────
  String get workerSafety      => _t('Worker Safety & SOS','कर्मचारी सुरक्षा और SOS','कामगार सुरक्षा आणि SOS');
  String get tapInEmergency    => _t('TAP IN CASE OF EMERGENCY','आपातकाल में टैप करें','आणीबाणीत टॅप करा');
  String get sosAlertSent      => _t('EMERGENCY ALERT ACTIVATED!','आपातकालीन अलर्ट सक्रिय!','आणीबाणी सूचना सक्रिय!');
  String get quickEmergencyContacts=> _t('Quick Emergency Contacts','त्वरित आपातकालीन संपर्क','त्वरित आणीबाणी संपर्क');

  // ─── Status Labels (backend mapping) ──────────────────────────────────────
  String get statusPending     => _t('Pending',         'लंबित',          'प्रलंबित');
  String get statusAccepted    => _t('Accepted',        'स्वीकृत',        'स्वीकारले');
  String get statusOnRoute     => _t('On Route',        'रास्ते में',     'वाटेत');
  String get statusInProgress  => _t('In Progress',     'जारी',           'प्रगतीत');
  String get statusCompleted   => _t('Completed',       'पूर्ण',          'पूर्ण');
  String get statusCancelled   => _t('Cancelled',       'रद्द',           'रद्द केले');
  String get statusAssigned    => _t('Assigned',        'सौंपा गया',     'नियुक्त');

  // ─── Service Types ─────────────────────────────────────────────────────────
  String get servicePlumber    => _t('Plumber',         'प्लंबर',         'प्लंबर');
  String get serviceElectrician=> _t('Electrician',     'इलेक्ट्रीशियन', 'इलेक्ट्रीशियन');
  String get serviceCarpenter  => _t('Carpenter',       'बढ़ई',           'सुतार');
  String get servicePainter    => _t('Painter',         'रंगकर्मी',      'रंगारी');
  String get serviceCleaner    => _t('Cleaner',         'सफाई कर्मचारी', 'सफाई कामगार');

  // ─── Common Shared ─────────────────────────────────────────────────────────
  String get cancel            => _t('Cancel',          'रद्द करें',     'रद्द करा');
  String get confirm           => _t('Confirm',         'पुष्टि करें',   'पुष्टी करा');
  String get submit            => _t('Submit',          'जमा करें',      'सबमिट करा');
  String get back              => _t('Back',            'वापस',           'मागे');
  String get next              => _t('Next',            'अगला',           'पुढे');
  String get save              => _t('Save',            'सहेजें',         'जतन करा');
  String get saveChanges       => _t('Save Changes',    'बदलाव सहेजें',  'बदल जतन करा');
  String get close             => _t('Close',           'बंद करें',      'बंद करा');
  String get loading           => _t('Loading...',      'लोड हो रहा है...','लोड होत आहे...');
  String get noData            => _t('No data available','कोई डेटा उपलब्ध नहीं','डेटा उपलब्ध नाही');
  String get address           => _t('Address',         'पता',            'पत्ता');
  String get amount            => _t('Amount',          'राशि',           'रक्कम');
  String get status            => _t('Status',          'स्थिति',        'स्थिती');
  String get ok                => _t('OK',              'ठीक है',         'ठीक आहे');
  String get yes               => _t('Yes',             'हाँ',            'हो');
  String get no                => _t('No',              'नहीं',           'नाही');
  String get somethingWentWrong=> _t('Something went wrong','कुछ गलत हुआ','काहीतरी चुकले');
  String get tryAgain          => _t('Try Again',       'दोबारा कोशिश करें','पुन्हा प्रयत्न करा');
  String get noUpcomingJobs    => _t('No upcoming jobs','कोई आगामी काम नहीं','कोणतेही आगामी काम नाही');
  String get noActiveJobs      => _t('No active jobs',  'कोई सक्रिय काम नहीं','कोणतेही सक्रिय काम नाही');
  String get noCompletedJobs   => _t('No completed jobs','कोई पूर्ण काम नहीं','कोणतेही पूर्ण काम नाही');
  String get verifiedMember    => _t('Verified Member', 'सत्यापित सदस्य','सत्यापित सदस्य');
  String get done2             => _t('Done',            'पूर्ण',          'पूर्ण');


  // ─── Additional Missing Getters ───────────────────────────────────────────
  String get overlap           => _t('Overlap',         'ओवरलैप',        'आच्छादन');
  String get standardDispatch  => _t('STANDARD CO-OP DISPATCH','मानक सहकारी प्रेषण','मानक सहकारी प्रेषण');
  String get declineEmergency  => _t('Decline',         'अस्वीकार करें', 'नकार द्या');
  String get pro               => _t('PRO',             'प्रो',           'प्रो');
  String get healthInsurance   => _t('Health Insurance','स्वास्थ्य बीमा', 'आरोग्य विमा');
  String get pension           => _t('Pension',         'पेंशन',          'पेन्शन');
  String get timeElapsed       => _t('Time Elapsed',    'बीता हुआ समय',  'वेळ निघाला');
  String get workDetails       => _t('Work Details',    'काम का विवरण',  'कामाचे तपशील');
  String get name              => _t('Name',            'नाम',            'नाव');
  String get cooperative2      => _t('Cooperative',     'सहकारी',         'सहकारी');
  String get acRepair          => _t('AC Repair & Servicing','AC मरम्मत और सर्विसिंग','AC दुरुस्ती आणि सर्विसिंग');
  String get verifiedWorkerMember => _t('Verified Worker Member', 'सत्यापित कर्मचारी सदस्य', 'सत्यापित कामगार सदस्य');
  String get police            => _t('Police',          'पुलिस',          'पोलिस');
  String get communityAlert    => _t('Community Alert', 'सामुदायिक अलर्ट', 'सामुदायिक इशारा');
  String get ambulance         => _t('Ambulance',       'एम्बुलेंस',      'रुग्णवाहिका');
  String get inMins            => _t('mins',            'मिनट',           'मिनिटे');

  // --- Active Service Screen ---
  String get dispatch8492      => _t('DISPATCH #8492', 'प्रेषण #8492', 'डिस्पॅच #8492');
  String get liveStatus        => _t('LIVE', 'लाइव', 'थेट');
  String get stage8Of11        => _t('Stage 8 of 11', 'चरण 8/11', 'टप्पा 8/11');
  String get activeExecution   => _t('Active Execution', 'सक्रिय निष्पादन', 'सक्रिय अंमलबजावणी');
  String get serviceStartedMsg => _t('Service Started', 'सेवा शुरू', 'सेवा सुरू');
  String get serviceStartedDesc=> _t('Customer-approved work is now in progress under Cooperative Guild warranty protection.', 'ग्राहक द्वारा स्वीकृत काम अब सहकारी गिल्ड वारंटी सुरक्षा के तहत प्रगति पर है।', 'ग्राहकांनी मंजूर केलेले काम आता सहकारी गिल्ड वॉरंटी संरक्षणांतर्गत प्रगतीपथावर आहे.');
  String get startedAtTime     => _t('Started at 10:45 AM', 'सुबह 10:45 बजे शुरू हुआ', 'सकाळी 10:45 वाजता सुरू झाले');
  String get minsElapsed18     => _t('18 mins elapsed', '18 मिनट बीत गए', '18 मिनिटे उलटून गेली');
  String get plumbingServiceCap=> _t('PLUMBING SERVICE', 'प्लंबिंग सेवा', 'प्लंबिंग सेवा');
  String get amitSharma        => _t('Amit Sharma', 'अमित शर्मा', 'अमित शर्मा');
  String get addressGreenwood  => _t('Flat 402, Greenwood Heights, Sector 14', 'फ्लैट 402, ग्रीनवुड हाइट्स, सेक्टर 14', 'फ्लॅट 402, ग्रीनवुड हाइट्स, सेक्टर 14');
  String get authorizedTask    => _t('Authorized Task', 'अधिकृत कार्य', 'अधिकृत कार्य');
  String get taskMixerTapRepair=> _t('Kitchen Mixer Tap Repair & Seal Replacement', 'किचन मिक्सर टैप मरम्मत और सील बदलना', 'किचन मिक्सर टॅप दुरुस्ती आणि सील बदलणे');
  String get approvedTotalTitle=> _t('Approved Total', 'स्वीकृत कुल', 'एकूण मंजूर');
  String get lockedTariffCoopVerified => _t('Locked Tariff • Co-op Verified', 'लॉक किया गया टैरिफ • को-ऑप सत्यापित', 'लॉक केलेले दर • को-ऑप सत्यापित');
  String get escrowSecured     => _t('Escrow secured', 'एस्क्रो सुरक्षित', 'एस्क्रो सुरक्षित');
  String get visitingChargeEscrowNote => _t('Visiting / Diagnostic Charge ₹100 was already paid & settled in escrow (not added again).', 'विजिटिंग / डायग्नोस्टिक शुल्क ₹100 का भुगतान पहले ही हो चुका है और एस्क्रो में निपटारा हो चुका है (फिर से नहीं जोड़ा गया)।', 'विजिटिंग / डायग्नोस्टिक फी ₹100 आधीच भरली गेली आहे आणि एस्क्रोमध्ये निकाली काढली आहे (पुन्हा जोडलेली नाही).');
  String get workProgressTitle => _t('Work Progress', 'कार्य की प्रगति', 'कामाची प्रगती');
  String get followGuildStandard => _t('Follow guild standard repair & safety procedure', 'गिल्ड मानक मरम्मत और सुरक्षा प्रक्रिया का पालन करें', 'गिल्ड मानक दुरुस्ती आणि सुरक्षा प्रक्रियेचे अनुसरण करा');
  String get completed1Of4     => _t('1 of 4 completed', '4 में से 1 पूरा हुआ', '4 पैकी 1 पूर्ण');
  String get inspectProblemValve => _t('Inspect existing problem & isolate main water valve', 'मौजूदा समस्या का निरीक्षण करें और मुख्य जल वाल्व को अलग करें', 'विद्यमान समस्येची तपासणी करा आणि मुख्य पाणी वाल्व वेगळा करा');
  String get completedAtTime   => _t('Completed at 10:46 AM', 'सुबह 10:46 बजे पूरा हुआ', 'सकाळी 10:46 वाजता पूर्ण झाले');
  String get completeApprovedRepair => _t('Complete approved repair (Cartridge overhaul & Teflon sealing)', 'स्वीकृत मरम्मत पूरी करें (कार्ट्रिज ओवरहाल और टेफ्लॉन सीलिंग)', 'मंजूर दुरुस्ती पूर्ण करा (कार्ट्रिज ओव्हरहॉल आणि टेफ्लॉन सीलिंग)');
  String get guildSpecTorque   => _t('Guild spec torque: Hand-tighten + quarter turn', 'गिल्ड स्पेक टॉर्क: हाथ से कसें + चौथाई घुमाएँ', 'गिल्ड स्पेक टॉर्क: हाताने घट्ट करा + पाव वळण');
  String get testCompletedWork => _t('Test completed work (Turn on valve & inspect leak integrity)', 'पूरे किए गए काम का परीक्षण करें (वाल्व चालू करें और रिसाव की जांच करें)', 'पूर्ण झालेल्या कामाची चाचणी करा (वाल्व्ह चालू करा आणि गळतीची तपासणी करा)');
  String get mandatoryPressureCheck => _t('Mandatory 3-minute sustained pressure check', 'अनिवार्य 3-मिनट निरंतर दबाव जांच', 'अनिवार्य 3-मिनिटांची सतत दबाव तपासणी');
  String get confirmCustomerSatisfaction => _t('Confirm customer satisfaction & clean workspace', 'ग्राहक संतुष्टि की पुष्टि करें और कार्यक्षेत्र साफ़ करें', 'ग्राहकांचे समाधान निश्चित करा आणि कामाची जागा स्वच्छ करा');
  String get wipeSinkBay       => _t('Wipe down sink bay & test smooth lever motion', 'सिंक बे को पोंछें और चिकनी लीवर गति का परीक्षण करें', 'सिंक बे पुसून टाका आणि गुळगुळीत लीव्हर गती तपासा');
  String get serviceEvidenceTitle => _t('Service Evidence', 'सेवा साक्ष्य', 'सेवा पुरावा');
  String get tamperproofPhotosFor90day => _t('Tamper-proof photos for 90-day cooperative warranty', '90-दिन की सहकारी वारंटी के लिए छेड़छाड़-रोधी तस्वीरें', '90-दिवसांच्या सहकारी वॉरंटीसाठी छेडछाड-पुरावा फोटो');
  String get recordedTime1028  => _t('Recorded (10:28 AM)', 'दर्ज किया गया (सुबह 10:28 बजे)', 'नोंदवले (सकाळी 10:28 वाजता)');
  String get baseSealSeepage   => _t('Base seal seepage', 'बेस सील रिसाव', 'बेस सील गळती');
  String get afterPhotoTitle   => _t('After Photo', 'बाद का फोटो', 'नंतरचा फोटो');
  String get recordCompletedWorkPhoto => _t('Record completed work with an after-service photo', 'सेवा के बाद के फोटो के साथ पूरा काम दर्ज करें', 'सेवेनंतरच्या फोटोसह पूर्ण झालेले काम रेकॉर्ड करा');
  String get addPhotoTitle     => _t('Add Photo', 'फोटो जोड़ें', 'फोटो जोडा');
  String get smartWorkerAssistanceTitle => _t('Smart Worker Assistance', 'स्मार्ट वर्कर सहायता', 'स्मार्ट वर्कर मदत');
  String get getContextualHelpText => _t('Get contextual help with plumbing torque specs, materials, or troubleshooting.', 'प्लंबिंग टॉर्क स्पेक्स, सामग्री, या समस्या निवारण के साथ प्रासंगिक सहायता प्राप्त करें।', 'प्लंबिंग टॉर्क स्पेक्स, साहित्य किंवा समस्यानिवारण यासह संदर्भित मदत मिळवा.');
  String get assistButton      => _t('Assist', 'सहायता', 'मदत');
  String get customerContactTitle => _t('Customer Contact', 'ग्राहक संपर्क', 'ग्राहक संपर्क');
  String get privateMaskedTitle=> _t('Private & Masked', 'निजी और छिपा हुआ', 'खाजगी आणि लपवलेले');
  String get messageTitle      => _t('Message', 'संदेश', 'संदेश');
  String get callVoipTitle     => _t('Call (VoIP)', 'कॉल (VoIP)', 'कॉल (VoIP)');
  String get privatePhoneProtectedInfo => _t('Amit\'s private phone number is strictly protected by Co-op secure tele-proxy.', 'अमित का निजी फोन नंबर को-ऑप सुरक्षित टेली-प्रॉक्सी द्वारा सख्ती से सुरक्षित है।', 'अमितचा खाजगी फोन नंबर को-ऑप सुरक्षित टेली-प्रॉक्सीद्वारे काटेकोरपणे संरक्षित आहे.');
  String get completeServiceBtn=> _t('Complete Service', 'सेवा पूर्ण करें', 'सेवा पूर्ण करा');
  String get finishOnlyAfterApproved => _t('Finish only after approved work is completed, leak tested, and verified with an after photo.', 'स्वीकृत कार्य पूरा होने, रिसाव का परीक्षण होने और बाद के फोटो के साथ सत्यापित होने के बाद ही समाप्त करें।', 'मंजूर काम पूर्ण झाल्यानंतरच, गळतीची चाचणी केल्यानंतर आणि नंतरच्या फोटोसह सत्यापित केल्यानंतरच पूर्ण करा.');

  // --- In Progress Screen ---
  String get dispatch8492Greenwood => _t('Dispatch #8492 - Greenwood Heights', 'प्रेषण #8492 - ग्रीनवुड हाइट्स', 'डिस्पॅच #8492 - ग्रीनवुड हाइट्स');
  String get step1Title        => _t('STEP 1', 'चरण 1', 'पायरी 1');
  String get of2Title          => _t('OF 2', 'में से 2', 'पैकी 2');
  String get stage5Of9Active   => _t('Stage 5 of 9 Active', 'चरण 5/9 सक्रिय', 'टप्पा 5/9 सक्रिय');
  String get inspectionCompleteTitle => _t('Inspection Complete: ', 'निरीक्षण पूर्ण: ', 'तपासणी पूर्ण: ');
  String get reviewFindingsEstimate => _t('Review findings below to prepare rate-card estimate.', 'रेट-कार्ड अनुमान तैयार करने के लिए नीचे दिए गए निष्कर्षों की समीक्षा करें।', 'दर-कार्ड अंदाज तयार करण्यासाठी खालील निष्कर्षांचे पुनरावलोकन करा.');
  String get emergencyLeakTag  => _t('Emergency Leak', 'आपातकालीन रिसाव', 'आणीबाणी गळती');
  String get amitSharma2       => _t('Amit Sharma', 'अमित शर्मा', 'अमित शर्मा');
  String get addressGreenwoodSatara => _t('Flat 402, Greenwood Heights, Satara Central', 'फ्लैट 402, ग्रीनवुड हाइट्स, सतारा सेंट्रल', 'फ्लॅट 402, ग्रीनवुड हाइट्स, सातारा सेंट्रल');
  String get feePaidVerified   => _t('₹100 Visiting Fee Paid & Verified', '₹100 विजिटिंग शुल्क का भुगतान और सत्यापन किया गया', '₹100 भेट फी भरली आणि पडताळली');
  String get coopEscrowed      => _t('Co-op Escrowed', 'को-ऑप एस्क्रो', 'को-ऑप एस्क्रो');
  String get documentIssuesDesc=> _t('Document issues / faults observed during diagnostic check before taking action', 'कार्रवाई करने से पहले डायग्नोस्टिक चेक के दौरान देखे गए मुद्दों / दोषों का दस्तावेजीकरण करें', 'कारवाई करण्यापूर्वी डायग्नोस्टिक तपासणीदरम्यान पाहिलेल्या समस्यांचे / दोषांचे दस्तऐवजीकरण करा');
  String get disassembledMixerText => _t('Disassembled mixer spindle and ceramic disc cartridge. The internal rubber washer is completely degraded and ceramic disc has micro-fractures causing continuous high-pressure drip. Pipe joint seals also require...', 'मिक्सर स्पिंडल और सिरेमिक डिस्क कार्ट्रिज को अलग किया गया। आंतरिक रबर वाशर पूरी तरह से खराब हो गया है और सिरेमिक डिस्क में माइक्रो-फ्रैक्चर हैं जिससे लगातार उच्च दबाव रिसाव हो रहा है। पाइप जॉइंट सील की भी आवश्यकता है...', 'मिक्सर स्पिंडल आणि सिरॅमिक डिस्क कार्ट्रिज वेगळे केले. अंतर्गत रबर वॉशर पूर्णपणे खराब झाले आहे आणि सिरॅमिक डिस्कमध्ये सूक्ष्म-फ्रॅक्चर आहेत ज्यामुळे सतत उच्च दाबाने गळती होत आहे. पाईप जॉइंट सीलची देखील आवश्यकता आहे...');
  String get voiceNoteLanguages=> _t('Voice Note (Hindi / Marathi / English)', 'वॉयस नोट (हिंदी / मराठी / अंग्रेजी)', 'व्हॉइस नोट (हिंदी / मराठी / इंग्रजी)');
  String get secs21            => _t('21.2', '21.2', '21.2');
  String get secsLabel         => _t('secs', 'सेकंड', 'सेकंद');
  String get diagnosticNotesDesc => _t('Diagnostic notes for labor & parts breakdown for final estimate bill', 'अंतिम अनुमान बिल के लिए श्रम और भागों के टूटने के लिए नैदानिक नोट', 'अंतिम अंदाज बिलासाठी कामगार आणि भागांच्या ब्रेकडाउनसाठी डायग्नोस्टिक नोट्स');
  String get addMaterialHint   => _t('Add material or tool (e.g. 1/2 inch...', 'सामग्री या उपकरण जोड़ें (उदा. 1/2 इंच...', 'साहित्य किंवा साधन जोडा (उदा. 1/2 इंच...');
  String get addLabel          => _t('Add', 'जोड़ें', 'जोडा');
  String get tapWasherTag      => _t('Tap Washer (Heavy Duty)', 'टैप वाशर (हैवी ड्यूटी)', 'टॅप वॉशर (हेवी ड्युटी)');
  String get ceramicDiscTag    => _t('Ceramic Disc Cartridge 25mm', 'सिरेमिक डिस्क कार्ट्रिज 25mm', 'सिरॅमिक डिस्क कार्ट्रिज 25mm');
  String get pipeWrenchTag     => _t('Adjustable Pipe Wrench', 'एडजस्टेबल पाइप रिंच', 'अॅडजस्टेबल पाईप रेंच');
  String get teflonTapeTag     => _t('Teflon Thread Seal Tape', 'टेफ्लॉन थ्रेड सील टेप', 'टेफ्लॉन थ्रेड सील टेप');
  String get autoSuggestNote   => _t('These inspection items will auto-suggest cooperative standard rate-card codes on the next page.', 'ये निरीक्षण आइटम अगले पृष्ठ पर सहकारी मानक रेट-कार्ड कोड का स्वतः सुझाव देंगे।', 'हे तपासणी आयटम पुढील पृष्ठावर सहकारी मानक दर-कार्ड कोड स्वयं-सुचवतील.');
  String get beforeEvidenceTitle => _t('Before-Service\nEvidence', 'सेवा से पूर्व\nसाक्ष्य', 'सेवेपूर्वी\nपुरावा');
  String get mandatoryTag      => _t('Mandatory', 'अनिवार्य', 'अनिवार्य');
  String get photos1Of2        => _t('1 of 2\nPhotos', '2 में से 1\nतस्वीरें', '2 पैकी 1\nफोटो');
  String get beforePhotoDesc   => _t('This photo documents fault conditions before repair for standard warranty and cooperative dispute protection.', 'यह तस्वीर मानक वारंटी और सहकारी विवाद संरक्षण के लिए मरम्मत से पहले की गलती की स्थिति का दस्तावेजीकरण करती है।', 'हा फोटो मानक वॉरंटी आणि सहकारी वाद संरक्षणासाठी दुरुस्तीपूर्वीच्या दोषाच्या स्थितीचे दस्तऐवजीकरण करतो.');
  String get capturedTag       => _t('CAPTURED', 'कैप्चर किया गया', 'कॅप्चर केले');
  String get faucetLeakImg     => _t('Faucet_Leak_Spindle.jpg', 'Faucet_Leak_Spindle.jpg', 'Faucet_Leak_Spindle.jpg');
  String get capturedTime1028  => _t('Captured 10:28 AM', 'सुबह 10:28 बजे कैप्चर किया गया', 'सकाळी 10:28 वाजता कॅप्चर केले');
  String get takeAddPhoto      => _t('Take / Add Photo', 'फोटो लें / जोड़ें', 'फोटो घ्या / जोडा');
  String get imgSizeLimit      => _t('JPG/PNG up to 10MB', 'JPG/PNG 10MB तक', 'JPG/PNG 10MB पर्यंत');
  String get smartWorkerAssist => _t('Smart Worker\nAssistance', 'स्मार्ट वर्कर\nसहायता', 'स्मार्ट वर्कर\nमदत');
  String get coopRateAnalyzer  => _t('Co-op Rate\nAnalyzer', 'को-ऑप दर\nविश्लेषक', 'को-ऑप दर\nविश्लेषक');
  String get needHelpEstimate  => _t('Need help preparing the estimate? The assistant can look up standard cooperative rates for tap cartridge replacement and estimated labor hours.', 'अनुमान तैयार करने में मदद चाहिए? सहायक टैप कार्ट्रिज बदलने और अनुमानित श्रम घंटों के लिए मानक सहकारी दरों को देख सकता है।', 'अंदाज तयार करण्यासाठी मदत हवी आहे? सहाय्यक टॅप कार्ट्रिज बदलण्यासाठी आणि अंदाजे कामगार तासांसाठी मानक सहकारी दर शोधू शकतो.');
  String get getEstimateHelp   => _t('Get Estimate Help', 'अनुमान सहायता प्राप्त करें', 'अंदाज मदत मिळवा');
  String get continueToEstimate=> _t('Continue to Estimate', 'अनुमान पर जारी रखें', 'अंदाजावर सुरू ठेवा');
  String get noCustomerChargesMsg => _t('No customer charges are finalized here. In the next screen, you will review labor & parts pricing based on cooperative rate cards before submitting for Amit Sharma\'s approval.', 'यहां कोई ग्राहक शुल्क अंतिम रूप नहीं दिया गया है। अगली स्क्रीन में, अमित शर्मा की मंजूरी के लिए जमा करने से पहले आप सहकारी रेट कार्ड के आधार पर श्रम और भागों के मूल्य निर्धारण की समीक्षा करेंगे।', 'येथे कोणतेही ग्राहक शुल्क अंतिम केले जात नाही. पुढील स्क्रीनमध्ये, अमित शर्मा यांच्या मंजुरीसाठी सबमिट करण्यापूर्वी तुम्ही सहकारी दर कार्डवर आधारित कामगार आणि भागांच्या किंमतींचे पुनरावलोकन कराल.');

  // --- Estimate Screen ---
  String get dispatchStep2Of2 => _t('Dispatch #8492 • Step 2 of 2', 'प्रेषण #8492 • चरण 2/2', 'डिस्पॅच #8492 • पायरी 2/2');
  String get stage6Of9 => _t('Stage 6 of 9 • ', 'चरण 6/9 • ', 'टप्पा 6/9 • ');
  String get stage1To5Done => _t('Stage 1-5 Done', 'चरण 1-5 पूर्ण', 'टप्पा 1-5 पूर्ण');
  String get nowEstimateReady => _t('Now: Estimate Ready', 'अभी: अनुमान तैयार', 'आता: अंदाज तयार');
  String get nextApproval => _t('Next: Approval', 'अगला: अनुमोदन', 'पुढील: मंजुरी');
  String get inspectionCompleteReview => _t('Inspection complete. Review transparent rate card estimate before sending to ', 'निरीक्षण पूर्ण। को भेजने से पहले पारदर्शी रेट कार्ड अनुमान की समीक्षा करें', 'तपासणी पूर्ण. ला पाठवण्यापूर्वी पारदर्शक दर कार्ड अंदाजाचे पुनरावलोकन करा');
  String get forDigitalSignoff => _t(' for digital sign-off.', ' डिजिटल साइन-ऑफ़ के लिए।', ' डिजिटल साइन-ऑफसाठी.');
  String get kitchenMixerRepair => _t('Kitchen Mixer Tap Repair', 'रसोई मिक्सर नल मरम्मत', 'किचन मिक्सर टॅप दुरुस्ती');
  String get inspectionRecordLocked => _t('Inspection Record Locked', 'निरीक्षण रिकॉर्ड लॉक किया गया', 'तपासणी रेकॉर्ड लॉक केले');
  String get twoPhotosAttached => _t('2 Photos Attached', '2 तस्वीरें संलग्न', '2 फोटो जोडले');
  String get standardOverhaul => _t('Standard Overhaul', 'मानक ओवरहाल', 'मानक ओव्हरहॉल');
  String get kitchenMixerRepairSpindle => _t('Kitchen Mixer Tap Repair & Spindle Replacement', 'किचन मिक्सर टैप रिपेयर और स्पिंडल रिप्लेसमेंट', 'किचन मिक्सर टॅप रिपेअर आणि स्पिंडल रिप्लेसमेंट');
  String get rs250 => _t('₹250', '₹250', '₹250');
  String get disassemblyDesc => _t('Disassembly, cartridge seating, valve re-alignment', 'डिसएस्पेंबली, कार्ट्रिज सीटिंग, वाल्व री-अलाइनमेंट', 'डिसअसेम्बली, कार्ट्रिज सीटिंग, वाल्व्ह री-अलाइनमेंट');
  String get threeItemsAdded => _t('3 items added', '3 आइटम जोड़े गए', '3 आयटम जोडले');
  String get tapWasher12inch => _t('Tap Washer (Heavy Duty - 1/2 inch)', 'टैप वाशर (हैवी ड्यूटी - 1/2 इंच)', 'टॅप वॉशर (हेवी ड्युटी - 1/2 इंच)');
  String get onePc => _t('1 pc', '1 पीस', '1 पीस');
  String get wsh12 => _t('#WSH-12', '#WSH-12', '#WSH-12');
  String get rs35 => _t('₹35', '₹35', '₹35');
  String get ceramicDisc35mm => _t('Ceramic Disc Cartridge (35mm)', 'सिरेमिक डिस्क कार्ट्रिज (35mm)', 'सिरॅमिक डिस्क कार्ट्रिज (35mm)');
  String get crt35 => _t('#CRT-35', '#CRT-35', '#CRT-35');
  String get rs180 => _t('₹180', '₹180', '₹180');
  String get oneRoll => _t('1 roll', '1 रोल', '1 रोल');
  String get tfl01 => _t('#TFL-01', '#TFL-01', '#TFL-01');
  String get rs25 => _t('₹25', '₹25', '₹25');
  String get addFederationPart => _t('Add Federation Verified Part', 'फेडरेशन सत्यापित भाग जोड़ें', 'फेडरेशन सत्यापित भाग जोडा');
  String get qtyLabel => _t('Qty: ', 'मात्रा: ', 'प्रमाण: ');
  String get dotSeparator => _t(' • ', ' • ', ' • ');
  String get coopStockCode => _t('Co-op Stock Code ', 'को-ऑप स्टॉक कोड ', 'को-ऑप स्टॉक कोड ');
  String get visitingCharge100 => _t('Visiting Charge — ₹100', 'विजिटिंग चार्ज — ₹100', 'भेट देण्याचे शुल्क — ₹100');
  String get securedTag => _t('Secured', 'सुरक्षित', 'सुरक्षित');
  String get alreadySettledEscrow => _t('Already settled by customer into Co-op Escrow', 'ग्राहक द्वारा पहले ही को-ऑप एस्क्रो में जमा कर दिया गया है', 'ग्राहकाने आधीच को-ऑप एस्क्रोमध्ये जमा केले आहे');
  String get this100Covered => _t('This ₹100 covered travel and diagnostic time, it is ', 'इस ₹100 में यात्रा और नैदानिक समय शामिल है, इसे ', 'या ₹100 मध्ये प्रवास आणि डायग्नोस्टिक वेळ समाविष्ट आहे, तो ');
  String get notAddedAgain => _t('not added again', 'फिर से नहीं जोड़ा गया', 'पुन्हा जोडला गेला नाही');
  String get toServiceBill => _t(' to this service bill. Disbursed according to union dispatch rules.', ' इस सेवा बिल में। संघ प्रेषण नियमों के अनुसार वितरित।', ' या सेवा बिलात. युनियन डिस्पॅच नियमांनुसार वितरित.');
  String get costSummaryTitle => _t('Cost Summary', 'लागत सारांश', 'खर्च सारांश');
  String get rateIdSat => _t('Rate ID: #RT-SAT-2024', 'दर आईडी: #RT-SAT-2024', 'दर आयडी: #RT-SAT-2024');
  String get labourWage1Task => _t('Labour Wage (1 task)', 'श्रम वेतन (1 कार्य)', 'कामगार वेतन (1 कार्य)');
  String get rs250_00 => _t('₹250.00', '₹250.00', '₹250.00');
  String get materialsSubtotal3Items => _t('Materials Subtotal (3 items)', 'सामग्री उप-योग (3 आइटम)', 'साहित्य उप-एकूण (3 आयटम)');
  String get rs240_00 => _t('₹240.00', '₹240.00', '₹240.00');
  String get coopGuaranteeFee => _t('Cooperative Guarantee Fee', 'सहकारी गारंटी शुल्क', 'सहकारी हमी शुल्क');
  String get rs0Included => _t('₹0.00 (Included)', '₹0.00 (शामिल)', '₹0.00 (समाविष्ट)');
  String get payableUponCompletion => _t('Payable upon work completion', 'कार्य पूरा होने पर देय', 'काम पूर्ण झाल्यावर देय');
  String get rs490 => _t('₹490', '₹490', '₹490');
  String get fedFairPriceCert => _t('Federation Fair-Price Certified', 'फेडरेशन उचित मूल्य प्रमाणित', 'फेडरेशन रास्त भाव प्रमाणित');
  String get noPlatformCommissionSurge => _t('No platform commission surge, customer convenience markups, or algorithmic penalties.', 'कोई प्लेटफ़ॉर्म कमीशन वृद्धि, ग्राहक सुविधा मार्कअप, या एल्गोरिदमिक दंड नहीं।', 'कोणतीही प्लॅटफॉर्म कमिशन वाढ, ग्राहक सुविधा मार्कअप किंवा अल्गोरिदमिक दंड नाही.');
  String get approvalProtocolReq => _t('Approval Protocol Required', 'अनुमोदन प्रोटोकॉल आवश्यक', 'मंजुरी प्रोटोकॉल आवश्यक');
  String get approvalProtocolDesc => _t('Amit Sharma must confirm digitally before physical repair begins. Upon approval, the 90-day cooperative workmanship warranty initiates automatically.', 'भौतिक मरम्मत शुरू होने से पहले अमित शर्मा को डिजिटल रूप से पुष्टि करनी होगी। अनुमोदन पर, 90-दिन की सहकारी कारीगरी वारंटी स्वतः शुरू हो जाती है।', 'प्रत्यक्ष दुरुस्ती सुरू होण्यापूर्वी अमित शर्मा यांनी डिजिटल पद्धतीने पुष्टी करणे आवश्यक आहे. मंजुरीनंतर, 90-दिवसांची सहकारी कारागिरी वॉरंटी आपोआप सुरू होते.');
  String get saveDraftBtn => _t('Save Draft', 'ड्राफ्ट सहेजें', 'ड्राफ्ट जतन करा');
  String get sendEstimateBtn => _t('Send Estimate', 'अनुमान भेजें', 'अंदाज पाठवा');
  String get instantSMSLink => _t('Instant SMS and WhatsApp sign-off link sent directly to customer.', 'त्वरित एसएमएस और व्हाट्सएप साइन-ऑफ़ लिंक सीधे ग्राहक को भेजा गया।', 'त्वरित एसएमएस आणि व्हॉट्सअॅप साइन-ऑफ लिंक थेट ग्राहकाला पाठवली.');

  // --- Estimate Screen ---

  // --- Estimate Approval Screen ---
  String get dispatch8492Str => _t('Dispatch #8492', 'प्रेषण #8492', 'डिस्पॅच #8492');
  String get step1Of2Str => _t('Step 1 of 2', 'चरण 1/2', 'पायरी 1/2');
  String get stage7Of9CustomerSignoff => _t('Stage 7 of 9 • Customer Sign-off', 'चरण 7/9 • ग्राहक साइन-ऑफ़', 'टप्पा 7/9 • ग्राहक साइन-ऑफ');
  String get rs100Paid => _t('₹100 Paid', '₹100 का भुगतान किया गया', '₹100 भरले');
  String get estimateDispatchedDirectly => _t('The estimate has been dispatched directly to ', 'अनुमान सीधे को भेज दिया गया है ', 'अंदाज थेट ला पाठवला गेला आहे ');
  String get residentAppSmsWait => _t('\'s resident app and verified SMS. Please wait for their digital sign-off before starting physical repair.', ' का निवासी ऐप और सत्यापित एसएमएस। भौतिक मरम्मत शुरू करने से पहले कृपया उनके डिजिटल साइन-ऑफ़ की प्रतीक्षा करें।', ' चे निवासी अॅप आणि सत्यापित एसएमएस. प्रत्यक्ष दुरुस्ती सुरू करण्यापूर्वी कृपया त्यांच्या डिजिटल साइन-ऑफची प्रतीक्षा करा.');
  String get sentAt1030AM => _t('Sent at 10:30 AM', 'सुबह 10:30 बजे भेजा गया', 'सकाळी 10:30 वाजता पाठवले');
  String get est2to5Mins => _t('Est. 2-5 mins', 'अनुमानित 2-5 मिनट', 'अंदाजे 2-5 मिनिटे');
  String get federationRulePrefix => _t('Federation Rule: ', 'फेडरेशन नियम: ', 'फेडरेशन नियम: ');
  String get startingPhysicalWorkVoids => _t('Starting physical work prior to digital sign-off voids cooperative dispute protection.', 'डिजिटल साइन-ऑफ़ से पहले भौतिक कार्य शुरू करने से सहकारी विवाद संरक्षण रद्द हो जाता है।', 'डिजिटल साइन-ऑफपूर्वी प्रत्यक्ष काम सुरू केल्यास सहकारी वाद संरक्षण रद्द होते.');
  String get customerCanApproveDecline => _t('The customer can approve or decline the estimate in one click from their resident app or authorized SMS link.', 'ग्राहक अपने निवासी ऐप या अधिकृत एसएमएस लिंक से एक क्लिक में अनुमान को स्वीकार या अस्वीकार कर सकता है।', 'ग्राहक त्यांच्या निवासी अॅप किंवा अधिकृत एसएमएस लिंकवरून एका क्लिकवर अंदाज मंजूर किंवा नाकारू शकतो.');
  String get receiveAudioChimeGreen => _t('You will receive an instant audio chime and the green ', 'आपको तत्काल ऑडियो चाइम प्राप्त होगी और हरा ', 'तुम्हाला त्वरित ऑडिओ चाइम मिळेल आणि हिरवे ');
  String get startServiceQuotes => _t('\'Start Service\'', '\'सेवा शुरू करें\'', '\'सेवा सुरू करा\'');
  String get buttonWillUnlockAuto => _t(' button will unlock automatically.', ' बटन स्वतः अनलॉक हो जाएगा।', ' बटण आपोआप अनलॉक होईल.');
  String get ifDeclinedTitle => _t('If Declined', 'यदि अस्वीकार किया जाता है', 'नकार दिल्यास');
  String get jobSafelyClosesThe => _t('The job safely closes. The ', 'काम सुरक्षित रूप से बंद हो जाता है। ', 'काम सुरक्षितपणे बंद होते. ');
  String get rs100DiagnosticFee => _t('₹100 diagnostic fee', '₹100 नैदानिक शुल्क', '₹100 डायग्नोस्टिक फी');
  String get isInstantlyRetained => _t(' is instantly retained and credited to your cooperative guild wallet.', ' तुरंत आपके सहकारी गिल्ड वॉलेट में जमा कर दिया जाता है।', ' त्वरित ठेवले जाते आणि तुमच्या सहकारी गिल्ड वॉलेटमध्ये जमा केले जाते.');
  String get kitchenMixerRepairSeal => _t('Kitchen Mixer Tap Repair & Seal Replacement', 'किचन मिक्सर टैप रिपेयर और सील रिप्लेसमेंट', 'किचन मिक्सर टॅप रिपेअर आणि सील रिप्लेसमेंट');
  String get jobIdTitle => _t('Job ID', 'कार्य आईडी', 'जॉब आयडी');
  String get id8492 => _t('#8492', '#8492', '#8492');
  String get flat402GreenwoodSector14 => _t('Flat 402, Greenwood Heights, Sector 14', 'फ्लैट 402, ग्रीनवुड हाइट्स, सेक्टर 14', 'फ्लॅट 402, ग्रीनवुड हाइट्स, सेक्टर 14');
  String get stdOverhaulTapCartridge => _t('Standard Overhaul & Tap Cartridge Assembly', 'मानक ओवरहाल और टैप कार्ट्रिज असेंबली', 'मानक ओव्हरहॉल आणि टॅप कार्ट्रिज असेंब्ली');
  String get materialsSpares => _t('Materials & Spares', 'सामग्री और स्पेयर', 'सामग्री आणि स्पेअर्स');
  String get ceramicDiscSilicone => _t('Ceramic disc cartridge, silicone washers (x2), PTFE tape', 'सिरेमिक डिस्क कार्ट्रिज, सिलिकॉन वाशर (x2), पीटीएफई टेप', 'सिरॅमिक डिस्क कार्ट्रिज, सिलिकॉन वॉशर (x2), पीटीएफई टेप');
  String get threeItemsTag => _t('3 items', '3 आइटम', '3 आयटम');
  String get estimateTotalToApprove => _t('ESTIMATE TOTAL TO APPROVE', 'अनुमोदन करने के लिए कुल अनुमान', 'मंजूर करण्यासाठी एकूण अंदाज');
  String get guildTariff => _t('Guild Tariff', 'गिल्ड टैरिफ', 'गिल्ड टॅरिफ');
  String get visitingDiagnosticFee100 => _t('Visiting & Diagnostic Fee: ₹100.00', 'विजिटिंग और डायग्नोस्टिक शुल्क: ₹100.00', 'भेट आणि डायग्नोस्टिक शुल्क: ₹100.00');
  String get alreadyPaidByCustomer => _t('Already paid by customer upon dispatch confirmation. It is ', 'प्रेषण पुष्टि पर ग्राहक द्वारा पहले ही भुगतान किया जा चुका है। इसे ', 'डिस्पॅच पुष्टीकरणानंतर ग्राहकाने आधीच पैसे दिले आहेत. ते ');
  String get notAddedToThis => _t('NOT added to this', 'इसमें नहीं जोड़ा गया है', 'यात जोडलेले नाही');
  String get rs490RepairBillAvoidDouble => _t(' ₹490 repair bill to avoid double billing.', ' दोहरी बिलिंग से बचने के लिए ₹490 का मरम्मत बिल।', ' दुहेरी बिलिंग टाळण्यासाठी ₹490 दुरुस्ती बिल.');
  String get coopFairPrice0Surge => _t('Cooperative Fair-Price Guarantee (0% Surge Markup)', 'सहकारी उचित मूल्य गारंटी (0% सर्ज मार्कअप)', 'सहकारी रास्त भाव हमी (0% सर्ज मार्कअप)');
  String get inspectionEvidenceTitle => _t('Inspection Evidence', 'निरीक्षण साक्ष्य', 'तपासणी पुरावा');
  String get recordLocked => _t('Record Locked', 'रिकॉर्ड लॉक किया गया', 'रेकॉर्ड लॉक केले');
  String get mixerTapCoreFault => _t('Mixer Tap Core Fault', 'मिक्सर टैप कोर फॉल्ट', 'मिक्सर टॅप कोअर फॉल्ट');
  String get internalCartridgeCracked => _t('Internal cartridge cracked causing continuous basin dripping. 1 photo and audit log captured at 10:34...', 'आंतरिक कार्ट्रिज क्रैक होने से बेसिन में लगातार पानी टपक रहा है। 10:34 बजे 1 फोटो और ऑडिट लॉग कैप्चर किया गया...', 'अंतर्गत कार्ट्रिज क्रॅक झाल्यामुळे बेसिनमध्ये सतत पाणी गळत आहे. 10:34 वाजता 1 फोटो आणि ऑडिट लॉग कॅप्चर केले...');
  String get evidenceTamperProof => _t('Evidence is tamper-proof and shared on the customer\'s portal for warranty validation.', 'साक्ष्य छेड़छाड़-प्रूफ है और वारंटी सत्यापन के लिए ग्राहक के पोर्टल पर साझा किया गया है।', 'पुरावा छेडछाड-प्रूफ आहे आणि वॉरंटी पडताळणीसाठी ग्राहकाच्या पोर्टलवर सामायिक केला आहे.');
  String get startServiceBtn => _t('Start Service', 'सेवा शुरू करें', 'सेवा सुरू करा');
  String get refreshApprovalStatus => _t('Refresh Approval Status', 'अनुमोदन स्थिति रीफ्रेश करें', 'मंजुरी स्थिती रिफ्रेश करा');
  String get checkingLiveResponse => _t('Checking live for customer response...', 'ग्राहक प्रतिक्रिया के लिए लाइव जाँच कर रहा है...', 'ग्राहक प्रतिसादासाठी थेट तपासत आहे...');
  String get resendLink => _t('Resend\nLink', 'लिंक\nपुनः भेजें', 'लिंक\nपुन्हा पाठवा');
  String get guildSupport => _t('Guild\nSupport', 'गिल्ड\nसमर्थन', 'गिल्ड\nसमर्थन');

  // --- Arrived Screen ---
  String get jobInspection => _t('Job Inspection', 'कार्य निरीक्षण', 'काम तपासणी');
  String get youveArrived => _t('You\'ve Arrived', 'आप पहुंच गए हैं', 'तुम्ही पोहोचला आहात');
  String get time1024AM => _t('10:24 AM', 'सुबह 10:24 बजे', 'सकाळी 10:24 वाजता');
  String get customerAmitSharmaNotified => _t('Customer Amit Sharma has been notified that you are at the location.', 'ग्राहक अमित शर्मा को सूचित कर दिया गया है कि आप स्थान पर हैं।', 'ग्राहक अमित शर्मा यांना तुम्ही त्या ठिकाणी असल्याची माहिती दिली आहे.');
  String get rs100VisitingFeeSecured => _t('₹100 Visiting Fee Secured in Escrow', '₹100 विजिटिंग शुल्क एस्क्रो में सुरक्षित', '₹100 भेट शुल्क एस्क्रोमध्ये सुरक्षित');
  String get initialsAS => _t('AS', 'AS', 'AS');
  String get verifiedTag => _t('Verified', 'सत्यापित', 'सत्यापित');
  String get primaryMember4_9 => _t('Primary Member • 4.9', 'प्राथमिक सदस्य • 4.9', 'प्राथमिक सदस्य • 4.9');
  String get urgentLeak => _t('Urgent Leak', 'तत्काल रिसाव', 'तातडीची गळती');
  String get tapRepairMixerInspection => _t('Tap Repair & Mixer Inspection', 'टैप मरम्मत और मिक्सर निरीक्षण', 'टॅप दुरुस्ती आणि मिक्सर तपासणी');
  String get flat402Greenwood => _t('Flat 402, Greenwood Heights', 'फ्लैट 402, ग्रीनवुड हाइट्स', 'फ्लॅट 402, ग्रीनवुड हाइट्स');
  String get wingBSector4Satara => _t('Wing B, Sector 4, Satara Central', 'विंग बी, सेक्टर 4, सतारा सेंट्रल', 'विंग बी, सेक्टर 4, सातारा सेंट्रल');
  String get reportedIssueLabel => _t('REPORTED ISSUE', 'रिपोर्ट की गई समस्या', 'नोंदवलेली समस्या');
  String get kitchenTapLeakingQuote => _t('"Kitchen tap is leaking constantly and water pressure is fluctuating. Needs urgent inspection and replacement if required."', '"किचन का नल लगातार लीक हो रहा है और पानी का दबाव कम-ज्यादा हो रहा है। अगर आवश्यक हो तो तत्काल निरीक्षण और प्रतिस्थापन की आवश्यकता है। "', '"किचनचा टॅप सतत गळत आहे आणि पाण्याचा दाब कमी-जास्त होत आहे. आवश्यक असल्यास तातडीची तपासणी आणि बदलणे आवश्यक आहे."');
  String get serviceTimeline => _t('Service Timeline', 'सेवा समयरेखा', 'सेवा टाइमलाइन');
  String get step5of9 => _t('Step 5 of 9', 'चरण 5/9', 'पायरी 5/9');
  String get step5of9Colon => _t('Step 5 of 9: ', 'चरण 5/9: ', 'पायरी 5/9: ');
  String get onsiteDiagnosticDesc => _t('On-site diagnostic & pre-repair checklist. Verify conditions before submitting rate-card estimates.', 'ऑन-साइट डायग्नोस्टिक और प्री-रिपेयर चेकलिस्ट। रेट-कार्ड अनुमान सबमिट करने से पहले स्थितियों की जाँच करें।', 'ऑन-साइट डायग्नोस्टिक आणि प्री-रिपेअर चेकलिस्ट. रेट-कार्ड अंदाज सबमिट करण्यापूर्वी परिस्थिती तपासा.');
  String get beforeInspection => _t('Before Inspection', 'निरीक्षण से पहले', 'तपासणीपूर्वी');
  String get of4Done => _t(' of 4 done', ' / 4 पूर्ण', ' / 4 पूर्ण');
  String get confirmCustomerRequest => _t('Confirm customer request', 'ग्राहक अनुरोध की पुष्टि करें', 'ग्राहक विनंतीची पुष्टी करा');
  String get verifyLeakLocation => _t('Verify leak location and symptoms directly with the resident.', 'सीधे निवासी के साथ रिसाव स्थान और लक्षणों को सत्यापित करें।', 'थेट रहिवाशासोबत गळतीचे ठिकाण आणि लक्षणे सत्यापित करा.');
  String get inspectTheProblem => _t('Inspect the problem', 'समस्या का निरीक्षण करें', 'समस्येची तपासणी करा');
  String get checkTapSpindle => _t('Check tap spindle, rubber washers, mixer valve & pipe joint integrity.', 'टैप स्पिंडल, रबर वाशर, मिक्सर वाल्व और पाइप संयुक्त अखंडता की जांच करें।', 'टॅप स्पिंडल, रबर वॉशर, मिक्सर वाल्व्ह आणि पाईप जॉइंट इंटिग्रिटी तपासा.');
  String get checkRequiredMaterials => _t('Check required materials', 'आवश्यक सामग्री की जाँच करें', 'आवश्यक सामग्री तपासा');
  String get assessNeedForCoopParts => _t('Assess need for Cooperative standard parts, Teflon tape, or valve cartridges.', 'सहकारी मानक भागों, टेफ्लॉन टेप, या वाल्व कार्ट्रिज की आवश्यकता का आकलन करें।', 'सहकारी मानक भाग, टेफ्लॉन टेप किंवा वाल्व्ह कार्ट्रिजच्या गरजेचा अंदाज घ्या.');
  String get takeBeforeServicePhoto => _t('Take before-service photo', 'सेवा से पहले की तस्वीर लें', 'सेवेपूर्वीचा फोटो घ्या');
  String get mandatoryConditionRecord => _t('Mandatory condition record for cooperative warranty & damage protection.', 'सहकारी वारंटी और क्षति संरक्षण के लिए अनिवार्य स्थिति रिकॉर्ड।', 'सहकारी वॉरंटी आणि नुकसान संरक्षणासाठी अनिवार्य स्थिती रेकॉर्ड.');
  String get jobEvidenceBeforeService => _t('Job Evidence (Before\nService)', 'कार्य साक्ष्य (सेवा\nसे पहले)', 'कामाचा पुरावा (सेवेपूर्वी)');
  String get requiredTag => _t('Required', 'आवश्यक', 'आवश्यक');
  String get takeClearBeforeServicePhotoDesc => _t('Take a clear before-service photo to record the initial condition of the job. This protects both you and the customer under Cooperative Guild terms.', 'कार्य की प्रारंभिक स्थिति रिकॉर्ड करने के लिए सेवा से पहले की स्पष्ट तस्वीर लें। यह आपको और ग्राहक दोनों को सहकारी गिल्ड शर्तों के तहत बचाता है।', 'कामाची प्रारंभिक स्थिती रेकॉर्ड करण्यासाठी सेवेपूर्वीचा स्पष्ट फोटो घ्या. हे सहकारी गिल्ड अटींनुसार तुमचे आणि ग्राहकाचे रक्षण करते.');
  String get tapBasinLeakJpg => _t('Tap_Basin_Leak.jpg', 'Tap_Basin_Leak.jpg', 'Tap_Basin_Leak.jpg');
  String get captured1026AM => _t('Captured: 10:26 AM', 'कैप्चर किया गया: 10:26 AM', 'कॅप्चर केले: 10:26 AM');
  String get addPhoto => _t('Add Photo', 'फोटो जोड़ें', 'फोटो जोडा');
  String get jpgPngUpTo10MB => _t('JPG/PNG up to 10MB', 'JPG/PNG अधिकतम 10MB', 'JPG/PNG 10MB पर्यंत');
  String get smartWorkerAssistance => _t('Smart Worker Assistance', 'स्मार्ट वर्कर सहायता', 'स्मार्ट वर्कर मदत');
  String get coopAI => _t('Co-op AI', 'को-ऑप एआई', 'को-ऑप एआय');
  String get getImmediateDiagnosticHelp => _t('Get immediate diagnostic help identifying faucet model specifications, standard cooperative rate cards, recommended replacement cartridges, and structural inspection notes.', 'नल मॉडल विनिर्देशों, मानक सहकारी दर कार्ड, अनुशंसित प्रतिस्थापन कार्ट्रिज और संरचनात्मक निरीक्षण नोट्स की पहचान करने में तत्काल नैदानिक ​​सहायता प्राप्त करें।', 'फॉसिट मॉडेल वैशिष्ट्ये, मानक सहकारी दर कार्ड, शिफारस केलेले रिप्लेसमेंट कार्ट्रिज आणि स्ट्रक्चरल तपासणी नोट्स ओळखण्यासाठी त्वरित निदान मदत मिळवा.');
  String get technicianToolkitV2_4 => _t('Technician Toolkit v2.4', 'तकनीशियन टूलकिट v2.4', 'तंत्रज्ञ टूलकिट v2.4');
  String get getAssistance => _t('Get Assistance ', 'सहायता प्राप्त करें ', 'मदत मिळवा ');
  String get startInspectionBtn => _t('Start Inspection', 'निरीक्षण शुरू करें', 'तपासणी सुरू करा');

  // --- Complete Screen ---
  String get completeServiceTitle => _t('Complete Service', 'सेवा पूरी करें', 'सेवा पूर्ण करा');
  String get dispatch8492WorkSubmission => _t('Dispatch #8492 • Work Submission', 'प्रेषण #8492 • कार्य सबमिशन', 'डिस्पॅच #8492 • कार्य सबमिशन');
  String get inspectionStep => _t('Inspection', 'निरीक्षण', 'तपासणी');
  String get submitFinalStep => _t('Submit\nFinal', 'अंतिम\nसबमिट करें', 'अंतिम\nसबमिट करा');
  String get plumbingServiceCaps => _t('PLUMBING SERVICE', 'प्लंबिंग सेवा', 'प्लंबिंग सेवा');
  String get fixedTariff => _t('Fixed Tariff', 'निश्चित टैरिफ', 'निश्चित दर');
  String get flat402GreenwoodSec14 => _t('Flat 402, Greenwood Heights, Sector 14', 'फ्लैट 402, ग्रीनवुड हाइट्स, सेक्टर 14', 'फ्लॅट 402, ग्रीनवुड हाइट्स, सेक्टर 14');
  String get approvedJobTotal => _t('Approved Job Total', 'अनुमोदित कार्य कुल', 'मंजूर कामाची एकूण रक्कम');
  String get customerApprovedEstimate => _t('Customer-approved estimate', 'ग्राहक द्वारा अनुमोदित अनुमान', 'ग्राहकाने मंजूर केलेला अंदाज');
  String get rs100VisitingFeePreSettled => _t('₹100 visiting fee pre-settled', '₹100 विजिटिंग शुल्क पूर्व-निर्धारित', '₹100 भेट शुल्क पूर्व-निश्चित');
  String get afterServiceEvidence => _t('After-Service Evidence', 'सेवा के बाद का साक्ष्य', 'सेवेनंतरचा पुरावा');
  String get uploadPhotoForWarranty => _t('Upload photo to activate 90-day cooperative warranty.', '90-दिवसीय सहकारी वारंटी सक्रिय करने के लिए फोटो अपलोड करें।', '90-दिवसांची सहकारी वॉरंटी सक्रिय करण्यासाठी फोटो अपलोड करा.');
  String get beforeServiceTag => _t('Before Service', 'सेवा से पहले', 'सेवेपूर्वी');
  String get diagnosedFixtureLeak => _t('Diagnosed fixture leak', 'फिक्स्चर रिसाव का निदान किया गया', 'फिक्स्चर गळतीचे निदान झाले');
  String get takeAfterPhoto => _t('Take After Photo', 'बाद की फोटो लें', 'नंतरचा फोटो घ्या');
  String get fixedMixerInPosition => _t('Fixed mixer in position', 'मिक्सर को सही स्थिति में फिक्स किया गया', 'मिक्सर योग्य स्थितीत निश्चित केला');
  String get afterServiceTag => _t('After Service', 'सेवा के बाद', 'सेवेनंतर');
  String get attachAction => _t('+ Attach', '+ संलग्न करें', '+ जोडा');
  String get readyForCapture => _t('Ready for capture', 'कैप्चर के लिए तैयार', 'कॅप्चरसाठी तयार');
  String get technicianNote => _t('Technician Note', 'तकनीशियन नोट', 'तंत्रज्ञाची नोंद');
  String get optionalTag => _t('Optional', 'वैकल्पिक', 'पर्यायी');
  String get technicianNoteHint => _t('e.g., Replaced 35mm ceramic cartridge, verified water pressure for 5 mins, workspace cleaned.', 'उदा., 35 मिमी सिरेमिक कार्ट्रिज बदल दिया, 5 मिनट तक पानी के दबाव की जाँच की, कार्यस्थल साफ़ कर दिया।', 'उदा., 35 मिमी सिरॅमिक कार्ट्रिज बदलले, 5 मिनिटे पाण्याचा दाब तपासला, कामाची जागा स्वच्छ केली.');
  String get recordedInMutualAuditLog => _t('Recorded in mutual audit log', 'पारस्परिक ऑडिट लॉग में दर्ज', 'परस्पर ऑडिट लॉगमध्ये नोंदवले');
  String get chars0of120 => _t('0/120 chars', '0/120 वर्ण', '0/120 अक्षरे');
  String get quickVerification => _t('Quick Verification', 'त्वरित सत्यापन', 'त्वरित पडताळणी');
  String get approvedRepairWorkComplete => _t('Approved repair work complete', 'अनुमोदित मरम्मत कार्य पूर्ण', 'मंजूर दुरुस्तीचे काम पूर्ण');
  String get lineTestedLeakFree => _t('Line tested & verified leak-free', 'लाइन का परीक्षण किया गया और लीक-फ्री सत्यापित किया गया', 'लाइन तपासली आणि गळती-मुक्त सत्यापित केली');
  String get testedStatus => _t('Tested', 'परीक्षण किया गया', 'तपासले');
  String get afterServicePhotoDocumented => _t('After-service photo documented', 'सेवा के बाद फोटो प्रलेखित', 'सेवेनंतर फोटो दस्तऐवजीकरण');
  String get whatHappensNext => _t('What happens next?', 'आगे क्या होगा?', 'पुढे काय होईल?');
  String get whatHappensNextDesc => _t('Resident Amit Sharma receives an instant prompt to inspect work and release the remaining ₹390 balance directly from their phone. No cash collection or paper invoicing needed.', 'निवासी अमित शर्मा को काम का निरीक्षण करने और शेष ₹390 की राशि सीधे अपने फोन से जारी करने के लिए तुरंत संकेत मिलता है। नकद संग्रह या पेपर चालान की आवश्यकता नहीं है।', 'रहिवासी अमित शर्मा यांना कामाची तपासणी करण्यासाठी आणि उर्वरित ₹390 ची रक्कम थेट त्यांच्या फोनवरून सोडण्यासाठी त्वरित सूचना मिळते. रोख संकलन किंवा पेपर इन्व्हॉइसिंगची आवश्यकता नाही.');
  String get escrowReleasesAutomatically => _t('Escrow releases automatically upon resident approval.', 'निवासी अनुमोदन पर एस्क्रो स्वचालित रूप से जारी हो जाता है।', 'रहिवाशांच्या मंजुरीवर एस्क्रो आपोआप रिलीज होतो.');
  String get submitCompletedJob => _t('Submit Completed Job', 'पूरा किया गया कार्य सबमिट करें', 'पूर्ण झालेले काम सबमिट करा');
  String get notifiesCustomer => _t('Notifies customer ', 'ग्राहक को सूचित करता है ', 'ग्राहकाला सूचित करते ');
  String get toInspectReleaseEscrow => _t(' to inspect & release escrow.', ' निरीक्षण करने और एस्क्रो जारी करने के लिए।', ' तपासणी आणि एस्क्रो सोडण्यासाठी.');

  // --- Completed Job Details Screen ---
  String get disputeFeedbackTitle => _t('Dispute Feedback', 'प्रतिक्रिया पर विवाद करें', 'फीडबॅकवर विवाद करा');
  String get disputeFeedbackDesc => _t('If you believe the customer left inaccurate feedback, you can dispute it by providing proof (e.g., photos of completed work).', 'यदि आपको लगता है कि ग्राहक ने गलत प्रतिक्रिया दी है, तो आप प्रमाण (उदा., पूरे किए गए काम की तस्वीरें) प्रदान करके इस पर विवाद कर सकते हैं।', 'जर तुम्हाला वाटत असेल की ग्राहकाने चुकीचा फीडबॅक दिला आहे, तर तुम्ही पुरावा (उदा. पूर्ण झालेल्या कामाचे फोटो) देऊन त्यावर विवाद करू शकता.');
  String get uploadProofPhoto => _t('Upload Proof Photo', 'प्रमाण फोटो अपलोड करें', 'पुराव्याचा फोटो अपलोड करा');
  String get tapToUploadTake => _t('Tap to upload or take photo', 'अपलोड करने या फोटो लेने के लिए टैप करें', 'अपलोड करण्यासाठी किंवा फोटो घेण्यासाठी टॅप करा');
  String get reasonForDispute => _t('Reason for Dispute', 'विवाद का कारण', 'विवादाचे कारण');
  String get explainYourSide => _t('Explain your side...', 'अपना पक्ष स्पष्ट करें...', 'तुमची बाजू स्पष्ट करा...');
  String get disputeSubmitted => _t('Dispute submitted for review', 'विवाद समीक्षा के लिए प्रस्तुत किया गया', 'विवाद पुनरावलोकनासाठी सबमिट केला');
  String get submitProofBtn => _t('Submit Proof', 'प्रमाण प्रस्तुत करें', 'पुरावा सबमिट करा');
  String get completedJobTitle => _t('Completed Job', 'पूर्ण किया गया कार्य', 'पूर्ण झालेले काम');
  String get downloadInvoice => _t('Download Invoice', 'चालान डाउनलोड करें', 'पावती डाउनलोड करा');
  String get date12Sep2025 => _t('12 Sep 2025 • 04:30 PM', '12 सितम्बर 2025 • 04:30 PM', '12 सप्टें 2025 • 04:30 PM');
  String get pipeLeakRepairInsp => _t('Pipe Leak Repair & Inspection', 'पाइप रिसाव मरम्मत और निरीक्षण', 'पाईप गळती दुरुस्ती आणि तपासणी');
  String get financialBreakdown => _t('Financial Breakdown', 'वित्तीय विवरण', 'आर्थिक तपशील');
  String get serviceCharge2_5hrs => _t('Service Charge (2.5 hrs)', 'सेवा शुल्क (2.5 घंटे)', 'सेवा शुल्क (2.5 तास)');
  String get rs450 => _t('₹450', '₹450', '₹450');
  String get materialsCost => _t('Materials Cost', 'सामग्री लागत', 'साहित्याची किंमत');
  String get rs150 => _t('₹150', '₹150', '₹150');
  String get totalPaid => _t('Total Paid', 'कुल भुगतान किया गया', 'एकूण भरलेले');
  String get rs600 => _t('₹600', '₹600', '₹600');
  String get paidViaUPICustomer => _t('Paid via UPI by Customer', 'ग्राहक द्वारा UPI से भुगतान किया गया', 'ग्राहकाने UPI द्वारे पैसे दिले');
  String get customerFeedbackTitle => _t('Customer Feedback', 'ग्राहक प्रतिक्रिया', 'ग्राहक फीडबॅक');
  String get customerFeedbackSample => _t('"Worker fixed the pipe but left a bit of a mess in the kitchen. Also arrived 10 mins late."', '"कर्मचारी ने पाइप तो ठीक कर दिया लेकिन रसोई में थोड़ी गंदगी छोड़ दी। 10 मिनट देर से भी पहुंचा। "', '"कामगाराने पाईप दुरुस्त केला पण किचनमध्ये थोडी घाण सोडली. 10 मिनिटे उशिराही आला."');
  String get isFeedbackInaccurate => _t('Do you think this feedback is inaccurate?', 'क्या आपको लगता है कि यह प्रतिक्रिया गलत है?', 'तुम्हाला वाटते का हा फीडबॅक चुकीचा आहे?');

  // --- Decline Request Screen ---
  String get confirmDeclineBtn => _t('Confirm Decline', 'अस्वीकार करने की पुष्टि करें', 'नकार देण्याची पुष्टी करा');
  String get workerGuildTag => _t('• Worker Guild', '• वर्कर गिल्ड', '• वर्कर गिल्ड');
  String get decliningStatus => _t('Declining', 'अस्वीकार किया जा रहा है', 'नकार देत आहे');
  String get serviceRequestHash => _t('Service Request #', 'सेवा अनुरोध #', 'सेवा विनंती #');
  String get today200PM => _t('Today • 2:00 PM', 'आज • 2:00 PM', 'आज • 2:00 PM');
  String get whyAreYouDeclining => _t('Why are you declining?', 'आप अस्वीकार क्यों कर रहे हैं?', 'तुम्ही का नाकारत आहात?');
  String get optionalTag2 => _t('Optional', 'वैकल्पिक', 'पर्यायी');
  String get helpsSocietyUnderstand => _t('This helps your Cooperative Society understand', 'यह आपकी सहकारी समिति को समझने में मदद करता है', 'हे तुमच्या सहकारी संस्थेला समजण्यास मदत करते');
  String get availabilityImproveMatching => _t('availability and improve job matching. You can skip everything and decline immediately.', 'उपलब्धता और नौकरी मिलान में सुधार करें। आप सब कुछ छोड़ सकते हैं और तुरंत अस्वीकार कर सकते हैं।', 'उपलब्धता आणि नोकरी जुळणी सुधारण्यास. तुम्ही सर्वकाही वगळू शकता आणि लगेच नकार देऊ शकता.');
  
  // Reasons
  String get reasonNotAvailable => _t("I'm not available", 'मैं उपलब्ध नहीं हूँ', 'मी उपलब्ध नाही');
  String get reasonNotAvailableSub => _t('Personal', 'व्यक्तिगत', 'वैयक्तिक');
  String get reasonScheduleConflict => _t('Schedule conflict', 'शेड्यूल टकराव', 'वेळापत्रक संघर्ष');
  String get reasonScheduleConflictSub => _t('Timing', 'समय', 'वेळ');
  String get reasonTooFar => _t('Too far away', 'बहुत दूर', 'खूप दूर');
  String get reasonTooFarSub => _t('>8 km', '>8 किमी', '>8 किमी');
  String get reasonOutsideHours => _t('Outside my working hours', 'मेरे काम के घंटों के बाहर', 'माझ्या कामाच्या वेळेबाहेर');
  String get reasonNotMySkill => _t('Not my skill', 'मेरा कौशल नहीं', 'माझे कौशल्य नाही');
  String get reasonNotMySkillSub => _t('Trade scope', 'व्यापार का दायरा', 'व्यापाराची व्याप्ती');
  String get reasonAlreadyAssigned => _t('Already assigned to another job', 'पहले ही दूसरे काम में लगा हूँ', 'आधीच दुसऱ्या कामावर नियुक्त');
  String get reasonAlreadyAssignedSub => _t('Booked', 'बुक किया गया', 'बुक केले');
  String get reasonOtherSub => _t('Custom', 'कस्टम', 'सानुकूल');

  String get selectAReason => _t('SELECT A REASON', 'एक कारण चुनें', 'कारण निवडा');
  String get addANoteOptional => _t('ADD A NOTE (OPTIONAL)', 'एक नोट जोड़ें (वैकल्पिक)', 'टीप जोडा (पर्यायी)');
  String get tellCustomerSociety => _t('Tell the customer or Society anything they should know...', 'ग्राहक या सोसायटी को कोई ऐसी बात बताएं जो उन्हें जाननी चाहिए...', 'ग्राहक किंवा सोसायटीला त्यांना माहीत असावे असे काहीही सांगा...');
  String get unavailableHint => _t("I'm unavailable at the requested time.", 'मैं अनुरोध किए गए समय पर अनुपलब्ध हूँ।', 'मी विनंती केलेल्या वेळी अनुपलब्ध आहे.');
  String get suggestAnotherTimeOptional => _t('SUGGEST ANOTHER TIME (OPTIONAL)', 'कोई अन्य समय सुझाएं (वैकल्पिक)', 'दुसरी वेळ सुचवा (पर्यायी)');
  String get suggestAnotherTimeDesc => _t('If you are available later, you can suggest another time.', 'यदि आप बाद में उपलब्ध हैं, तो आप कोई अन्य समय सुझा सकते हैं।', 'जर तुम्ही नंतर उपलब्ध असाल, तर तुम्ही दुसरी वेळ सुचवू शकता.');
  String get suggestedDate => _t('SUGGESTED DATE', 'सुझाई गई तारीख', 'सुचवलेली तारीख');
  String get tomorrow => _t('Tomorrow', 'कल', 'उद्या');
  String get dayAfterTomorrow => _t('Day after tomorrow', 'परसों', 'परवा');
  String get suggestedSlot => _t('SUGGESTED SLOT', 'सुझाया गया स्लॉट', 'सुचवलेला स्लॉट');
  String get slot12to2 => _t('12:00 PM – 2:00 PM', '12:00 PM – 2:00 PM', '12:00 PM – 2:00 PM');
  String get slot2to4 => _t('2:00 PM – 4:00 PM', '2:00 PM – 4:00 PM', '2:00 PM – 4:00 PM');
  String get slot4to6 => _t('4:00 PM – 6:00 PM', '4:00 PM – 6:00 PM', '4:00 PM – 6:00 PM');
  String get suggestingTimeDisclaimer => _t('Suggesting a time does not create a confirmed booking. The Society will notify the customer for confirmation.', 'समय सुझाने से कन्फर्म बुकिंग नहीं होती। पुष्टि के लिए सोसायटी ग्राहक को सूचित करेगी।', 'वेळ सुचवल्याने निश्चित बुकिंग होत नाही. पुष्टीकरणासाठी सोसायटी ग्राहकाला सूचित करेल.');

  // --- Earnings Screen ---
  String get coopRetained100 => _t('Co-op Retained 100%', 'को-ऑप 100% बरकरार', 'को-ऑप 100% राखले');
  String get trackIncomeAndPayments => _t('Track your income and payments', 'अपनी आय और भुगतान ट्रैक करें', 'तुमचे उत्पन्न आणि पेमेंट्स ट्रॅक करा');
  String get todaysEarnings => _t("Today's Earnings", "आज की कमाई", "आजची कमाई");
  String get liveTag => _t('Live', 'लाइव', 'थेट');
  String get rs1650 => _t('₹1,650', '₹1,650', '₹1,650');
  String get vsYesterday => _t('12% vs. yesterday', 'कल के मुकाबले 12%', 'कालच्या तुलनेत 12%');
  String get activeHours => _t('Active Hours', 'सक्रिय घंटे', 'सक्रिय तास');
  String get hours4m20 => _t('4h 20m', '4घं 20मि', '4ता 20मि');
  String get nextPayout => _t('Next Payout', 'अगला भुगतान', 'पुढील पेआउट');
  String get date21May2025 => _t('21 May 2025', '21 मई 2025', '21 मे 2025');
  String get earningsTransferToBank => _t('Earnings will be transferred to your bank account.', 'कमाई आपके बैंक खाते में स्थानांतरित कर दी जाएगी।', 'कमाई तुमच्या बँक खात्यात हस्तांतरित केली जाईल.');
  String get viewAllBtn => _t('View All', 'सभी देखें', 'सर्व पहा');
  String get twoVerifiedVisits => _t('2 verified visits @ ₹600 each', '2 सत्यापित विज़िट @ ₹600 प्रत्येक', '2 सत्यापित भेटी @ ₹600 प्रत्येक');
  String get rs1200 => _t('₹1,200', '₹1,200', '₹1,200');
  String get twoVisits => _t('2 visits @ ₹150 each', '2 विज़िट @ ₹150 प्रत्येक', '2 भेटी @ ₹150 प्रत्येक');
  String get rs300 => _t('₹300', '₹300', '₹300');
  String get otherWorkerEarnings => _t('Other Worker Earnings', 'अन्य कार्यकर्ता आय', 'इतर कामगारांची कमाई');
  String get toolChargesExtraWork => _t('Tool charges / extra work', 'उपकरण शुल्क / अतिरिक्त काम', 'साधन शुल्क / अतिरिक्त काम');
  String get totalEarningsAfterDeduction => _t('Total earnings after co-op deduction', 'सहकारी समिति की कटौती के बाद कुल आय', 'सहकारी संस्थेच्या कपातीनंतर एकूण कमाई');
  String get retainedByCoop => _t('100% retained by the co-op', '100% सहकारी समिति द्वारा बरकरार', '100% सहकारी संस्थेने राखले');
  String get recentJobs => _t('Recent Jobs', 'हाल की नौकरियाँ', 'अलीकडील नोकऱ्या');
  String get date20May1030AM => _t('20 May 2025 · 10:30 AM', '20 मई 2025 · 10:30 AM', '20 मे 2025 · 10:30 AM');
  String get locationGreenwood => _t('Greenwood Heights, Flat 402', 'ग्रीनवुड हाइट्स, फ्लैट 402', 'ग्रीनवुड हाइट्स, फ्लॅट 402');
  String get rs750 => _t('₹750', '₹750', '₹750');
  String get plumbingRepair => _t('Plumbing Repair', 'प्लंबिंग मरम्मत', 'प्लंबिंग दुरुस्ती');
  String get date18May0215PM => _t('18 May 2025 · 02:15 PM', '18 मई 2025 · 02:15 PM', '18 मे 2025 · 02:15 PM');
  String get locationSector12Mumbai => _t('Sector 12, Mumbai', 'सेक्टर 12, मुंबई', 'सेक्टर 12, मुंबई');
  String get rs900 => _t('₹900', '₹900', '₹900');

  String get thisWeeksEarnings => _t("This Week's Earnings", "इस सप्ताह की कमाई", "या आठवड्याची कमाई");
  String get weekDateRange => _t('19 May – 25 May 2025', '19 मई – 25 मई 2025', '19 मे – 25 मे 2025');
  String get rs8450 => _t('₹8,450', '₹8,450', '₹8,450');
  String get vsLastWeek => _t('18% vs. last week', 'पिछले सप्ताह के मुकाबले 18%', 'मागील आठवड्याच्या तुलनेत 18%');
  String get hours14m20 => _t('14h 20m', '14घं 20मि', '14ता 20मि');
  String get rs1408 => _t('₹1,408', '₹1,408', '₹1,408');
  
  String get mon19 => _t('Mon\n19', 'सोम\n19', 'सोम\n19');
  String get tue20 => _t('Tue\n20', 'मंगल\n20', 'मंगळ\n20');
  String get wed21 => _t('Wed\n21', 'बुध\n21', 'बुध\n21');
  String get thu22 => _t('Thu\n22', 'गुरु\n22', 'गुरू\n22');
  String get fri23 => _t('Fri\n23', 'शुक्र\n23', 'शुक्र\n23');
  String get sat24 => _t('Sat\n24', 'शनि\n24', 'शनि\n24');
  String get sun25 => _t('Sun\n25', 'रवि\n25', 'रवि\n25');
  String get thu22May => _t('\nThu, 22 May', '\nगुरु, 22 मई', '\nगुरू, 22 मे');

  String get fiveVerifiedVisits => _t('5 verified visits @ ₹1,120 each', '5 सत्यापित विज़िट @ ₹1,120 प्रत्येक', '5 सत्यापित भेटी @ ₹1,120 प्रत्येक');
  String get rs5600 => _t('₹5,600', '₹5,600', '₹5,600');
  String get sixVisits => _t('6 visits @ ₹200 each', '6 विज़िट @ ₹200 प्रत्येक', '6 भेटी @ ₹200 प्रत्येक');
  String get rs650 => _t('₹650', '₹650', '₹650');
  
  String get weeklySummary => _t('Weekly Summary', 'साप्ताहिक सारांश', 'साप्ताहिक सारांश');
  String get weeklySummaryDesc => _t('Your earnings are 18% higher\nthan last week. Keep it up!', 'आपकी कमाई पिछले सप्ताह की तुलना में\n18% अधिक है। इसे बनाए रखें!', 'तुमची कमाई मागील आठवड्याच्या तुलनेत\n18% जास्त आहे. असेच चालू ठेवा!');

  String get may2025 => _t('May 2025', 'मई 2025', 'मे 2025');
  String get thisMonthsEarnings => _t("This Month's Earnings", "इस महीने की कमाई", "या महिन्याची कमाई");
  String get monthDateRange => _t('19 May – 31 May 2025', '19 मई – 31 मई 2025', '19 मे – 31 मे 2025');
  String get rs18450 => _t('₹18,450', '₹18,450', '₹18,450');
  String get vsLastMonth => _t('22% vs. last month', 'पिछले महीने के मुकाबले 22%', 'मागील महिन्याच्या तुलनेत 22%');
  String get hours68m30 => _t('68h 30m', '68घं 30मि', '68ता 30मि');
  String get rs839 => _t('₹839', '₹839', '₹839');

  String get may1to7 => _t('1-7\nMay', '1-7\nमई', '1-7\nमे');
  String get may8to14 => _t('8-14\nMay', '8-14\nमई', '8-14\nमे');
  String get may15to21 => _t('15-21\nMay', '15-21\nमई', '15-21\nमे');
  String get may22to31 => _t('22-31\nMay', '22-31\nमई', '22-31\nमे');
  String get monthlyBreakdown => _t('Monthly Breakdown', 'मासिक विवरण', 'मासिक तपशील');
  String get twentytwoVerifiedVisits => _t('22 verified visits @ ₹680 each', '22 सत्यापित विज़िट @ ₹680 प्रत्येक', '22 सत्यापित भेटी @ ₹680 प्रत्येक');
  String get rs14950 => _t('₹14,950', '₹14,950', '₹14,950');
  String get rs2400 => _t('₹2,400', '₹2,400', '₹2,400');
  String get rs1100 => _t('₹1,100', '₹1,100', '₹1,100');

  // --- Jobs Screen ---
  String get waitingForCustomerToPay => _t('Waiting for the customer to pay ₹100 visiting charges to confirm the booking.', 'बुकिंग की पुष्टि करने के लिए ग्राहक द्वारा ₹100 विजिटिंग शुल्क का भुगतान करने की प्रतीक्षा की जा रही है।', 'बुकिंग निश्चित करण्यासाठी ग्राहकाने ₹100 भेट शुल्क भरण्याची प्रतीक्षा करत आहे.');
  String get amitSharmaInitials => _t('AS', 'अ.श.', 'अ.श.');
  String get time1045AM => _t('10:45 AM', '10:45 AM', '10:45 AM');
  String get pipeLeakRepairDesc => _t('Pipe leak repair & inspection.', 'पाइप रिसाव मरम्मत और निरीक्षण।', 'पाईप गळती दुरुस्ती आणि तपासणी.');
  String get pipeLeakRepairTitle => _t('Pipe Leak Repair & Inspection', 'पाइप रिसाव मरम्मत और निरीक्षण', 'पाईप गळती दुरुस्ती आणि तपासणी');
  String get jobRequests3 => _t('Job Requests (3)', 'नौकरी के अनुरोध (3)', 'नोकरीच्या विनंत्या (3)');
  String get today1045AM => _t('Today · 10:45 AM', 'आज · 10:45 AM', 'आज · 10:45 AM');
  String get priceRange450to800 => _t('₹450 - ₹800', '₹450 - ₹800', '₹450 - ₹800');
  String get greenwoodHeights => _t('Greenwood Heights, Flat 402', 'ग्रीनवुड हाइट्स, फ्लैट 402', 'ग्रीनवुड हाइट्स, फ्लॅट 402');
  String get distance4km => _t('4 km', '4 किमी', '4 किमी');
  String get duration2hrs => _t('2 hrs', '2 घंटे', '2 तास');
  String get today0920AM => _t('Today · 09:20 AM', 'आज · 09:20 AM', 'आज · 09:20 AM');
  String get bathroomTapReplacement => _t('Bathroom Tap Replacement', 'बाथरूम का नल बदलना', 'बाथरूमचा नळ बदलणे');
  String get priceRange300to550 => _t('₹300 - ₹550', '₹300 - ₹550', '₹300 - ₹550');
  String get sunriseApartments => _t('Sunrise Apartments, Block B', 'सनराइज अपार्टमेंट्स, ब्लॉक बी', 'सनराईज अपार्टमेंट्स, ब्लॉक बी');
  String get distance1km => _t('1 km', '1 किमी', '1 किमी');
  String get priyaSharma => _t('Priya Sharma', 'प्रिया शर्मा', 'प्रिया शर्मा');
  String get duration1_5hrs => _t('1.5 hrs', '1.5 घंटे', '1.5 तास');
  String get today0815AM => _t('Today · 08:15 AM', 'आज · 08:15 AM', 'आज · 08:15 AM');
  String get waterHeaterInstallation => _t('Water Heater Installation', 'वाटर हीटर स्थापना', 'वॉटर हीटर स्थापना');
  String get priceRange500to900 => _t('₹500 - ₹900', '₹500 - ₹900', '₹500 - ₹900');
  String get hillsideApartments => _t('Hillside Apartments, Block C', 'हिलसाइड अपार्टमेंट्स, ब्लॉक सी', 'हिलसाईड अपार्टमेंट्स, ब्लॉक सी');
  String get distance3_2km => _t('3.2 km', '3.2 किमी', '3.2 किमी');
  String get nehaGupta => _t('Neha Gupta', 'नेहा गुप्ता', 'नेहा गुप्ता');
  String get activeJobs2 => _t('Active Jobs (2)', 'सक्रिय नौकरियां (2)', 'सक्रिय नोकऱ्या (2)');
  String get time0915AM => _t('09:15 AM', '09:15 AM', '09:15 AM');
  String get distance2_4km => _t('2.4 km', '2.4 किमी', '2.4 किमी');
  String get time0900AM => _t('09:00 AM', '09:00 AM', '09:00 AM');
  String get time1200PM => _t('12:00 PM', '12:00 PM', '12:00 PM');
  String get time021532 => _t('02:15:32', '02:15:32', '02:15:32');
  String get customerNote1 => _t('Customer requested to fix the water leakage in kitchen sink. Please bring necessary tools and materials.', 'ग्राहक ने रसोई के सिंक में पानी के रिसाव को ठीक करने का अनुरोध किया है। कृपया आवश्यक उपकरण और सामग्री लाएँ।', 'ग्राहकाने किचन सिंकमधील पाण्याची गळती दुरुस्त करण्याची विनंती केली आहे. कृपया आवश्यक साधने आणि साहित्य आणा.');
  String get workDetailsPreview1 => _t('pipe leak repair, inspection, testing', 'पाइप रिसाव मरम्मत, निरीक्षण, परीक्षण', 'पाईप गळती दुरुस्ती, तपासणी, चाचणी');
  String get time1020AM => _t('10:20 AM', '10:20 AM', '10:20 AM');
  String get drainBlockageRemoval => _t('Drain Blockage Removal', 'नाली की रुकावट हटाना', 'ड्रेन ब्लॉकेज काढणे');
  String get time1000AM => _t('10:00 AM', '10:00 AM', '10:00 AM');
  String get time1230PM => _t('12:30 PM', '12:30 PM', '12:30 PM');
  String get time010412 => _t('01:04:12', '01:04:12', '01:04:12');
  String get customerNote2 => _t('Drain is completely blocked in the bathroom. Please bring necessary tools.', 'बाथरूम में नाली पूरी तरह से जाम है। कृपया आवश्यक उपकरण लाएँ।', 'बाथरूममध्ये ड्रेन पूर्णपणे ब्लॉक झाला आहे. कृपया आवश्यक साधने आणा.');
  String get workDetailsPreview2 => _t('drain removal, pipe inspection', 'नाली हटाना, पाइप निरीक्षण', 'ड्रेन काढणे, पाईप तपासणी');
  String get completedJobs12 => _t('Completed Jobs (12)', 'पूरी हो चुकी नौकरियां (12)', 'पूर्ण झालेल्या नोकऱ्या (12)');
  String get date12Sep0430PM => _t('12 Sep 2025 • 04:30 PM', '12 सितंबर 2025 • 04:30 PM', '12 सप्टेंबर 2025 • 04:30 PM');
  String get duration2_5hrs => _t('2.5 hrs', '2.5 घंटे', '2.5 तास');
  String get paidUpi12Sep => _t('Paid via UPI - 12 Sep 2025, 06:10 PM', 'UPI के माध्यम से भुगतान किया गया - 12 सितंबर 2025, 06:10 PM', 'UPI द्वारे पैसे दिले - 12 सप्टेंबर 2025, 06:10 PM');
  String get date10Sep1120AM => _t('10 Sep 2025 • 11:20 AM', '10 सितंबर 2025 • 11:20 AM', '10 सप्टेंबर 2025 • 11:20 AM');
  String get rs500 => _t('₹500', '₹500', '₹500');
  String get rs350 => _t('₹350', '₹350', '₹350');
  String get paidUpi10Sep => _t('Paid via UPI - 10 Sep 2025, 01:45 PM', 'UPI के माध्यम से भुगतान किया गया - 10 सितंबर 2025, 01:45 PM', 'UPI द्वारे पैसे दिले - 10 सप्टेंबर 2025, 01:45 PM');
  String get date08Sep0910AM => _t('08 Sep 2025 • 09:10 AM', '08 सितंबर 2025 • 09:10 AM', '08 सप्टेंबर 2025 • 09:10 AM');
  String get waterTankCleaning => _t('Water Tank Cleaning & Repair', 'पानी की टंकी की सफाई और मरम्मत', 'पाण्याची टाकी साफ करणे आणि दुरुस्ती');
  String get rs700 => _t('₹700', '₹700', '₹700');
  String get duration3hrs => _t('3 hrs', '3 घंटे', '3 तास');
  String get rs200 => _t('₹200', '₹200', '₹200');
  String get paidCash08Sep => _t('Paid via Cash - 08 Sep 2025, 01:30 PM', 'नकद के माध्यम से भुगतान किया गया - 08 सितंबर 2025, 01:30 PM', 'रोख द्वारे पैसे दिले - 08 सप्टेंबर 2025, 01:30 PM');

  // --- Job Details Screen ---
  String get started1020AM => _t('Started · 10:20 AM', 'शुरू किया · 10:20 AM', 'सुरू केले · 10:20 AM');
  String get sunriseApartments302 => _t('Sunrise Apartments, Block B, Flat 302', 'सनराइज अपार्टमेंट्स, ब्लॉक बी, फ्लैट 302', 'सनराईज अपार्टमेंट्स, ब्लॉक बी, फ्लॅट 302');
  String get away1km => _t('1 km away', '1 किमी दूर', '1 किमी दूर');
  String get rating47Jobs32 => _t('4.7 (32 jobs)', '4.7 (32 नौकरियां)', '4.7 (32 नोकऱ्या)');
  String get time0100PM => _t('01:00 PM', '01:00 PM', '01:00 PM');
  String get install2CeilingFans => _t('Install 2 ceiling fans', '2 सीलिंग पंखे स्थापित करें', '2 सीलिंग पंखे बसवा');
  String get wiringAndSwitchBoard => _t('Wiring and switch board fixing', 'वायरिंग और स्विच बोर्ड फिक्सिंग', 'वायरिंग आणि स्विच बोर्ड फिक्सिंग');
  String get checkPowerSupply => _t('Check power supply and testing', 'बिजली आपूर्ति और परीक्षण की जाँच करें', 'वीज पुरवठा आणि चाचणी तपासा');
  String get customerNote3 => _t('Please use good quality material and ensure proper fitting. Customer is available at home.', 'कृपया अच्छी गुणवत्ता वाली सामग्री का उपयोग करें और उचित फिटिंग सुनिश्चित करें। ग्राहक घर पर उपलब्ध है।', 'कृपया चांगल्या प्रतीचे साहित्य वापरा आणि योग्य फिटिंगची खात्री करा. ग्राहक घरी उपलब्ध आहे.');
  String get phoneNumber1 => _t('+91 98765 43210', '+91 98765 43210', '+91 98765 43210');
  String get markAsCompletedButton => _t('Mark as Completed', 'पूरा हुआ चिह्नित करें', 'पूर्ण झाल्याचे चिन्हांकित करा');

  // --- Profile Screen ---
  String get rajeshKumar => _t('Rajesh Kumar', 'राजेश कुमार', 'राजेश कुमार');
  String get gw4409 => _t('#GW-4409', '#GW-4409', '#GW-4409');
  String get bandraTradesCoop => _t('Bandra Trades Co-op', 'बांद्रा ट्रेड्स को-ऑप', 'वांद्रे ट्रेड्स को-ऑप');
  String get verifiedMembershipLedger => _t('Verified membership ledger synced with Federation records.', 'फेडरेशन रिकॉर्ड के साथ समन्वयित सत्यापित सदस्यता बहीखाता।', 'फेडरेशन रेकॉर्डसह समक्रमित सत्यापित सदस्यता खातेवही.');
  String get agmNoticeDividend => _t('AGM Notice & Dividend update', 'एजीएम नोटिस और लाभांश अद्यतन', 'एजीएम सूचना आणि लाभांश अद्यतन');
  String get accidentCoverSociety => _t('Accident cover & Society relief', 'दुर्घटना कवर और सोसायटी राहत', 'अपघात संरक्षण आणि सोसायटी मदत');
  String get activePolicy => _t('Active Policy', 'सक्रिय नीति', 'सक्रिय धोरण');
  String get emergencySupportProtocols => _t('Emergency support & protocols', 'आपातकालीन सहायता और प्रोटोकॉल', 'आणीबाणी समर्थन आणि प्रोटोकॉल');
  String get sosActive => _t('SOS ACTIVE', 'एसओएस सक्रिय', 'एसओएस सक्रिय');
  String get trainingCertifications => _t('Training & Certifications', 'प्रशिक्षण और प्रमाणपत्र', 'प्रशिक्षण आणि प्रमाणपत्रे');
  String get level2PlumbingBadge => _t('Level 2 Plumbing Badge', 'लेवल 2 प्लंबिंग बैज', 'स्तर 2 प्लंबिंग बॅज');
  String get englishLang => _t('English', 'अंग्रेजी', 'इंग्रजी');
  String get notifications => _t('Notifications', 'सूचनाएं', 'सूचना');
  String get helpSupport => _t('Help & Support', 'मदद और समर्थन', 'मदत आणि समर्थन');
  String get logOut => _t('Log Out', 'लॉग आउट', 'लॉग आउट');
  String get workerAppVersion => _t('SERVICES Co-op Worker App • Version 2.4.1 (Build 4409)', 'सर्विसेज को-ऑप वर्कर ऐप • संस्करण 2.4.1 (बिल्ड 4409)', 'सर्व्हिसेस को-ऑप वर्कर ॲप • आवृत्ती 2.4.1 (बिल्ड 4409)');

  // --- Membership Screen ---
  String get activeMemberCaps => _t('ACTIVE MEMBER', 'सक्रिय सदस्य', 'सक्रिय सदस्य');
  String get coopFederation => _t('CO-OP FEDERATION', 'को-ऑप फेडरेशन', 'को-ऑप फेडरेशन');
  String get membershipVerifiedActive => _t('Your Cooperative Society membership is verified and active.', 'आपकी सहकारी समिति की सदस्यता सत्यापित और सक्रिय है।', 'तुमची सहकारी संस्था सदस्यता सत्यापित आणि सक्रिय आहे.');
  String get memberNameLabel => _t('MEMBER NAME', 'सदस्य का नाम', 'सदस्याचे नाव');
  String get membershipIdLabel => _t('MEMBERSHIP ID', 'सदस्यता आईडी', 'सदस्यता आयडी');
  String get membershipDetailsCaps => _t('MEMBERSHIP DETAILS', 'सदस्यता विवरण', 'सदस्यता तपशील');
  String get verifiedSocietyRecord => _t('Verified Society Record', 'सत्यापित सोसायटी रिकॉर्ड', 'सत्यापित सोसायटी रेकॉर्ड');
  String get workerNameLabel => _t('Worker Name', 'कार्यकर्ता का नाम', 'कामगाराचे नाव');
  String get membershipRegistrationId => _t('Membership / Registration ID', 'सदस्यता / पंजीकरण आईडी', 'सदस्यता / नोंदणी आयडी');
  String get membershipStatusLabel => _t('Membership Status', 'सदस्यता स्थिति', 'सदस्यता स्थिती');
  String get syncedFromLedger => _t('Synced directly from Bandra Trades Co-op membership ledger. Details cannot be edited from the worker app.', 'बांद्रा ट्रेड्स को-ऑप सदस्यता बहीखाता से सीधे समन्वयित। विवरण कार्यकर्ता ऐप से संपादित नहीं किए जा सकते।', 'वांद्रे ट्रेड्स को-ऑप सदस्यता खातेवहीमधून थेट समक्रमित. तपशील कामगार ॲपवरून संपादित केले जाऊ शकत नाहीत.');
  String get monthlyMembershipFeeCaps => _t('MONTHLY MEMBERSHIP FEE', 'मासिक सदस्यता शुल्क', 'मासिक सदस्यता शुल्क');
  String get affiliatedSocietyDues => _t('Affiliated Society Dues', 'संबद्ध सोसायटी बकाया', 'संबद्ध सोसायटी देयके');
  String get feePeriod => _t('FEE PERIOD', 'शुल्क अवधि', 'शुल्क कालावधी');
  String get october2024 => _t('October 2024', 'अक्टूबर 2024', 'ऑक्टोबर 2024');
  String get nextRenewalCaps => _t('NEXT RENEWAL', 'अगला नवीनीकरण', 'पुढील नूतनीकरण');
  String get nov1_2024 => _t('01 Nov 2024', '01 नवं 2024', '01 नोव्हें 2024');
  String get feePaidCurrentPeriod => _t('Membership Fee Paid for Current Period', 'वर्तमान अवधि के लिए भुगतान किया गया सदस्यता शुल्क', 'सध्याच्या कालावधीसाठी दिलेले सदस्यता शुल्क');
  String get coopSolidarityContribution => _t('Cooperative Solidarity Contribution', 'सहकारी एकजुटता योगदान', 'सहकारी एकता योगदान');
  String get feeSupportsWelfare => _t('Your membership fee is paid to your Cooperative Society and supports cooperative worker welfare and related member services.', 'आपका सदस्यता शुल्क आपकी सहकारी समिति को भुगतान किया जाता है और सहकारी कार्यकर्ता कल्याण और संबंधित सदस्य सेवाओं का समर्थन करता है।', 'तुमचे सदस्यता शुल्क तुमच्या सहकारी संस्थेला दिले जाते आणि सहकारी कामगार कल्याण आणि संबंधित सदस्य सेवांना समर्थन देते.');
  String get membershipPaymentHistory => _t('Membership Payment History', 'सदस्यता भुगतान इतिहास', 'सदस्यता देयक इतिहास');
  String get viewSocietyReceipts => _t('View society receipts and past ledger records', 'सोसायटी की रसीदें और पिछले बहीखाता रिकॉर्ड देखें', 'सोसायटीच्या पावत्या आणि मागील खातेवही रेकॉर्ड पहा');
  String get needFeeAssistance => _t('Need fee or ledger assistance? Contact your Society Secretary at', 'शुल्क या लेजर सहायता की आवश्यकता है? अपने सोसायटी सचिव से संपर्क करें', 'शुल्क किंवा खातेवही मदतीची आवश्यकता आहे? आपल्या सोसायटी सचिवांशी संपर्क साधा');
  String get bandraTradesCoopOffice => _t('Bandra Trades Co-op Office', 'बांद्रा ट्रेड्स को-ऑप कार्यालय', 'वांद्रे ट्रेड्स को-ऑप कार्यालय');

  // --- Membership Payments Screen ---
  String get membershipPaymentsTitle => _t('Membership\nPayments', 'सदस्यता\nभुगतान', 'सदस्यता\nदेयके');
  String get ledgerGw4409 => _t('Ledger #GW-\n4409', 'लेजर #GW-\n4409', 'खातेवही #GW-\n4409');
  String get affiliatedSocietyDuesCaps => _t('AFFILIATED SOCIETY DUES', 'संबद्ध सोसायटी बकाया', 'संबद्ध सोसायटी देयके');
  String get membershipFeeStatus => _t('Membership Fee Status', 'सदस्यता शुल्क स्थिति', 'सदस्यता शुल्क स्थिती');
  String get currentPeriod => _t('Current Period', 'वर्तमान अवधि', 'सध्याचा कालावधी');
  String get september2026 => _t('September 2026', 'सितंबर 2026', 'सप्टेंबर 2026');
  String get nextRenewal => _t('Next Renewal', 'अगला नवीनीकरण', 'पुढील नूतनीकरण');
  String get oct1_2026 => _t('01 Oct 2026', '01 अक्टू 2026', '01 ऑक्टो 2026');
  String get duesSettledDirectly => _t('Dues settled directly through Bandra Trades Co-op ledger.', 'बकाया बांद्रा ट्रेड्स को-ऑप लेजर के माध्यम से सीधे निपटाया गया।', 'वांद्रे ट्रेड्स को-ऑप खातेवही द्वारे देयके थेट निकाली काढली.');
  String get monthlyFeesSupport => _t('Monthly fees support member solidarity relief, group accident coverage, and guild trade administration.', 'मासिक शुल्क सदस्य एकजुटता राहत, समूह दुर्घटना कवरेज और गिल्ड व्यापार प्रशासन का समर्थन करते हैं।', 'मासिक शुल्क सदस्य एकता मदत, गट अपघात कव्हरेज आणि गिल्ड व्यापार प्रशासनास समर्थन देते.');
  String get paymentHistoryCaps => _t('PAYMENT HISTORY', 'भुगतान इतिहास', 'देयक इतिहास');
  String get sixRecords => _t('6 Records', '6 रिकॉर्ड', '6 रेकॉर्ड');
  String get societyLedgerSync => _t('Society Ledger Sync', 'सोसायटी लेजर सिंक', 'सोसायटी खातेवही सिंक');
  String get sep2_2026 => _t('02 Sep 2026', '02 सितं 2026', '02 सप्टें 2026');
  String get august2026 => _t('August 2026', 'अगस्त 2026', 'ऑगस्ट 2026');
  String get aug3_2026 => _t('03 Aug 2026', '03 अग 2026', '03 ऑग 2026');
  String get july2026 => _t('July 2026', 'जुलाई 2026', 'जुलै 2026');
  String get jul1_2026 => _t('01 Jul 2026', '01 जुला 2026', '01 जुलै 2026');
  String get june2026 => _t('June 2026', 'जून 2026', 'जून 2026');
  String get jun5_2026 => _t('05 Jun 2026', '05 जून 2026', '05 जून 2026');
  String get currentDuesUpToDate => _t('Current dues up to date', 'वर्तमान बकाया अद्यतनित', 'सध्याची देयके अद्ययावत');
  String get noPendingDues => _t('No Pending Dues', 'कोई लंबित बकाया नहीं', 'कोणतीही प्रलंबित देयके नाहीत');
  String get currentLabel => _t('Current', 'वर्तमान', 'सध्याचे');
  String get membershipFeeLabel => _t('Membership Fee', 'सदस्यता शुल्क', 'सदस्यता शुल्क');
  String paidOnDate(String date) => _t('Paid on $date', '$date को भुगतान किया गया', '$date रोजी दिले');

  // --- Application Status & Documents Screens ---
  String get applicationIdWB123456 => _t('Application ID: #WB123456', 'आवेदन आईडी: #WB123456', 'अर्ज आयडी: #WB123456');
  String get applicationApprovedCaps => _t('Application Approved', 'आवेदन स्वीकृत', 'अर्ज मंजूर');
  String get applicationApprovedDesc => _t('Your application has been approved successfully.', 'आपका आवेदन सफलतापूर्वक स्वीकृत कर लिया गया है।', 'तुमचा अर्ज यशस्वीरित्या मंजूर झाला आहे.');
  String get applicationSubmitted => _t('Application Submitted', 'आवेदन प्रस्तुत किया गया', 'अर्ज सादर केला');
  String get aug12_1030AM => _t('12 Aug 2025, 10:30 AM', '12 अगस्त 2025, 10:30 सुबह', '12 ऑगस्ट 2025, सकाळी 10:30');
  String get aug13_0215PM => _t('13 Aug 2025, 02:15 PM', '13 अगस्त 2025, 02:15 दोपहर', '13 ऑगस्ट 2025, दुपारी 02:15');
  String get aug15_0945AM => _t('15 Aug 2025, 09:45 AM', '15 अगस्त 2025, 09:45 सुबह', '15 ऑगस्ट 2025, सकाळी 09:45');
  
  String get schemeDocuments => _t('Scheme Documents', 'योजना दस्तावेज़', 'योजना कागदपत्रे');
  String get viewDownloadSchemeDocs => _t('View and download your scheme related documents', 'अपनी योजना से संबंधित दस्तावेज़ देखें और डाउनलोड करें', 'तुमच्या योजनेशी संबंधित कागदपत्रे पहा आणि डाउनलोड करा');
  String get applicationForm => _t('Application Form', 'आवेदन पत्र', 'अर्ज फॉर्म');
  String get pdf245kb => _t('PDF • 245 KB', 'पीडीएफ • 245 केबी', 'पीडीएफ • 245 केबी');
  String get approvalLetter => _t('Approval Letter', 'स्वीकृति पत्र', 'मंजुरी पत्र');
  String get pdf160kb => _t('PDF • 160 KB', 'पीडीएफ • 160 केबी', 'पीडीएफ • 160 केबी');
  String get idProof => _t('ID Proof', 'पहचान प्रमाण', 'ओळख पुरावा');
  String get img1_2mb => _t('IMG • 1.2 MB', 'आईएमजी • 1.2 एमबी', 'आयएमजी • 1.2 एमबी');
  String get bankAccountDetails => _t('Bank Account Details', 'बैंक खाता विवरण', 'बँक खाते तपशील');
  String get pdf98kb => _t('PDF • 98 KB', 'पीडीएफ • 98 केबी', 'पीडीएफ • 98 केबी');
  String get backToWelfare => _t('Back to Welfare', 'कल्याण पर वापस लौटें', 'कल्याणावर परत जा');
  String get download => _t('Download', 'डाउनलोड', 'डाउनलोड');

  // --- Worker Welfare Screen ---
  String get educationSupportDesc => _t("Support for your children's education", 'आपके बच्चों की शिक्षा के लिए समर्थन', 'तुमच्या मुलांच्या शिक्षणासाठी समर्थन');
  String get healthInsuranceUpTo5Lakh => _t('Health insurance up to ₹5 lakh', '₹5 लाख तक का स्वास्थ्य बीमा', '₹5 लाखांपर्यंतचा आरोग्य विमा');
  String get applicationWB123456 => _t('#WB123456', '#WB123456', '#WB123456');
  String get aug12_2025 => _t('12 Aug 2025', '12 अगस्त 2025', '12 ऑगस्ट 2025');
  String get applicationWB789012 => _t('#WB789012', '#WB789012', '#WB789012');
  String get aug5_2025 => _t('05 Aug 2025', '05 अगस्त 2025', '05 ऑगस्ट 2025');
  String get applicationWB345678 => _t('#WB345678', '#WB345678', '#WB345678');
  String get jul28_2025 => _t('28 Jul 2025', '28 जुलाई 2025', '28 जुलै 2025');
  String get allFilter => _t('All', 'सभी', 'सर्व');
  String applicationIdLabel(String id) => _t('Application ID: $id', 'आवेदन आईडी: $id', 'अर्ज आयडी: $id');
  String appliedOnLabel(String date) => _t('Applied on: $date', 'इस पर आवेदन किया: $date', 'रोजी अर्ज केला: $date');

  // --- Worker Active Service Screen ---
  String get estm => _t('Estm', 'अनुमान', 'अंदाज');

  // --- Worker Job Success Screen ---
  String get serviceLabel => _t('Service', 'सेवा', 'सेवा');
  String get dateLabel => _t('Date', 'तारीख', 'तारीख');
  String get paymentStatusUpdatedHere => _t('You will see the payment status updated here after the customer completes the final payment.', 'ग्राहक द्वारा अंतिम भुगतान पूरा करने के बाद आप यहां भुगतान स्थिति अपडेट देखेंगे।', 'ग्राहकाने अंतिम पेमेंट पूर्ण केल्यानंतर तुम्हाला येथे पेमेंट स्थिती अपडेट झालेली दिसेल.');
  String get pendingCompleted => _t('Pending / Completed', 'लंबित / पूर्ण', 'प्रलंबित / पूर्ण');
  String get beforeServicePhoto => _t('Before-service photo', 'सेवा से पहले की फोटो', 'सेवेपूर्वीचा फोटो');
  String get afterServicePhoto => _t('After-service photo', 'सेवा के बाद की फोटो', 'सेवेनंतरचा फोटो');
  String get viewMyJobs => _t('View My Jobs', 'मेरी नौकरियाँ देखें', 'माझ्या नोकऱ्या पहा');
  String get viewEarningsCard => _t('View Earnings', 'कमाई देखें', 'कमाई पहा');
  String get rateFollowsFederation => _t('Rate follows Federation-approved pricing', 'दर फेडरेशन द्वारा अनुमोदित मूल्य निर्धारण का पालन करता है', 'दर फेडरेशन-मंजूर किंमतीचे अनुसरण करते');

  // --- Worker Service Request Screen ---
  String get recd3mAgo => _t("Rec'd 3m ago", '3 मिनट पहले प्राप्त', '3 मिनिटांपूर्वी प्राप्त');
  String get expiresIn1141 => _t('Expires in 11:41', '11:41 में समाप्त', '11:41 मध्ये कालबाह्य');
  String get alreadyHaveActiveBooking => _t('You already have an active booking scheduled for ', 'आपके पास पहले से ही एक सक्रिय बुकिंग निर्धारित है ', 'तुमच्याकडे आधीच एक सक्रिय बुकिंग नियोजित आहे ');
  String get time10to1115 => _t('10:00 AM – 11:15 AM', 'सुबह 10:00 बजे - सुबह 11:15 बजे', 'सकाळी 10:00 ते सकाळी 11:15');
  String get booking7921Overlap => _t(' (Booking #7921 at Sector 12). Accepting this request may cause overlap or delay.', ' (सेक्टर 12 में बुकिंग #7921)। इस अनुरोध को स्वीकार करने से देरी हो सकती है।', ' (सेक्टर 12 मध्ये बुकिंग #7921). ही विनंती स्वीकारल्यास विलंब होऊ शकतो.');
  String get today1030AM => _t('Today, 10:30 AM', 'आज, सुबह 10:30 बजे', 'आज, सकाळी 10:30');
  String get kitchenTapLeaking => _t('“Kitchen tap is leaking constantly and water pressure is fluctuating. Needs urgent inspection and replacement if required.”', '“रसोई का नल लगातार लीक कर रहा है और पानी का दबाव कम-ज्यादा हो रहा है। तत्काल निरीक्षण और यदि आवश्यक हो तो बदलने की आवश्यकता है।”', '“स्वयंपाकघरातील नळ सतत गळत आहे आणि पाण्याचा दाब कमी-जास्त होत आहे. तातडीने तपासणी आणि आवश्यक असल्यास बदलण्याची आवश्यकता आहे.”');
  String get photo1 => _t('Photo (1)', 'फोटो (1)', 'फोटो (1)');
  String get about8Mins => _t('~8 mins', '~8 मिनट', '~8 मिनिटे');
  String get preAuthorized => _t('Pre-authorized', 'पूर्व-अधिकृत', 'पूर्व-अधिकृत');
  String get amitSharmaFeeText => _t('If you accept, Amit Sharma will immediately pay this ₹100 fee upfront through escrow to lock and confirm your shift.', 'यदि आप स्वीकार करते हैं, तो अमित शर्मा आपकी शिफ्ट की पुष्टि करने के लिए एस्क्रो के माध्यम से यह ₹100 शुल्क तुरंत अग्रिम भुगतान करेंगे।', 'तुम्ही स्वीकारल्यास, तुमची शिफ्ट निश्चित करण्यासाठी अमित शर्मा एस्क्रोद्वारे ही ₹100 फी त्वरित आगाऊ भरतील.');
  String get finalRepairQuotationNote => _t('The final repair quotation is calculated solely on-site using your cooperative standard rate card after your diagnostic assessment.', 'अंतिम मरम्मत उद्धरण की गणना आपके नैदानिक ​​मूल्यांकन के बाद आपके सहकारी मानक दर कार्ड का उपयोग करके पूरी तरह से साइट पर की जाती है।', 'तुमच्या निदान मूल्यमापनानंतर तुमच्या सहकारी मानक दर कार्डचा वापर करून अंतिम दुरुस्ती कोटेशन पूर्णपणे साइटवर मोजले जाते.');
  String get acceptingNotifiesCustomer => _t('Accepting notifies customer to pay ₹100 fee to confirm shift.', 'स्वीकार करने से ग्राहक को शिफ्ट की पुष्टि करने के लिए ₹100 शुल्क का भुगतान करने के लिए सूचित किया जाता है।', 'स्वीकारल्यास ग्राहकाला शिफ्ट निश्चित करण्यासाठी ₹100 फी भरण्याची सूचना दिली जाते.');

  // --- Worker Home Screen ---
  String get rameshNameWave => _t('Ramesh 👋', 'रमेश 👋', 'रमेश 👋');
  String get shiftTime0918 => _t('09:00 - 18:00', '09:00 - 18:00', '09:00 - 18:00');
  String get rupees1840 => _t('₹1,840', '₹1,840', '₹1,840');
  String get rupeesEllipsis => _t('₹ ···', '₹ ···', '₹ ···');
  String get greenwoodHeightsFlat402 => _t('Greenwood Heights, Flat 402', 'ग्रीनवुड हाइट्स, फ्लैट 402', 'ग्रीनवुड हाइट्स, फ्लॅट 402');
  String get electricalRepairToday => _t('Electrical Repair  ·  Today, 02:00 PM', 'इलेक्ट्रिकल रिपेयर  ·  आज, दोपहर 02:00 बजे', 'इलेक्ट्रिकल दुरुस्ती  ·  आज, दुपारी 02:00');
  String get pipeLeakRepair => _t('Pipe Leak Repair', 'पाइप लीक रिपेयर', 'पाईप लीक दुरुस्ती');
  String get distance1_8km => _t('1.8 km', '1.8 किमी', '1.8 किमी');
  String get tapReplacementPipeInspection => _t('Tap Replacement & Pipe Inspection', 'नल रिप्लेसमेंट और पाइप इंस्पेक्शन', 'नळ बदलणे आणि पाईप तपासणी');
  String get today0200PM => _t('Today, 02:00 PM', 'आज, दोपहर 02:00 बजे', 'आज, दुपारी 02:00');

  // --- Remaining Files ---
  String get rating4_9 => _t('4.9', '4.9', '4.9');
  String get rupees490 => _t('₹490.00', '₹490.00', '₹490.00');
  String get rating3_5 => _t('3.5', '3.5', '3.5');
  String get time1028AM => _t('10:28 AM', 'सुबह 10:28 बजे', 'सकाळी 10:28');
  
  // Earnings Screen
  String get rupees825 => _t('₹825', '₹825', '₹825');
  String get oneK => _t('1k', '1k', '1k');
  String get twoK => _t('2k', '2k', '2k');
  String get threeK => _t('3k', '3k', '3k');
  String get fourK => _t('4k', '4k', '4k');
  String get sixK => _t('6k', '6k', '6k');
  String get twentyTwo => _t('22', '22', '22');

  // Emergency Request Screen
  String get requestAccepted => _t('Request Accepted!', 'अनुरोध स्वीकार किया गया!', 'विनंती स्वीकारली!');
  String get goToNavigation => _t('Go to Navigation', 'नेविगेशन पर जाएं', 'नेव्हिगेशनवर जा');
  String get urgentServiceNeeded => _t('Urgent service needed', 'तत्काल सेवा की आवश्यकता है', 'तातडीची सेवा आवश्यक आहे');
  String get highPriority => _t('High Priority', 'उच्च प्राथमिकता', 'उच्च प्राथमिकता');
  String get justNow => _t('Just now', 'अभी-अभी', 'आत्ताच');
  String get autoDeclineIn => _t('Auto-decline in', 'स्वतः अस्वीकार', 'स्वयं-नकार');
  String get rohitSharma => _t('Rohit Sharma', 'रोहित शर्मा', 'रोहित शर्मा');
  String get rating4_5 => _t('(4.5)', '(4.5)', '(4.5)');
  String get phoneNumberLabel => _t('Phone Number', 'फ़ोन नंबर', 'फोन नंबर');
  String get phoneDummy => _t('+91 98765 43210', '+91 98765 43210', '+91 98765 43210');
  String get customerLocation => _t('Customer Location', 'ग्राहक का स्थान', 'ग्राहकाचे स्थान');
  String get cityHospital => _t('City Hospital', 'सिटी अस्पताल', 'सिटी हॉस्पिटल');
  String get greenwoodHeightsOnly => _t('Greenwood Heights', 'ग्रीनवुड हाइट्स', 'ग्रीनवुड हाइट्स');
  String get sector12 => _t('Sector 12', 'सेक्टर 12', 'सेक्टर 12');
  String get google => _t('Google', 'गूगल', 'गूगल');
  String get quickMessage => _t('Quick message', 'त्वरित संदेश', 'त्वरित संदेश');
  String get carryFullToolkit => _t('Carry full toolkit', 'पूरी टूलकिट साथ रखें', 'संपूर्ण टूलकिट सोबत ठेवा');
  String get emergencyJobsRequire => _t('Emergency jobs require immediate readiness. Bring all essential tools.', 'आपातकालीन कार्यों के लिए तत्काल तैयारी की आवश्यकता होती है। सभी आवश्यक उपकरण लाएं।', 'आणीबाणीच्या नोकऱ्यांसाठी त्वरित तयारी आवश्यक आहे. सर्व आवश्यक साधने आणा.');

  // Enroute Screen
  String get coopLiveRoute => _t('Cooperative Worker Guild Live Route', 'सहकारी श्रमिक गिल्ड लाइव रूट', 'सहकारी कामगार गिल्ड लाईव्ह मार्ग');
  String get youAreOnTheWay => _t("You're On The Way", 'आप रास्ते में हैं', 'तुम्ही वाटेत आहात');
  String get customerNotified => _t('Customer Amit Sharma has been notified that you are traveling to the location.', 'ग्राहक अमित शर्मा को सूचित कर दिया गया है कि आप स्थान पर यात्रा कर रहे हैं।', 'ग्राहक अमित शर्मा यांना तुम्ही त्या ठिकाणी प्रवास करत असल्याची माहिती देण्यात आली आहे.');
  String get estArrival8mins => _t('Est. arrival: 8 mins • 2.4 km', 'अनुमानित आगमन: 8 मिनट • 2.4 किमी', 'अंदाजे आगमन: 8 मिनिटे • 2.4 किमी');
  String get eta1022AM => _t('ETA 10:22 AM (~8 mins)', 'ईटीए 10:22 पूर्वाह्न (~8 मिनट)', 'ईटीए सकाळी 10:22 (~8 मिनिटे)');
  String get sataraCoopHub => _t('Satara Co-op Hub', 'सतारा को-ऑप हब', 'सातारा को-ऑप हब');
  String get greenwoodHtsF402 => _t('Greenwood Hts F-402', 'ग्रीनवुड हाइट्स एफ-402', 'ग्रीनवुड हायट्स एफ-402');
  String get googleMaps => _t('Google Maps', 'गूगल मैप्स', 'गुगल मॅप्स');
  String get emergencyPipeLeak => _t('Emergency pipe leak repair', 'आपातकालीन पाइप लीक मरम्मत', 'आणीबाणी पाईप लीक दुरुस्ती');
  String get verifiedResidentCustomer => _t('Verified Resident Customer', 'सत्यापित निवासी ग्राहक', 'सत्यापित निवासी ग्राहक');
  String get arrivalWindow => _t('ARRIVAL WINDOW', 'आगमन विंडो', 'आगमन विंडो');
  String get in16Mins => _t('(In 16 mins)', '(16 मिनट में)', '(16 मिनिटांत)');
  String get centralSataraLandmark => _t('Central Satara, Landmark: Near Apex Hospital', 'मध्य सतारा, लैंडमार्क: एपेक्स अस्पताल के पास', 'मध्य सातारा, लँडमार्क: एपेक्स हॉस्पिटल जवळ');
  String get gateCode402 => _t('Gate Code: #402', 'गेट कोड: #402', 'गेट कोड: #402');
  String get fourthFlrLift => _t('4th Flr via Lift', 'लिफ्ट से चौथी मंजिल', 'लिफ्टद्वारे चौथा मजला');
  String get visitingFee100Paid => _t('Visiting Fee: ₹100 Paid', 'विजिटिंग शुल्क: ₹100 का भुगतान किया गया', 'भेट देण्याची फी: ₹100 भरले');
  String get escrowed => _t('Escrowed', 'एस्क्रो किया गया', 'एस्क्रो केले');
  String get coopJobLifecycle => _t('Cooperative Job Lifecycle', 'सहकारी नौकरी जीवनचक्र', 'सहकारी नोकरी जीवनचक्र');
  String get step3of8 => _t('Step 3 of 8', '8 में से चरण 3', '8 पैकी 3 री पायरी');
  String get rupees100Paid => _t('₹100 Paid', '₹100 का भुगतान किया गया', '₹100 भरले');
  String get iveArrived => _t("I've Arrived", 'मैं पहुंच गया हूँ', 'मी पोहोचलो आहे');
  String get tapWhenReach => _t('Tap this when you reach Greenwood Heights to notify Amit and unlock the inspection checklist.', 'अमित को सूचित करने और निरीक्षण चेकलिस्ट को अनलॉक करने के लिए ग्रीनवुड हाइट्स पहुंचने पर इसे टैप करें।', 'अमितला सूचित करण्यासाठी आणि तपासणी चेकलिस्ट अनलॉक करण्यासाठी तुम्ही ग्रीनवुड हाइट्सवर पोहोचता तेव्हा हे टॅप करा.');

  // Estimate Screen
  String get plRep204 => _t('#PL-REP-204', '#PL-REP-204', '#PL-REP-204');
  String get coopVerified => _t('Co-op Verified', 'को-ऑप सत्यापित', 'को-ऑप सत्यापित');

  // Job success
  String get rupees390 => _t('₹390.00', '₹390.00', '₹390.00');
  String get rupees0 => _t('₹0.00', '₹0.00', '₹0.00');
  String get rupees100 => _t('₹100.00', '₹100.00', '₹100.00');

  // Reschedule
  String get rescheduleNote => _t('Note: Submitting this will notify the customer. Once they accept the new time, they will be prompted to pay ₹100 visiting charges to confirm your booking.', 'नोट: इसे सबमिट करने से ग्राहक को सूचित कर दिया जाएगा। एक बार जब वे नया समय स्वीकार कर लेते हैं, तो उन्हें आपकी बुकिंग की पुष्टि करने के लिए ₹100 विज़िटिंग शुल्क का भुगतान करने के लिए कहा जाएगा।', 'नोंद: हे सबमिट केल्याने ग्राहकाला सूचित केले जाईल. त्यांनी नवीन वेळ स्वीकारल्यानंतर, त्यांना तुमचे बुकिंग निश्चित करण्यासाठी ₹100 भेट देण्याची फी भरण्यास सांगितले जाईल.');

  // Service request
  String get coopDispatch8492 => _t('Co-op Dispatch #8492', 'को-ऑप डिस्पैच #8492', 'को-ऑप डिस्पॅच #8492');
  String get acRepairServicing => _t('AC Repair & Servicing', 'एसी मरम्मत और सर्विसिंग', 'एसी दुरुस्ती और सर्विसिंग');
  String get sr4092 => _t('SR-4092', 'SR-4092', 'SR-4092');

  // Transaction Details
  String get may20_1030 => _t('20 May 2025, 10:30 AM', '20 मई 2025, सुबह 10:30 बजे', '20 मे 2025, सकाळी 10:30');
  String get jobIdReq => _t('Job ID: #REQ-250520-00123', 'जॉब आईडी: #REQ-250520-00123', 'जॉब आयडी: #REQ-250520-00123');
  String get visits2at600 => _t('2 verified visits @ ₹600 each', '2 सत्यापित विज़िट @ ₹600 प्रत्येक', '2 सत्यापित भेटी @ ₹600 प्रत्येक');
  String get rupees1200 => _t('₹1,200', '₹1,200', '₹1,200');
  String get visits2at150 => _t('2 visits @ ₹150 each', '2 विज़िट @ ₹150 प्रत्येक', '2 भेटी @ ₹150 प्रत्येक');
  String get rupees300 => _t('₹300', '₹300', '₹300');
  String get rupees1500 => _t('₹1,500', '₹1,500', '₹1,500');
  String get may20_0345 => _t('20 May 2025, 03:45 PM', '20 मई 2025, शाम 03:45 बजे', '20 मे 2025, दुपारी 03:45');
  String get refTxn456721 => _t('Ref. #TXN456721', 'संदर्भ #TXN456721', 'संदर्भ #TXN456721');
  String get amountCreditedDesc => _t('Amount will be credited to your bank account within 1-2 business days.', 'राशि 1-2 व्यावसायिक दिनों के भीतर आपके बैंक खाते में जमा कर दी जाएगी।', 'रक्कम 1-2 व्यावसायिक दिवसांत तुमच्या बँक खात्यात जमा केली जाईल.');

  // Scheme Details
  String get requestForwardedDesc => _t('Your request has been forwarded to the cooperative office. An administrator will process your application shortly.', 'आपका अनुरोध सहकारी कार्यालय को भेज दिया गया है। एक प्रशासक शीघ्र ही आपके आवेदन पर कार्रवाई करेगा।', 'तुमची विनंती सहकारी कार्यालयाकडे पाठवली आहे. प्रशासक लवकरच तुमच्या अर्जावर प्रक्रिया करेल.');
  String get providesHealthInsuranceDesc => _t('Provides health insurance coverage of up to ₹5 lakh per family per year for secondary and tertiary hospitalization.', 'माध्यमिक और तृतीयक अस्पताल में भर्ती होने के लिए प्रति वर्ष प्रति परिवार ₹5 लाख तक का स्वास्थ्य बीमा कवरेज प्रदान करता है।', 'माध्यमिक आणि तृतीयक रुग्णालयात दाखल करण्यासाठी प्रति वर्ष प्रति कुटुंब ₹5 लाखांपर्यंतचे आरोग्य विमा संरक्षण प्रदान करते.');
  String get upTo5Lakh => _t('Up to ₹5,00,000', '₹5,00,000 तक', '₹5,00,000 पर्यंत');
  String get allFamilyMembers => _t('All family members', 'सभी परिवार के सदस्य', 'सर्व कुटुंबातील सदस्य');
  String get networkHospitals => _t('Network hospitals', 'नेटवर्क अस्पताल', 'नेटवर्क रुग्णालये');

  // Welfare Profile
  String get workerWelfareProfile => _t('Worker Welfare Profile', 'श्रमिक कल्याण प्रोफ़ाइल', 'कामगार कल्याण प्रोफाइल');
  String get nameLabel => _t('Name', 'नाम', 'नाव');
  String get rameshKumar => _t('Ramesh Kumar', 'रमेश कुमार', 'रमेश कुमार');
  String get cooperativeLabel => _t('Cooperative', 'सहकारी', 'सहकारी');
  String get delhiTradesCoop => _t('Delhi Trades Co-op', 'दिल्ली ट्रेड्स को-ऑप', 'दिल्ली ट्रेड्स को-ऑप');
  String get jan12_2025 => _t('12 Jan 2025', '12 जनवरी 2025', '12 जाने 2025');
  String get updateProfile => _t('Update Profile', 'प्रोफ़ाइल अपडेट करें', 'प्रोफाइल अपडेट करा');
  
  String autoDeclineSec(int sec) => _t('$sec sec', '$sec सेकंड', '$sec सेकंद');
  String durationWeeks(String weeks) => _t('Duration: $weeks weeks', 'अवधि: $weeks सप्ताह', 'कालावधी: $weeks आठवडे');
  String durationWeek(String weeks) => _t('Duration: $weeks week', 'अवधि: $weeks सप्ताह', 'कालावधी: $weeks आठवडा');
  String hourlyRateBoost(String boost) => _t('+$boost hourly rate', '+$boost प्रति घंटे की दर', '+$boost प्रति तास दर');
  String get greenEnergyTitle => _t('Green Energy Systems', 'हरित ऊर्जा प्रणाली', 'हरित ऊर्जा प्रणाली');
  String get greenEnergyDesc => _t('Solar installation and maintenance', 'सौर स्थापना और रखरखाव', 'सौर स्थापना आणि देखभाल');
  String get premiumGuildAccess => _t('Premium Guild Access', 'प्रीमियम गिल्ड एक्सेस', 'प्रीमियम गिल्ड प्रवेश');
  String get advancedElectricalTitle => _t('Advanced Electrical', 'उन्नत विद्युत', 'प्रगत विद्युत');
  String get advancedElectricalDesc => _t('Commercial wiring and safety', 'वाणिज्यिक वायरिंग और सुरक्षा', 'व्यावसायिक वायरिंग आणि सुरक्षा');
  String get enroll => _t('Enroll', 'नामांकन करें', 'नोंदणी करा');
  String get uploadCertificate => _t('Upload Certificate', 'प्रमाणपत्र अपलोड करें', 'प्रमाणपत्र अपलोड करा');
  String issueDate(String date) => _t('Issue Date: $date', 'जारी करने की तिथि: $date', 'जारी केल्याची तारीख: $date');
  String get addNewCertificate => _t('Add New Certificate', 'नया प्रमाणपत्र जोड़ें', 'नवीन प्रमाणपत्र जोडा');
  String get advancedPlumbing => _t('Advanced Plumbing', 'उन्नत प्लंबिंग', 'प्रगत प्लंबिंग');
  String instructorNextClass(String inst, String date) => _t('Instructor: $inst • Next class: $date', 'प्रशिक्षक: $inst • अगली कक्षा: $date', 'प्रशिक्षक: $inst • पुढचा वर्ग: $date');
  String get customerService101 => _t('Customer Service 101', 'ग्राहक सेवा 101', 'ग्राहक सेवा 101');
  String sessionsCompleted(int completed, int total) => _t('$completed/$total Sessions Completed', '$completed/$total सत्र पूरे हुए', '$completed/$total सत्र पूर्ण झाले');
  String get myCertifications => _t('My Certifications', 'मेरे प्रमाणपत्र', 'माझी प्रमाणपत्रे');
  String get ongoingWorkshops => _t('Ongoing Workshops', 'चल रही कार्यशालाएँ', 'सुरू असलेल्या कार्यशाळा');
  String get recommendedTraining => _t('Recommended Training', 'अनुशंसित प्रशिक्षण', 'शिफारस केलेले प्रशिक्षण');
  String get safetyStandards2026 => _t('Safety Standards 2026', 'सुरक्षा मानक 2026', 'सुरक्षा मानके 2026');
  String get selectFile => _t('Select File', 'फ़ाइल चुनें', 'फाइल निवडा');
  String get trainingCertificationsTitle => _t('Training & Certifications', 'प्रशिक्षण और प्रमाणपत्र', 'प्रशिक्षण आणि प्रमाणपत्रे');
  String get smartHomeDevicesTitle => _t('Smart Home Devices', 'स्मार्ट होम उपकरण', 'स्मार्ट होम डिव्हाइसेस');
  String get smartHomeDevicesDesc => _t('Installation and troubleshooting', 'स्थापना और समस्या निवारण', 'स्थापना आणि समस्यानिवारण');
  String get progress100toint => _t('100% Progress', '100% प्रगति', '100% प्रगती');

  /// Helper: returns [en], [hi] or [mr] based on current lang
  String _t(String en, String hi, String mr) {
    switch (lang) {
      case 'hi': return hi;
      case 'mr': return mr;
      default:   return en;
    }
  }
}
