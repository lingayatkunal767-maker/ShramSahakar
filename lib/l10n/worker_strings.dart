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
  String get todaysSummary     => _t("Today\'s Summary", 'आज का सारांश',   'आजचा सारांश');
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
  String get arrived           => _t("I\'ve Arrived",  'मैं पहुँच गया',  'मी पोहोचलो');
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

  /// Helper: returns [en], [hi] or [mr] based on current lang
  String _t(String en, String hi, String mr) {
    switch (lang) {
      case 'hi': return hi;
      case 'mr': return mr;
      default:   return en;
    }
  }
}
