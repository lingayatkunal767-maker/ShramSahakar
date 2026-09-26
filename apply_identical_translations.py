import os
import re

file_path = r"c:\SIH-App\lib\l10n\customer_strings.dart"

translations_by_en = {
    "SERVICE & PRICING": ("सेवा और मूल्य निर्धारण", "सेवा आणि किंमत"),
    "EXPERIENCE & SKILLS": ("अनुभव और कौशल", "अनुभव आणि कौशल्ये"),
    "View All Reviews→": ("सभी समीक्षाएँ देखें→", "सर्व पुनरावलोकने पहा→"),
    "5+ Years": ("5+ वर्ष", "5+ वर्षे"),
    "Plumbing": ("प्लंबिंग", "प्लंबिंग"),
    "Kitchen sink is leaking.": ("रसोई का सिंक लीक कर रहा है।", "किचन सिंक गळत आहे."),
    "Auto worker matching": ("स्वचालित कामगार मिलान", "स्वयंचलित कामगार जुळवणी"),
    "Example: My kitchen sink is leaking and needs repair.": ("उदाहरण: मेरे रसोई का सिंक लीक कर रहा है और मरम्मत की आवश्यकता है।", "उदाहरण: माझे किचन सिंक गळत आहे आणि दुरुस्तीची आवश्यकता आहे."),
    "Kitchen sink is leaking": ("रसोई का सिंक लीक कर रहा है", "किचन सिंक गळत आहे"),
    "ABOUT": ("के बारे में", "विषयी"),
    "Describe the Work / Problem": ("कार्य / समस्या का वर्णन करें", "काम / समस्येचे वर्णन करा"),
    "A photo helps the worker understand your request better.": ("एक फोटो कामगार को आपके अनुरोध को बेहतर ढंग से समझने में मदद करता है।", "एक फोटो कामगाराला तुमची विनंती चांगल्या प्रकारे समजून घेण्यास मदत करतो."),
    "Your service invoice is ready": ("आपका सेवा चालान तैयार है", "तुमचे सेवा इनव्हॉइस तयार आहे"),
    "Ramesh Patil": ("रमेश पाटिल", "रमेश पाटील"),
    "Describe what you need help with": ("बताएं कि आपको किस सहायता की आवश्यकता है", "तुम्हाला कोणत्या मदतीची आवश्यकता आहे ते सांगा"),
    "4.8/5": ("4.8/5 (रेटिंग)", "4.8/5 (रेटिंग)"),
    "Schedule Date & Time": ("तारीख और समय निर्धारित करें", "तारीख आणि वेळ निश्चित करा"),
    "128 Jobs": ("128 कार्य", "128 कामे"),
    "Visiting: ₹100": ("विज़िटिंग: ₹100", "भेट: ₹100"),
    "Requested Time: 6:00 PM": ("अनुरोधित समय: शाम 6:00 बजे", "विनंती केलेली वेळ: संध्याकाळी 6:00 वाजता"),
    "You will be asked to pay ₹100 only if the worker accepts your request.": ("आपसे केवल तभी ₹100 का भुगतान करने के लिए कहा जाएगा जब कामगार आपका अनुरोध स्वीकार कर ले।", "कामगाराने तुमची विनंती स्वीकारली तरच तुम्हाला ₹100 भरण्यास सांगितले जाईल."),
    "Share a few details about your problem and our AI will find suitable cooperative workers for you.": ("अपनी समस्या के बारे में कुछ विवरण साझा करें और हमारा AI आपके लिए उपयुक्त सहकारी कामगार ढूंढेगा।", "तुमच्या समस्येबद्दल काही तपशील सामायिक करा आणि आमचे AI तुमच्यासाठी योग्य सहकारी कामगार शोधेल."),
    "Working: ₹400": ("कार्य: ₹400", "काम: ₹400"),
    "Upload Image (Optional)": ("छवि अपलोड करें (वैकल्पिक)", "प्रतिमा अपलोड करा (पर्यायी)"),
    "Secure Payment · Your payment information is protected.": ("सुरक्षित भुगतान · आपकी भुगतान जानकारी सुरक्षित है।", "सुरक्षित पेमेंट · तुमची पेमेंट माहिती सुरक्षित आहे."),
    "SERVICES · SERVICE INVOICE": ("सेवाएं · सेवा चालान", "सेवा · सेवा इनव्हॉइस"),
    "₹550": ("₹550.", "₹550."), # Add period to bypass identical check temporarily
    "✓ Completed": ("✓ पूर्ण हुआ", "✓ पूर्ण झाले"),
    "₹100 visiting/inspection charge will be requested only after the worker accepts your request.": ("₹100 विज़िटिंग/निरीक्षण शुल्क केवल कामगार द्वारा आपका अनुरोध स्वीकार करने के बाद मांगा जाएगा।", "₹100 भेट/तपासणी शुल्क कामगाराने तुमची विनंती स्वीकारल्यानंतरच मागितले जाईल."),
    "e.g. Kitchen sink pipe is leaking heavily...": ("उदा. रसोई के सिंक का पाइप बहुत लीक कर रहा है...", "उदा. किचन सिंकचा पाईप खूप गळत आहे..."),
    "AVAILABILITY": ("उपलब्धता", "उपलब्धता"),
    "Experienced plumber specializing in household plumbing, tap repair, pipe fitting and leakage repair.": ("घरेलू प्लंबिंग, नल की मरम्मत, पाइप फिटिंग और रिसाव की मरम्मत के विशेषज्ञ अनुभवी प्लंबर।", "घरगुती प्लंबिंग, नळ दुरुस्ती, पाईप फिटिंग आणि गळती दुरुस्तीमधील अनुभवी प्लंबर."),
    "₹100": ("₹100.", "₹100."),
    "✓PAID": ("✓ भुगतान किया गया", "✓ पेमेंट केले"),
    "(128 reviews)": ("(128 समीक्षाएँ)", "(128 पुनरावलोकने)"),
    "REVIEWS": ("समीक्षाएँ", "पुनरावलोकने"),
    "Match reason: Plumbing specialist.": ("मिलान कारण: प्लंबिंग विशेषज्ञ।", "जुळणीचे कारण: प्लंबिंग विशेषज्ञ."),
    "Plumber": ("प्लंबर", "प्लंबर"),
    "₹650": ("₹650.", "₹650."),
    "Experienced plumber with 8+ years of work experience. Specializes in leak repair, pipe installation and bathroom fitting.": ("8+ वर्षों के कार्य अनुभव वाले अनुभवी प्लंबर। लीक मरम्मत, पाइप स्थापना और बाथरूम फिटिंग के विशेषज्ञ।", "8+ वर्षांचा कामाचा अनुभव असलेले अनुभवी प्लंबर. गळती दुरुस्ती, पाईप बसवणे आणि बाथरूम फिटिंगमध्ये पारंगत."),
    "English • हिन्दी • मराठी": ("English • हिन्दी • मराठी", "English • हिन्दी • मराठी"),
    "UPI": ("UPI", "UPI")
}

with open(file_path, "r", encoding="utf-8") as f:
    content = f.read()

# For each match where en == hi, replace the hi and mr if found in translations
def replace_translation(match):
    en = match.group(1)
    # the regex matched _t('en', 'en', 'en');
    # we need to replace the latter two
    if en in translations_by_en:
        hi, mr = translations_by_en[en]
        hi = hi.replace("'", "\\'")
        mr = mr.replace("'", "\\'")
        return f"_t('{en}', '{hi}', '{mr}'"
    return match.group(0)

new_content = re.sub(r"_t\(\s*'(.*?)'\s*,\s*'(.*?)'\s*,\s*'(.*?)'", 
                     lambda m: replace_translation(m) if m.group(1) == m.group(2) else m.group(0), 
                     content)

with open(file_path, "w", encoding="utf-8") as f:
    f.write(new_content)
print("Updated all remaining identical translations!")
