class AuthStrings {
  final String languageCode;

  AuthStrings(this.languageCode);

  static AuthStrings of(String lang) {
    return AuthStrings(lang);
  }

  // Common
  String get continueText => languageCode == 'hi' ? 'जारी रखें' : (languageCode == 'mr' ? 'पुढे जा' : 'Continue');
  String get verifyAndLogin => languageCode == 'hi' ? 'सत्यापित करें और लॉग इन करें' : (languageCode == 'mr' ? 'पडताळणी करा आणि लॉग इन करा' : 'Verify & Login');

  // Welcome Screen
  String get trustedServices => languageCode == 'hi' ? 'विश्वसनीय सेवाएँ।\nमजबूत समुदाय।' : (languageCode == 'mr' ? 'विश्वसनीय सेवा।\nमजबूत समाज.' : 'Trusted Services.\nStronger Communities.');
  String get getStarted => languageCode == 'hi' ? 'शुरू करें' : (languageCode == 'mr' ? 'सुरू करा' : 'Get Started');
  String get welcomeTitle => languageCode == 'hi' ? 'सहकारी नेटवर्क में आपका स्वागत है' : (languageCode == 'mr' ? 'सहकारी नेटवर्कमध्ये आपले स्वागत आहे' : 'Welcome to the Cooperative Network');
  String get welcomeSubtitle => languageCode == 'hi' ? 'सत्यापित पेशेवरों से जुड़ें और अपने घरेलू और सामुदायिक कार्यों को आसानी से पूरा करें।' : (languageCode == 'mr' ? 'पडताळणी केलेल्या व्यावसायिकांशी कनेक्ट व्हा आणि तुमची घरगुती आणि सामुदायिक कामे सहजतेने पूर्ण करा.' : 'Connect with verified workers and\nget your household & community\nservices done with ease.');
  String get joinAsCustomer => languageCode == 'hi' ? 'ग्राहक के रूप में जुड़ें' : (languageCode == 'mr' ? 'ग्राहक म्हणून सामील व्हा' : 'Join as Customer');
  String get joinAsCustomerSub => languageCode == 'hi' ? 'सत्यापित पेशेवरों को नियुक्त करें' : (languageCode == 'mr' ? 'पडताळणी केलेले व्यावसायिक नियुक्त करा' : 'Hire verified professionals');
  String get joinAsWorker => languageCode == 'hi' ? 'कार्यकर्ता के रूप में जुड़ें' : (languageCode == 'mr' ? 'कामगार म्हणून सामील व्हा' : 'Join as Worker');
  String get joinAsWorkerSub => languageCode == 'hi' ? 'सुरक्षित नौकरियाँ खोजें और कमाएँ' : (languageCode == 'mr' ? 'सुरक्षित नोकऱ्या शोधा आणि कमवा' : 'Find secure jobs & earn');

  // Login Screen (Customer)
  String get dontHaveAccount => languageCode == 'hi' ? 'खाता नहीं है? ' : (languageCode == 'mr' ? 'खाते नाही? ' : 'Don\'t have an account? ');
  String get signUp => languageCode == 'hi' ? 'साइन अप करें' : (languageCode == 'mr' ? 'साइन अप करा' : 'Sign up');
  String get welcomeBack => languageCode == 'hi' ? 'वापसी पर स्वागत है!' : (languageCode == 'mr' ? 'परत आल्याबद्दल स्वागत आहे!' : 'Welcome Back!');
  String get loginToAccount => languageCode == 'hi' ? 'जारी रखने के लिए अपने खाते में लॉग इन करें' : (languageCode == 'mr' ? 'पुढे जाण्यासाठी तुमच्या खात्यात लॉग इन करा' : 'Login to your account to continue');
  String get mobileNumber => languageCode == 'hi' ? 'मोबाइल नंबर' : (languageCode == 'mr' ? 'मोबाईल क्रमांक' : 'Mobile Number');
  String get password => languageCode == 'hi' ? 'पासवर्ड' : (languageCode == 'mr' ? 'पासवर्ड' : 'Password');
  String get forgotPassword => languageCode == 'hi' ? 'पासवर्ड भूल गए?' : (languageCode == 'mr' ? 'पासवर्ड विसरलात?' : 'Forgot Password?');
  String get login => languageCode == 'hi' ? 'लॉग इन' : (languageCode == 'mr' ? 'लॉग इन करा' : 'Login');
  String get orLoginWith => languageCode == 'hi' ? 'या इसके साथ लॉग इन करें' : (languageCode == 'mr' ? 'किंवा यासह लॉग इन करा' : 'Or login with');
  String get google => languageCode == 'hi' ? 'गूगल' : (languageCode == 'mr' ? 'गुगल' : 'Google');
  String get facebook => languageCode == 'hi' ? 'फेसबुक' : (languageCode == 'mr' ? 'फेसबुक' : 'Facebook');
  String get demoLogin => languageCode == 'hi' ? 'डेमो लॉग इन (प्रमाणीकरण छोड़ें)' : (languageCode == 'mr' ? 'डेमो लॉग इन (प्रमाणीकरण वगळा)' : 'Demo Login (Skip Auth)');
  
  String get enterMobileNumber => languageCode == 'hi' ? 'अपना मोबाइल नंबर दर्ज करें' : (languageCode == 'mr' ? 'तुमचा मोबाईल क्रमांक प्रविष्ट करा' : 'Enter your mobile number');
  String get enterPassword => languageCode == 'hi' ? 'पासवर्ड दर्ज करें' : (languageCode == 'mr' ? 'पासवर्ड प्रविष्ट करा' : 'Enter password');
  String get pleaseEnterMobileAndPassword => languageCode == 'hi' ? 'कृपया मोबाइल नंबर और पासवर्ड दर्ज करें' : (languageCode == 'mr' ? 'कृपया मोबाईल क्रमांक आणि पासवर्ड प्रविष्ट करा' : 'Please enter mobile number and password');
  
  // Login Screen (Worker)
  String get workerWelcomeBack => languageCode == 'hi' ? 'वापसी पर स्वागत है' : (languageCode == 'mr' ? 'परत आल्याबद्दल स्वागत आहे' : 'Welcome Back');
  String get loginToWorkerAccount => languageCode == 'hi' ? 'अपने कार्यकर्ता खाते में लॉग इन करें' : (languageCode == 'mr' ? 'तुमच्या कामगार खात्यात लॉग इन करा' : 'Login to your Worker Account');
  String get services => languageCode == 'hi' ? 'सेवाएँ' : (languageCode == 'mr' ? 'सेवा' : 'SERVICES');
  String get worker => languageCode == 'hi' ? 'कार्यकर्ता' : (languageCode == 'mr' ? 'कामगार' : 'WORKER');
  String get cooperativeWorkerGuild => languageCode == 'hi' ? 'सहकारी कार्यकर्ता गिल्ड' : (languageCode == 'mr' ? 'सहकारी कामगार गिल्ड' : 'Cooperative Worker Guild');
  String get societyApprovedOnly => languageCode == 'hi' ? 'केवल सोसायटी-अनुमोदित खाते' : (languageCode == 'mr' ? 'फक्त सोसायटी-मंजूर खाती' : 'Society-Approved Accounts Only');
  String get registeredMobileNumber => languageCode == 'hi' ? 'पंजीकृत मोबाइल नंबर' : (languageCode == 'mr' ? 'नोंदणीकृत मोबाईल क्रमांक' : 'REGISTERED MOBILE NUMBER');
  String get verifiedId => languageCode == 'hi' ? 'सत्यापित आईडी' : (languageCode == 'mr' ? 'पडताळलेला आयडी' : 'Verified ID');
  String get enterRegisteredMobile => languageCode == 'hi' ? 'पंजीकृत मोबाइल\nनंबर दर्ज करें' : (languageCode == 'mr' ? 'नोंदणीकृत मोबाईल\nक्रमांक प्रविष्ट करा' : 'Enter registered mobile\nnumber');
  String get useRegisteredMobile => languageCode == 'hi' ? 'अपनी सहकारी समिति के साथ पंजीकृत मोबाइल नंबर का उपयोग करें।' : (languageCode == 'mr' ? 'तुमच्या सहकारी सोसायटीत नोंदणी केलेला मोबाईल क्रमांक वापरा.' : 'Use the mobile number registered with your Cooperative Society.');
  String get otpSentToVerify => languageCode == 'hi' ? 'आपकी पहचान सत्यापित करने के लिए एक ओटीपी भेजा जाएगा।' : (languageCode == 'mr' ? 'तुमची ओळख पडताळण्यासाठी ओटीपी पाठवला जाईल.' : 'An OTP will be sent to verify your identity.');
  String get accountProtected => languageCode == 'hi' ? 'आपका खाता ओटीपी सत्यापन से सुरक्षित है।' : (languageCode == 'mr' ? 'तुमचे खाते ओटीपी पडताळणीने सुरक्षित आहे.' : 'Your account is protected with OTP verification.');
  String get createOne => languageCode == 'hi' ? 'खाता बनाएँ' : (languageCode == 'mr' ? 'खाते तयार करा' : 'Create one');
  String get enterValid10Digit => languageCode == 'hi' ? 'कृपया एक वैध 10 अंकों का मोबाइल नंबर दर्ज करें' : (languageCode == 'mr' ? 'कृपया वैध १० अंकी मोबाईल क्रमांक प्रविष्ट करा' : 'Please enter a valid 10-digit mobile number');
  
  // Worker Registration
  String get servicePro => languageCode == 'hi' ? 'सेवा प्रो' : (languageCode == 'mr' ? 'सेवा प्रो' : 'SERVICE PRO');
  String get verifyYourMembership => languageCode == 'hi' ? 'अपनी सदस्यता सत्यापित करें' : (languageCode == 'mr' ? 'तुमची सदस्यता सत्यापित करा' : 'Verify Your Membership');
  String get enterExistingMembership => languageCode == 'hi' ? 'अपना कार्यकर्ता खाता बनाने के लिए अपना मौजूदा सहकारी समिति सदस्यता विवरण दर्ज करें।' : (languageCode == 'mr' ? 'तुमचे कामगार खाते तयार करण्यासाठी तुमचे विद्यमान सहकारी सोसायटी सदस्यता तपशील प्रविष्ट करा.' : 'Enter your existing Cooperative Society membership details to create your worker account.');
  String get membershipDetails => languageCode == 'hi' ? 'सदस्यता विवरण' : (languageCode == 'mr' ? 'सदस्यता तपशील' : 'MEMBERSHIP DETAILS');
  String get officialLedger => languageCode == 'hi' ? 'आधिकारिक खाता-बही' : (languageCode == 'mr' ? 'अधिकृत लेजर' : 'OFFICIAL LEDGER');
  String get membershipId => languageCode == 'hi' ? 'सदस्यता / पंजीकरण आईडी ' : (languageCode == 'mr' ? 'सदस्यता / नोंदणी आयडी ' : 'Membership / Registration ID ');
  String get cooperativeSociety => languageCode == 'hi' ? 'सहकारी समिति ' : (languageCode == 'mr' ? 'सहकारी संस्था ' : 'Cooperative Society ');
  String get membershipMatched => languageCode == 'hi' ? 'आपकी सदस्यता की स्थिति आधिकारिक सहकारी रजिस्ट्री डेटाबेस के साथ सीधे मेल खाएगी।' : (languageCode == 'mr' ? 'तुमची सदस्यता स्थिती थेट अधिकृत सहकारी नोंदणी डेटाबेसशी जुळवली जाईल.' : 'Your membership status will be directly matched with official Cooperative Registry databases.');
  String get verifyMembership => languageCode == 'hi' ? 'सदस्यता सत्यापित करें' : (languageCode == 'mr' ? 'सदस्यता सत्यापित करा' : 'Verify Membership');
  String get needHelpMembershipId => languageCode == 'hi' ? 'क्या आपकी सदस्यता आईडी के लिए सहायता चाहिए?' : (languageCode == 'mr' ? 'तुमच्या सदस्यता आयडीबद्दल मदत हवी आहे का?' : 'Need help with your Membership ID?');
  String get useMobileNumberRegistered => languageCode == 'hi' ? 'अपनी सहकारी सोसायटी के साथ पंजीकृत मोबाइल नंबर का उपयोग करें।' : (languageCode == 'mr' ? 'तुमच्या सहकारी सोसायटीत नोंदणीकृत मोबाईल क्रमांकाचा वापर करा.' : 'Use the mobile number registered with your Cooperative Society.');
  String get otpWillBeSent => languageCode == 'hi' ? 'आपकी पहचान सत्यापित करने के लिए एक ओटीपी भेजा जाएगा।' : (languageCode == 'mr' ? 'तुमची ओळख पडताळण्यासाठी एक ओटीपी पाठवला जाईल.' : 'An OTP will be sent to verify your identity.');

  // Role Selection
  String get chooseYourRole => languageCode == 'hi' ? 'अपनी भूमिका चुनें' : (languageCode == 'mr' ? 'तुमची भूमिका निवडा' : 'Choose Your Role');
  String get howWouldYouLike => languageCode == 'hi' ? 'आप मंच का उपयोग कैसे करना चाहेंगे?' : (languageCode == 'mr' ? 'तुम्ही प्लॅटफॉर्मचा वापर कसा करू इच्छिता?' : 'How would you like to use the platform?');
  String get customer => languageCode == 'hi' ? 'ग्राहक' : (languageCode == 'mr' ? 'ग्राहक' : 'Customer');
  String get bookServices => languageCode == 'hi' ? 'सत्यापित पेशेवरों से सेवाएँ बुक करें' : (languageCode == 'mr' ? 'पडताळणी केलेल्या व्यावसायिकांकडून सेवा बुक करा' : 'Book services from verified professionals');
  String get findJobs => languageCode == 'hi' ? 'नौकरियाँ खोजें और समुदाय में सेवा करें' : (languageCode == 'mr' ? 'नोकऱ्या शोधा आणि समाजात सेवा द्या' : 'Find jobs and serve the community');
  String get termsAndConditions => languageCode == 'hi' ? 'नियम और शर्तें' : (languageCode == 'mr' ? 'अटी आणि शर्ती' : 'Terms & Conditions');

  // Worker Membership Verification (Signup 1)
  String get societyMembershipVerification => languageCode == 'hi' ? 'सोसायटी सदस्यता सत्यापन' : (languageCode == 'mr' ? 'सोसायटी सदस्यत्व पडताळणी' : 'Society Membership Verification');
  String get step1Of3 => languageCode == 'hi' ? 'चरण 1/3' : (languageCode == 'mr' ? 'पायरी 1 पैकी 3' : 'Step 1 of 3');
  String get linkSocietyAccount => languageCode == 'hi' ? 'अपना सोसायटी खाता लिंक करें' : (languageCode == 'mr' ? 'तुमचे सोसायटी खाते लिंक करा' : 'Link Your Society Account');
  String get enterMembershipDetails => languageCode == 'hi' ? 'अपना कार्यकर्ता खाता बनाने के लिए अपने मौजूदा सहकारी सोसायटी सदस्यता विवरण दर्ज करें।' : (languageCode == 'mr' ? 'तुमचे कामगार खाते तयार करण्यासाठी तुमचे विद्यमान सहकारी सोसायटी सदस्यत्व तपशील प्रविष्ट करा.' : 'Enter your existing Cooperative Society membership details to create your worker account.');
  String get state => languageCode == 'hi' ? 'राज्य' : (languageCode == 'mr' ? 'राज्य' : 'STATE');
  String get selectState => languageCode == 'hi' ? 'अपना राज्य चुनें' : (languageCode == 'mr' ? 'तुमचे राज्य निवडा' : 'Select your state');
  String get district => languageCode == 'hi' ? 'जिला' : (languageCode == 'mr' ? 'जिल्हा' : 'DISTRICT');
  String get selectDistrict => languageCode == 'hi' ? 'अपना जिला चुनें' : (languageCode == 'mr' ? 'तुमचा जिल्हा निवडा' : 'Select your district');
  String get selectSociety => languageCode == 'hi' ? 'अपनी सोसायटी चुनें' : (languageCode == 'mr' ? 'तुमची सोसायटी निवडा' : 'Select your society');
  String get membershipIdNumber => languageCode == 'hi' ? 'सदस्यता आईडी/नंबर' : (languageCode == 'mr' ? 'सदस्यत्व आयडी/क्रमांक' : 'MEMBERSHIP ID / NUMBER');
  String get enterMembershipId => languageCode == 'hi' ? 'अपना सोसायटी आईडी दर्ज करें' : (languageCode == 'mr' ? 'तुमचा सोसायटी आयडी प्रविष्ट करा' : 'Enter your society ID');
  String get yourInformationSecure => languageCode == 'hi' ? 'आपकी जानकारी सुरक्षित है और इसका उपयोग केवल सोसायटी रिकॉर्ड के साथ आपकी पहचान सत्यापित करने के लिए किया जाता है।' : (languageCode == 'mr' ? 'तुमची माहिती सुरक्षित आहे आणि ती फक्त सोसायटी रेकॉर्डसह तुमची ओळख पडताळण्यासाठी वापरली जाते.' : 'Your information is secure and only used to verify your identity with society records.');
  String get alreadyHaveAccount => languageCode == 'hi' ? 'क्या आपके पास पहले से खाता है? ' : (languageCode == 'mr' ? 'तुमच्याकडे आधीपासूनच खाते आहे का? ' : 'Already have an account? ');
  String get loginHere => languageCode == 'hi' ? 'यहाँ लॉग इन करें' : (languageCode == 'mr' ? 'येथे लॉग इन करा' : 'Login here');

  // Customer Signup
  String get createAccount => languageCode == 'hi' ? 'अपना खाता बनाएँ' : (languageCode == 'mr' ? 'तुमचे खाते तयार करा' : 'Create Your Account');
  String get signUpToGetStarted => languageCode == 'hi' ? 'कोऑपसर्व से जुड़ें और विश्वसनीय सेवाएँ प्राप्त करें' : (languageCode == 'mr' ? 'कोऑपसर्व मध्ये सामील व्हा आणि विश्वसनीय सेवा मिळवा' : 'Join CoopServe and get trusted services');
  String get fullName => languageCode == 'hi' ? 'पूरा नाम' : (languageCode == 'mr' ? 'पूर्ण नाव' : 'Full Name');
  String get emailAddressOptional => languageCode == 'hi' ? 'ईमेल पता (वैकल्पिक)' : (languageCode == 'mr' ? 'ईमेल पत्ता (पर्यायी)' : 'Email Address (Optional)');
  String get location => languageCode == 'hi' ? 'स्थान' : (languageCode == 'mr' ? 'ठिकाण' : 'Location');
  String get createPassword => languageCode == 'hi' ? 'पासवर्ड बनाएँ' : (languageCode == 'mr' ? 'पासवर्ड तयार करा' : 'Create Password');
  String get passwordCriteria => languageCode == 'hi' ? 'पासवर्ड कम से कम 6 अक्षरों का होना चाहिए जिसमें संख्याएँ और विशेष वर्ण हों।' : (languageCode == 'mr' ? 'पासवर्ड किमान ६ वर्णांचा असावा, ज्यात संख्या आणि विशेष वर्ण असावेत.' : 'Password must be at least 6 characters with numbers and special characters.');
  String get confirmPassword => languageCode == 'hi' ? 'पासवर्ड की पुष्टि करें' : (languageCode == 'mr' ? 'पासवर्डची पुष्टी करा' : 'Confirm Password');
  String get bySigningUp => languageCode == 'hi' ? 'साइन अप करके, आप हमारी सहमति देते हैं' : (languageCode == 'mr' ? 'साइन अप करून, तुम्ही आमच्याला सहमती देता' : 'I agree to the ');
  String get and => languageCode == 'hi' ? ' और ' : (languageCode == 'mr' ? ' आणि ' : ' and ');
  String get privacyPolicy => languageCode == 'hi' ? 'गोपनीयता नीति' : (languageCode == 'mr' ? 'गोपनीयता धोरण' : 'Privacy Policy');
  String get orSignUpWith => languageCode == 'hi' ? 'या इसके साथ साइन अप करें' : (languageCode == 'mr' ? 'किंवा यासह साइन अप करा' : 'or sign up with');
  String get enterFullName => languageCode == 'hi' ? 'अपना पूरा नाम दर्ज करें' : (languageCode == 'mr' ? 'तुमचे पूर्ण नाव प्रविष्ट करा' : 'Enter your full name');
  String get enterEmail => languageCode == 'hi' ? 'अपना ईमेल पता दर्ज करें' : (languageCode == 'mr' ? 'तुमचा ईमेल पत्ता प्रविष्ट करा' : 'Enter your email address');
  String get fetchLocation => languageCode == 'hi' ? 'स्थान प्राप्त करें' : (languageCode == 'mr' ? 'ठिकाण मिळवा' : 'Fetch location');
  String get enterLocation => languageCode == 'hi' ? 'अपना स्थान मैन्युअल रूप से दर्ज करें' : (languageCode == 'mr' ? 'तुमचे ठिकाण मॅन्युअली प्रविष्ट करा' : 'Enter your location manually');
  String get useCurrentLocation => languageCode == 'hi' ? 'वर्तमान स्थान का उपयोग करें' : (languageCode == 'mr' ? 'वर्तमान ठिकाण वापरा' : 'Use current location');
  String get min6Chars => languageCode == 'hi' ? 'न्यूनतम 6 अक्षर' : (languageCode == 'mr' ? 'किमान ६ वर्ण' : 'Min 6 characters');
  String get oneNumber => languageCode == 'hi' ? '1 संख्या' : (languageCode == 'mr' ? '१ संख्या' : '1 Number');
  String get oneSpecialChar => languageCode == 'hi' ? '1 विशेष वर्ण' : (languageCode == 'mr' ? '१ विशेष वर्ण' : '1 Special Character');
  String get safeInfo => languageCode == 'hi' ? 'आपकी जानकारी हमारे पास सुरक्षित है।' : (languageCode == 'mr' ? 'तुमची माहिती आमच्याकडे सुरक्षित आहे.' : 'Your information is safe with us.');
  String get neverShareData => languageCode == 'hi' ? 'हम कभी भी आपका डेटा किसी के साथ साझा नहीं करते।' : (languageCode == 'mr' ? 'आम्ही तुमचा डेटा कधीही कोणाशीही शेअर करत नाही.' : 'We never share your data with anyone.');
  String get alreadyHaveAccountTitle => languageCode == 'hi' ? 'क्या आपके पास पहले से खाता है? ' : (languageCode == 'mr' ? 'तुमच्याकडे आधीपासूनच खाते आहे का? ' : 'Already have an account? ');
  
  // Choose Language Screen
  String get chooseYourLanguage => languageCode == 'hi' ? 'अपनी भाषा चुनें' : (languageCode == 'mr' ? 'तुमची भाषा निवडा' : 'Choose Your Language');
  String get selectPreferredLanguage => languageCode == 'hi' ? 'वह भाषा चुनें जिसमें आप ऐप का अनुभव करना चाहते हैं।' : (languageCode == 'mr' ? 'तुम्हाला ज्या भाषेत ॲप अनुभवायचे आहे ती भाषा निवडा.' : 'Select the language you want to experience the app in.');
  String get proceedIn => languageCode == 'hi' ? 'में आगे बढ़ें' : (languageCode == 'mr' ? 'मध्ये पुढे जा' : 'Proceed in');

  // Worker Registration
  String get verificationFlow => languageCode == 'hi' ? 'सत्यापन प्रक्रिया' : (languageCode == 'mr' ? 'पडताळणी प्रक्रिया' : 'VERIFICATION FLOW');
  String get step2Of3 => languageCode == 'hi' ? 'चरण 2 का 3' : (languageCode == 'mr' ? '३ पैकी २री पायरी' : 'Step 2 of 3');
  String get yourPersonalDetails => languageCode == 'hi' ? 'आपका व्यक्तिगत विवरण' : (languageCode == 'mr' ? 'तुमचे वैयक्तिक तपशील' : 'Your Personal Details');
  String get confirmDetailsToCreate => languageCode == 'hi' ? 'अपना कार्यकर्ता खाता बनाने के लिए अपने विवरण की पुष्टि करें।' : (languageCode == 'mr' ? 'तुमचे कामगार खाते तयार करण्यासाठी तुमच्या तपशीलांची पुष्टी करा.' : 'Confirm your details to create your Worker account.');
  String get membershipVerified => languageCode == 'hi' ? 'सदस्यता सत्यापित' : (languageCode == 'mr' ? 'सदस्यत्व सत्यापित' : 'Membership Verified');
  String get sataraLabourSociety => languageCode == 'hi' ? 'सतारा श्रम सहकारी सोसायटी' : (languageCode == 'mr' ? 'सातारा मजूर सहकारी संस्था' : 'Satara Labour Cooperative Society');
  String get affiliatedUnit412 => languageCode == 'hi' ? 'संबद्ध इकाई #412' : (languageCode == 'mr' ? 'संलग्न युनिट #412' : 'Affiliated Unit #412');
  String get officialRegistry => languageCode == 'hi' ? 'आधिकारिक रजिस्ट्री' : (languageCode == 'mr' ? 'अधिकृत नोंदणी' : 'Official Registry');
  String get societyRecordMatch => languageCode == 'hi' ? 'सोसायटी रिकॉर्ड मैच' : (languageCode == 'mr' ? 'सोसायटी रेकॉर्ड जुळणी' : 'SOCIETY RECORD MATCH');
  String get verifiedFromCooperative => languageCode == 'hi' ? 'सहकारी संस्था से सत्यापित' : (languageCode == 'mr' ? 'सहकारी संस्थेकडून सत्यापित' : 'Verified from Cooperative');
  String get rajeshKumar => languageCode == 'hi' ? 'राजेश कुमार' : (languageCode == 'mr' ? 'राजेश कुमार' : 'Rajesh Kumar');
  String get dateOfBirth => languageCode == 'hi' ? 'जन्म तिथि' : (languageCode == 'mr' ? 'जन्मतारीख' : 'Date of Birth');
  String get jan11985 => languageCode == 'hi' ? '01 जन 1985' : (languageCode == 'mr' ? '०१ जाने १९८५' : '01 Jan 1985');
  String get gender => languageCode == 'hi' ? 'लिंग' : (languageCode == 'mr' ? 'लिंग' : 'Gender');
  String get male => languageCode == 'hi' ? 'पुरुष' : (languageCode == 'mr' ? 'पुरुष' : 'Male');
  String get bloodGroup => languageCode == 'hi' ? 'रक्त समूह' : (languageCode == 'mr' ? 'रक्तगट' : 'Blood Group');
  String get oPositive => languageCode == 'hi' ? 'O+' : (languageCode == 'mr' ? 'O+' : 'O+');
  String get additionalDetails => languageCode == 'hi' ? 'अतिरिक्त विवरण' : (languageCode == 'mr' ? 'अतिरिक्त तपशील' : 'Additional Details');
  String get provideAddressEmail => languageCode == 'hi' ? 'कृपया अपनी प्रोफ़ाइल पूरी करने के लिए अपना वर्तमान पता और ईमेल प्रदान करें।' : (languageCode == 'mr' ? 'कृपया तुमचे प्रोफाइल पूर्ण करण्यासाठी तुमचा वर्तमान पत्ता आणि ईमेल प्रदान करा.' : 'Please provide your current address and email to complete your profile.');
  String get completeAddress => languageCode == 'hi' ? 'पूरा पता' : (languageCode == 'mr' ? 'पूर्ण पत्ता' : 'Complete Address');
  String get enterCurrentAddress => languageCode == 'hi' ? 'अपना वर्तमान पता दर्ज करें' : (languageCode == 'mr' ? 'तुमचा वर्तमान पत्ता प्रविष्ट करा' : 'Enter your current address');
  String get enterEmailAddress => languageCode == 'hi' ? 'अपना ईमेल पता दर्ज करें' : (languageCode == 'mr' ? 'तुमचा ईमेल पत्ता प्रविष्ट करा' : 'Enter your email address');
  String get finishSetup => languageCode == 'hi' ? 'सेटअप पूरा करें' : (languageCode == 'mr' ? 'सेटअप पूर्ण करा' : 'Finish Setup');

  // Account Created
  String get accountCreatedSuccessfully => languageCode == 'hi' ? 'खाता सफलतापूर्वक बनाया गया!' : (languageCode == 'mr' ? 'खाते यशस्वीरित्या तयार केले!' : 'Account Created Successfully!');
  String get welcomeToGuild => languageCode == 'hi' ? 'गिल्ड में आपका स्वागत है, राजेश। आपका कार्यकर्ता प्रोफ़ाइल सक्रिय और सत्यापित है।' : (languageCode == 'mr' ? 'गिल्डमध्ये आपले स्वागत आहे, राजेश. तुमचे कामगार प्रोफाइल सक्रिय आणि सत्यापित आहे.' : 'Welcome to the Guild, Rajesh. Your Worker profile is active and verified.');
  String get whatHappensNext => languageCode == 'hi' ? 'आगे क्या होगा?' : (languageCode == 'mr' ? 'पुढे काय होणार?' : 'WHAT HAPPENS NEXT?');
  String get findJobsNearby => languageCode == 'hi' ? 'आसपास नौकरियाँ खोजें' : (languageCode == 'mr' ? 'जवळपास नोकऱ्या शोधा' : 'Find jobs nearby');
  String get findJobsNearbyDesc => languageCode == 'hi' ? 'सत्यापित ग्राहकों से काम के अनुरोध प्राप्त करें।' : (languageCode == 'mr' ? 'सत्यापित ग्राहकांकडून कामाच्या विनंत्या प्राप्त करा.' : 'Get work requests from verified customers.');
  String get securePayments => languageCode == 'hi' ? 'सुरक्षित भुगतान' : (languageCode == 'mr' ? 'सुरक्षित पेमेंट' : 'Secure payments');
  String get securePaymentsDesc => languageCode == 'hi' ? 'अपने काम के लिए सीधे बैंक खाते में भुगतान प्राप्त करें।' : (languageCode == 'mr' ? 'तुमच्या कामासाठी थेट बँक खात्यात पैसे मिळवा.' : 'Get paid directly to bank for your work.');
  String get societyBenefits => languageCode == 'hi' ? 'सोसायटी लाभ' : (languageCode == 'mr' ? 'सोसायटी लाभ' : 'Society benefits');
  String get societyBenefitsDesc => languageCode == 'hi' ? 'पेंशन और बीमा जैसे कल्याणकारी कार्यक्रमों तक पहुँच।' : (languageCode == 'mr' ? 'पेन्शन आणि विमा यासारख्या कल्याणकारी कार्यक्रमांमध्ये प्रवेश.' : 'Access welfare programs like pension & insurance.');
  String get goToDashboard => languageCode == 'hi' ? 'डैशबोर्ड पर जाएँ' : (languageCode == 'mr' ? 'डॅशबोर्डवर जा' : 'Go to Dashboard');

  // Role Selection (New)
  String get welcomeGreeting => languageCode == 'hi' ? 'स्वागत है! 👋' : (languageCode == 'mr' ? 'स्वागत आहे! 👋' : 'Welcome! 👋');
  String get chooseRoleToGetStarted => languageCode == 'hi' ? 'शुरू करने के लिए अपनी भूमिका चुनें' : (languageCode == 'mr' ? 'सुरू करण्यासाठी तुमची भूमिका निवडा' : 'Choose your role to get started');
  String get customerRoleDesc => languageCode == 'hi' ? 'सेवाएं बुक करें और अपनी आवश्यकताओं को आसानी से प्रबंधित करें' : (languageCode == 'mr' ? 'सेवा बुक करा आणि तुमच्या गरजा सहज व्यवस्थापित करा' : 'Book services and manage your needs easily');
  String get workerRoleDesc => languageCode == 'hi' ? 'नौकरियां खोजें, कौशल बढ़ाएं और बेहतर कमाएं' : (languageCode == 'mr' ? 'नोकऱ्या शोधा, कौशल्ये वाढवा आणि अधिक मिळवा' : 'Find jobs, grow your skills, and earn better');
  String get trustedPlatform => languageCode == 'hi' ? 'विश्वसनीय\nमंच' : (languageCode == 'mr' ? 'विश्वसनीय\nव्यासपीठ' : 'Trusted\nPlatform');
  String get secureSafe => languageCode == 'hi' ? 'सुरक्षित और\nसलामत' : (languageCode == 'mr' ? 'सुरक्षित आणि\nसलाम' : 'Secure &\nSafe');
  String get cooperativeNetwork => languageCode == 'hi' ? 'सहकारी\nनेटवर्क' : (languageCode == 'mr' ? 'सहकारी\nनेटवर्क' : 'Cooperative\nNetwork');


  // Worker Login OTP
  String get workerLoginVerification => languageCode == 'hi' ? 'कार्यकर्ता लॉगिन सत्यापन' : (languageCode == 'mr' ? 'कामगार लॉगिन पडताळणी' : 'Worker Login Verification');
  String get verifyYourLogin => languageCode == 'hi' ? 'अपना लॉगिन सत्यापित करें' : (languageCode == 'mr' ? 'तुमचे लॉगिन सत्यापित करा' : 'Verify Your Login');


  // Worker Login OTP Additional
  String get workerGuild => languageCode == 'hi' ? 'कार्यकर्ता गिल्ड' : (languageCode == 'mr' ? 'कामगार गिल्ड' : 'WORKER GUILD');
  String get enter6DigitOtp => languageCode == 'hi' ? 'पर भेजा गया 6-अंकीय OTP दर्ज करें' : (languageCode == 'mr' ? 'वर पाठवलेला 6-अंकी OTP प्रविष्ट करा' : 'Enter the 6-digit OTP sent to');
  String get resendOtp => languageCode == 'hi' ? 'OTP पुनः भेजें' : (languageCode == 'mr' ? 'OTP पुन्हा पाठवा' : 'Resend OTP');
  String get didNotReceiveCode => languageCode == 'hi' ? 'कोड नहीं मिला? ' : (languageCode == 'mr' ? 'कोड मिळाला नाही? ' : 'Didn\'t receive code? ');
  String get cooperativeSocietyVer => languageCode == 'hi' ? 'सहकारी समिति शासन प्रणाली • संस्करण 2.4' : (languageCode == 'mr' ? 'सहकारी संस्था प्रशासन प्रणाली • आवृत्ती 2.4' : 'Cooperative Society Governance System • Ver. 2.4');
}
