import os

missing_strings = """
  // === Bulk Booking Data Strings ===
  String get janataKamgarSociety => _t('Janata Kamgar Sahakari Society', 'जनता कामगार सहकारी सोसायटी', 'जनता कामगार सहकारी संस्था');
  String get shramikVikasSociety => _t('Shramik Vikas Cooperative Society', 'श्रमिक विकास सहकारी सोसायटी', 'श्रमिक विकास सहकारी संस्था');
  String get maitriSociety => _t('Maitri Cooperative Society', 'मैत्री सहकारी सोसायटी', 'मैत्री सहकारी संस्था');
  String get ektaKamgarSociety => _t('Ekta Kamgar Sahakari Society', 'एकता कामगार सहकारी सोसायटी', 'एकता कामगार सहकारी संस्था');
  String get navnirmanShramikSociety => _t('Navnirman Shramik Sahakari Society', 'नवनिर्माण श्रमिक सहकारी सोसायटी', 'नवनिर्माण श्रमिक सहकारी संस्था');
  String get puneMaharashtra => _t('Pune, Maharashtra', 'पुणे, महाराष्ट्र', 'पुणे, महाराष्ट्र');

  String get servicePlumbingDesc => _t('Pipe fitting, repair, installation and water supply', 'पाइप फिटिंग, मरम्मत, स्थापना और पानी की आपूर्ति', 'पाईप फिटिंग, दुरुस्ती, स्थापना आणि पाणीपुरवठा');
  String get serviceElectricianDesc => _t('Wiring, repair, installation and electrical work', 'वायरिंग, मरम्मत, स्थापना और बिजली का काम', 'वायरिंग, दुरुस्ती, स्थापना आणि विजेचे काम');
  String get serviceCarpenterDesc => _t('Wood work, furniture, doors and windows', 'लकड़ी का काम, फर्नीचर, दरवाजे और खिड़कियां', 'लाकडाचे काम, फर्निचर, दारे आणि खिडक्या');
  String get servicePainterName => _t('Painter', 'पेंटर / रंगसाज', 'पेंटर / रंगारी');
  String get servicePainterDesc => _t('Wall painting, finishing and polishing', 'दीवार पेंटिंग, फिनिशिंग और पॉलिशिंग', 'भिंत पेंटिंग, फिनिशिंग आणि पॉलिशिंग');
  String get serviceMasonName => _t('Mason', 'मिस्त्री / राजगीर', 'गवंडी');
  String get serviceMasonDesc => _t('Brick work, plaster and construction', 'ईंट का काम, प्लास्टर और निर्माण', 'विटांचे काम, प्लास्टर आणि बांधकाम');
  String get serviceWaterName => _t('Water-related Work', 'पानी से संबंधित काम', 'पाण्याशी संबंधित काम');
  String get serviceWaterDesc => _t('Water tank, leakage, drainage and pipeline work', 'पानी की टंकी, रिसाव, जल निकासी और पाइपलाइन का काम', 'पाण्याची टाकी, गळती, ड्रेनेज आणि पाइपलाइनचे काम');
  String get serviceGardenerName => _t('Gardener', 'माली', 'माळी');
  String get serviceGardenerDesc => _t('Garden cleaning, plant care and landscaping', 'बगीचे की सफाई, पौधों की देखभाल और भूनिर्माण', 'बागकाम, वनस्पतींची काळजी आणि लँडस्केपिंग');
  String get serviceOtherDesc => _t('Other general services', 'अन्य सामान्य सेवाएं', 'इतर सामान्य सेवा');
  
  // Dynamic names resolver (to map from hardcoded strings if needed)
  String getSocietyName(String englishName) {
    switch (englishName) {
      case 'Seva Shram Cooperative Society': return sevaShramSociety;
      case 'Janata Kamgar Sahakari Society': return janataKamgarSociety;
      case 'Shramik Vikas Cooperative Society': return shramikVikasSociety;
      case 'Maitri Cooperative Society': return maitriSociety;
      case 'Ekta Kamgar Sahakari Society': return ektaKamgarSociety;
      case 'Navnirman Shramik Sahakari Society': return navnirmanShramikSociety;
      default: return englishName;
    }
  }

  String getServiceName(String englishName) {
    switch (englishName) {
      case 'Plumbing': return plumbing;
      case 'Electrician': return electrician;
      case 'Carpenter': return carpenter;
      case 'Painter': return servicePainterName;
      case 'Mason': return serviceMasonName;
      case 'Water-related Work': return serviceWaterName;
      case 'Gardener': return serviceGardenerName;
      case 'Other': return other; // Assuming 'other' exists or fallback
      default: return englishName;
    }
  }
  
  String getServiceDesc(String englishName) {
    switch (englishName) {
      case 'Plumbing': return servicePlumbingDesc;
      case 'Electrician': return serviceElectricianDesc;
      case 'Carpenter': return serviceCarpenterDesc;
      case 'Painter': return servicePainterDesc;
      case 'Mason': return serviceMasonDesc;
      case 'Water-related Work': return serviceWaterDesc;
      case 'Gardener': return serviceGardenerDesc;
      case 'Other': return serviceOtherDesc;
      default: return '';
    }
  }
"""

with open('lib/l10n/customer_strings.dart', 'r', encoding='utf-8') as f:
    lines = f.readlines()

for i in range(len(lines)-1, -1, -1):
    if lines[i].strip() == '}':
        lines.insert(i, missing_strings)
        break

with open('lib/l10n/customer_strings.dart', 'w', encoding='utf-8') as f:
    f.writelines(lines)
