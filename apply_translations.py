import os
import re

file_path = r"c:\SIH-App\lib\l10n\customer_strings.dart"

# Dictionary mapping getter name to (English, Hindi, Marathi)
translations = {
    "serviceElectrical": ("Electrical Service", "इलेक्ट्रिकल सेवा", "इलेक्ट्रिकल सेवा"),
    "purposePrivateExamples": ("e.g., Home maintenance, personal chores", "उदा. घर का रखरखाव, व्यक्तिगत काम", "उदा. घराची देखभाल, वैयक्तिक कामे"),
    "describeTheProblem": ("Describe the problem", "समस्या का वर्णन करें", "समस्येचे वर्णन करा"),
    "youCanAddUpTo3Photos": ("You can add up to 3 photos", "आप 3 फोटो तक जोड़ सकते हैं", "तुम्ही 3 फोटोपर्यंत जोडू शकता"),
    "preferredDateSectionTitle": ("PREFERRED DATE", "पसंदीदा तारीख", "पसंतीची तारीख"),
    "skilledForYourSelectedService": ("Skilled for your selected service", "आपकी चयनित सेवा के लिए कुशल", "तुमच्या निवडलेल्या सेवेसाठी कुशल"),
    "automaticWorkerMatching": ("Automatic Worker Matching", "स्वचालित कामगार मिलान", "स्वयंचलित कामगार जुळवणी"),
    "getImmediateHelpFromNearbyWorker": ("Get immediate help from a nearby worker", "पास के कामगार से तुरंत सहायता प्राप्त करें", "जवळच्या कामगाराकडून त्वरित मदत मिळवा"),
    "locationUpdatedSuccessfully": ("Location updated successfully", "स्थान सफलतापूर्वक अपडेट किया गया", "स्थान यशस्वीरित्या अपडेट केले"),
    "additionalInstructionsSectionTitle": ("ADDITIONAL INSTRUCTIONS", "अतिरिक्त निर्देश", "अतिरिक्त सूचना"),
    "pleaseProvideYourLocation": ("Please provide your location", "कृपया अपना स्थान प्रदान करें", "कृपया तुमचे स्थान द्या"),
    "provideDetailsAboutWork": ("Provide details about the work", "काम के बारे में विवरण प्रदान करें", "कामाबद्दल तपशील द्या"),
    "whatServiceDoYouNeed": ("What service do you need?", "आपको कौन सी सेवा चाहिए?", "तुम्हाला कोणती सेवा हवी आहे?"),
    "selectWorkPurpose": ("Select Work Purpose", "कार्य का उद्देश्य चुनें", "कामाचा उद्देश निवडा"),
    "purposePrivateDesc": ("Work for your personal property or home.", "आपकी व्यक्तिगत संपत्ति या घर के लिए काम।", "तुमच्या वैयक्तिक मालमत्तेसाठी किंवा घरासाठी काम."),
    "describeProblemSectionTitle": ("DESCRIBE PROBLEM", "समस्या का वर्णन करें", "समस्येचे वर्णन करा"),
    "purposeGovernmentDesc": ("Work for government contracts or public property.", "सरकारी अनुबंधों या सार्वजनिक संपत्ति के लिए काम।", "सरकारी कंत्राटे किंवा सार्वजनिक मालमत्तेसाठी काम."),
    "totalPaidNow": ("TOTAL PAID NOW", "अब कुल भुगतान किया गया", "आता एकूण भरलेले"),
    "afterYouSendRequestWeWillFind": ("After you send a request, we will find", "अनुरोध भेजने के बाद, हम खोजेंगे", "विनंती पाठवल्यानंतर, आम्ही शोधू"),
    "totalMaterialCost": ("Total Material Cost", "कुल सामग्री लागत", "एकूण साहित्य खर्च"),
    "tapToSpeak": ("Tap to speak", "बोलने के लिए टैप करें", "बोलण्यासाठी टॅप करा"),
    "takeAPhoto": ("Take a Photo", "फोटो लें", "फोटो काढा"),
    "exampleWaterPipeIsLeaking": ("Example: Water pipe is leaking", "उदाहरण: पानी का पाइप लीक कर रहा है", "उदाहरण: पाण्याचा पाइप गळत आहे"),
    "visitingChargeAdjusted": ("Visiting Charge (Adjusted)", "विज़िटिंग शुल्क (समायोजित)", "भेट शुल्क (समायोजित)"),
    "bulkBookingRequestSent": ("Request Submitted", "अनुरोध सबमिट किया गया", "विनंती सबमिट केली"),
    "addPhotosToHelpSociety": ("Add photos to help the society", "समिति की मदद के लिए फोटो जोड़ें", "सोसायटीला मदत करण्यासाठी फोटो जोडा"),
    "save": ("Save", "सहेजें", "जतन करा"),
    "addPhoto": ("Add Photo", "फोटो जोड़ें", "फोटो जोडा"),
    "viewInvoice": ("View Invoice", "चालान देखें", "इनव्हॉइस पहा"),
    "speakYourProblemInsteadOfTyping": ("Speak your problem instead of typing", "टाइप करने के बजाय अपनी समस्या बोलें", "टाइप करण्याऐवजी तुमची समस्या बोला"),
    "sendEmergencyRequest": ("Send Emergency Request", "आपातकालीन अनुरोध भेजें", "तातडीची विनंती पाठवा"),
    "totalEstimation": ("TOTAL ESTIMATION", "कुल अनुमान", "एकूण अंदाज"),
    "totalWorkers": ("Total Workers", "कुल कामगार", "एकूण कामगार"),
    "purposeHouseholdDesc": ("General household chores and repairs.", "सामान्य घरेलू काम और मरम्मत।", "सामान्य घरगुती कामे आणि दुरुस्ती."),
    "purposeHouseholdExamples": ("e.g., Cleaning, Plumbing, Carpentry", "उदा. सफाई, प्लंबिंग, बढ़ईगिरी", "उदा. साफसफाई, प्लंबिंग, सुतारकाम"),
    "serviceCleaning": ("Cleaning Service", "सफाई सेवा", "साफसफाई सेवा"),
    "cooperativeSocietyTax": ("Cooperative Society Tax (10%)", "सहकारी समिति कर (10%)", "सहकारी संस्था कर (10%)"),
    "cancel": ("Cancel", "रद्द करें", "रद्द करा"),
    "optional": ("Optional", "वैकल्पिक", "पर्यायी"),
    "nearbySocieties": ("Nearby Societies", "आसपास की समितियाँ", "जवळपासच्या सोसायट्या"),
    "choosePurposeThatBestDescribes": ("Choose purpose that best describes", "वह उद्देश्य चुनें जो सबसे अच्छा वर्णन करता हो", "सर्वांत योग्य वर्णन करणारा उद्देश निवडा"),
    "pleaseSelectServiceType": ("Please select service type", "कृपया सेवा का प्रकार चुनें", "कृपया सेवेचा प्रकार निवडा"),
    "selectDate": ("Select Date", "तारीख चुनें", "तारीख निवडा"),
    "totalLabourCost": ("Total Labour Cost", "कुल श्रम लागत", "एकूण मजुरी खर्च"),
    "bulkBookingHouseholdWork": ("Bulk Booking - Household Work", "थोक बुकिंग - घरेलू काम", "बल्क बुकिंग - घरगुती काम"),
    "uploadPhotosSectionTitle": ("UPLOAD PHOTOS", "फोटो अपलोड करें", "फोटो अपलोड करा"),
    "needHelpImmediately": ("Need help immediately?", "क्या तुरंत मदद चाहिए?", "ताबडतोब मदत हवी आहे?"),
    "workLocation": ("Work Location", "कार्य स्थान", "कामाचे ठिकाण"),
    "strongerCommunities": ("Stronger Communities", "मजबूत समुदाय", "सशक्त समुदाय"),
    "serviceCarpentry": ("Carpentry Service", "बढ़ईगिरी सेवा", "सुतारकाम सेवा"),
    "locationHintEg": ("e.g., 123 Main St, Apartment 4B", "उदा. 123 मेन स्ट्रीट, अपार्टमेंट 4B", "उदा. 123 मेन स्ट्रीट, अपार्टमेंट 4B"),
    "advancePaid": ("Advance Paid", "अग्रिम भुगतान किया गया", "आगाऊ भरलेले"),
    "threeServicesEighteenWorkers": ("3 Services • 18 Workers requested", "3 सेवाएँ • 18 कामगारों का अनुरोध किया गया", "3 सेवा • 18 कामगारांची विनंती केली"),
    "servicePestControl": ("Pest Control Service", "कीट नियंत्रण सेवा", "कीटक नियंत्रण सेवा"),
    "quickHelp": ("Quick Help", "त्वरित सहायता", "त्वरित मदत"),
    "locationRequiredForEmergencyMatching": ("Location required for emergency matching", "आपातकालीन मिलान के लिए स्थान आवश्यक है", "तातडीच्या जुळवणीसाठी स्थान आवश्यक आहे"),
    "estimationBreakdown": ("Estimation Breakdown", "अनुमान का विवरण", "अंदाजाचा तपशील"),
    "yourLocation": ("Your Location", "आपका स्थान", "तुमचे स्थान"),
    "chooseFromGallery": ("Choose from Gallery", "गैलरी से चुनें", "गॅलरीमधून निवडा"),
    "emergencyService": ("Emergency Service", "आपातकालीन सेवा", "तातडीची सेवा"),
    "purposeGovernmentExamples": ("e.g., Road repair, Public building maintenance", "उदा. सड़क मरम्मत, सार्वजनिक भवन रखरखाव", "उदा. रस्ते दुरुस्ती, सार्वजनिक इमारत देखभाल"),
    "nearYourLocation": ("Near your location", "आपके स्थान के पास", "तुमच्या स्थानाजवळ"),
    "serviceApplianceRepair": ("Appliance Repair Service", "उपकरण मरम्मत सेवा", "उपकरण दुरुस्ती सेवा"),
    "selectServicesTitle": ("Select Services", "सेवाएं चुनें", "सेवा निवडा"),
    "youCanOnlyUploadUpTo5Photos": ("You can only upload up to 5 photos", "आप केवल 5 फोटो तक अपलोड कर सकते हैं", "तुम्ही फक्त 5 फोटोपर्यंत अपलोड करू शकता"),
    "workerAssigned": ("Worker Assigned", "कामगार नियुक्त किया गया", "कामगार नियुक्त केला"),
    "current": ("Current", "वर्तमान", "सध्याचे"),
    "purposePrivateWork": ("Private Work", "निजी काम", "खाजगी काम"),
    "manual": ("Manual", "मैनुअल", "मॅन्युअल"),
    "bulkBookingAdvanceInvoice": ("BULK BOOKING · ADVANCE INVOICE", "थोक बुकिंग · अग्रिम चालान", "बल्क बुकिंग · आगाऊ इनव्हॉइस"),
    "locationWillBeUsedToFindNearby": ("Location will be used to find nearby workers", "आसपास के कामगारों को खोजने के लिए स्थान का उपयोग किया जाएगा", "जवळचे कामगार शोधण्यासाठी स्थानाचा वापर केला जाईल"),
    "purposeGovernmentWork": ("Government Work", "सरकारी काम", "सरकारी काम"),
    "emergencyRequestsSentDirectly": ("Emergency requests sent directly", "आपातकालीन अनुरोध सीधे भेजे गए", "तातडीच्या विनंत्या थेट पाठवल्या"),
    "additionalInstructionsHint": ("Any additional instructions...", "कोई अतिरिक्त निर्देश...", "काही अतिरिक्त सूचना..."),
    "listening": ("Listening...", "सुन रहा हूँ...", "ऐकत आहे..."),
    "advancePaymentInvoiceReady": ("Advance Payment Invoice Ready", "अग्रिम भुगतान चालान तैयार है", "आगाऊ पेमेंट इनव्हॉइस तयार आहे"),
    "upTo5PhotosInfo": ("Up to 5 photos (Optional)", "5 फोटो तक (वैकल्पिक)", "5 फोटोपर्यंत (पर्यायी)"),
    "locationOfWorkSectionTitle": ("LOCATION OF WORK", "कार्य का स्थान", "कामाचे ठिकाण"),
    "brieflyTellUsWhatNeedsUrgentAttention": ("Briefly tell us what needs urgent attention", "संक्षेप में बताएं कि किस पर तुरंत ध्यान देने की आवश्यकता है", "तातडीने लक्ष देण्याची काय गरज आहे ते थोडक्यात सांगा"),
    "describeProblemHint": ("Describe your problem here...", "अपनी समस्या का वर्णन यहाँ करें...", "तुमच्या समस्येचे वर्णन येथे करा..."),
    "continueBtnLabel": ("Continue", "जारी रखें", "पुढे जा"),
    "notWorkingOnAnotherJob": ("Not working on another job", "किसी अन्य काम पर काम नहीं कर रहा है", "दुसऱ्या कामावर काम करत नाही"),
    "whereIsWorkToBeDone": ("Where is work to be done?", "काम कहाँ किया जाना है?", "काम कुठे करायचे आहे?"),
    "currentlyAvailable": ("Currently available", "वर्तमान में उपलब्ध", "सध्या उपलब्ध"),
    "locationSetPuneMaharashtra": ("Location set: Pune, Maharashtra", "स्थान सेट किया गया: पुणे, महाराष्ट्र", "स्थान सेट केले: पुणे, महाराष्ट्र"),
    "selectServiceType": ("Select Service Type", "सेवा का प्रकार चुनें", "सेवेचा प्रकार निवडा"),
    "yourRequestMayBeSentToMultiple": ("Your request may be sent to multiple workers", "आपका अनुरोध कई कामगारों को भेजा जा सकता है", "तुमची विनंती अनेक कामगारांना पाठवली जाऊ शकते"),
    "selectDateForWork": ("Select date for work", "काम के लिए तारीख चुनें", "कामासाठी तारीख निवडा"),
    "youCanTypeOrSpeak": ("You can type or speak", "आप टाइप कर सकते हैं या बोल सकते हैं", "तुम्ही टाइप करू शकता किंवा बोलू शकता"),
    "advancePayment25Percent": ("Advance Payment (25%)", "अग्रिम भुगतान (25%)", "आगाऊ पेमेंट (25%)"),
    "submitRequest": ("Submit Request", "अनुरोध सबमिट करें", "विनंती सबमिट करा"),
    "enterLocationManually": ("Enter location manually", "मैन्युअल रूप से स्थान दर्ज करें", "मॅन्युअली स्थान एंटर करा"),
    "connectWithAvailableSkilledWorkerNear": ("Connect with available skilled workers near you", "अपने आस-पास उपलब्ध कुशल कामगारों से जुड़ें", "तुमच्या जवळील उपलब्ध कुशल कामगारांशी संपर्क साधा"),
    "purposeHouseholdWork": ("Household Work", "घरेलू काम", "घरगुती काम"),
    "noVisitingFee": ("NO VISITING FEE", "कोई विज़िटिंग शुल्क नहीं", "कोणतीही भेट फी नाही"),
}

with open(file_path, "r", encoding="utf-8") as f:
    lines = f.readlines()

new_lines = []
for line in lines:
    # Check if it's one of our appended getters (String get xyz => _t('xyz', 'xyz', 'xyz');)
    match = re.search(r"^\s*String get ([a-zA-Z0-9_]+) => _t\('.*?', '.*?', '.*?'\);", line)
    method_match = re.search(r"^\s*String ([a-zA-Z0-9_]+)\((.*?)\) => _t\('.*?', '.*?', '.*?'\);", line)
    
    if match:
        getter = match.group(1)
        if getter in translations:
            en, hi, mr = translations[getter]
            # escape single quotes
            en = en.replace("'", "\\'")
            hi = hi.replace("'", "\\'")
            mr = mr.replace("'", "\\'")
            new_lines.append(f"  String get {getter} => _t('{en}', '{hi}', '{mr}');\n")
        else:
            new_lines.append(line)
    elif method_match:
        method = method_match.group(1)
        params = method_match.group(2)
        if method == 'locationSetTo':
            new_lines.append(f"  String locationSetTo({params}) => _t('Location Set To: $param', 'स्थान सेट किया गया: $param', 'स्थान सेट केले: $param');\n")
        else:
            new_lines.append(line)
    else:
        new_lines.append(line)

with open(file_path, "w", encoding="utf-8") as f:
    f.writelines(new_lines)
print("Translations applied successfully!")
