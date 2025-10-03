class FirstAidContent {
  // First Aid Guide Titles
  static const Map<String, Map<String, String>> titles = {
    'cpr_during_disasters': {
      'en': 'CPR During Disasters',
      'hi': 'आपदाओं के दौरान सीपीआर',
      'mr': 'आपत्तींच्या वेळी सीपीआर',
    },
    'wound_care_bleeding_control': {
      'en': 'Wound Care & Bleeding Control',
      'hi': 'घाव देखभाल और खून बहना रोकना',
      'mr': 'जखमेची काळजी आणि रक्तस्राव नियंत्रण',
    },
    'jaw_injury_head_trauma': {
      'en': 'Jaw Injury & Head Trauma',
      'hi': 'जबड़े की चोट और सिर की चोट',
      'mr': 'जबड्याची दुखापत आणि डोक्याची इजा',
    },
    'fracture_stabilization': {
      'en': 'Fracture Stabilization',
      'hi': 'फ्रैक्चर स्थिरीकरण',
      'mr': 'फ्रॅक्चर स्थिरीकरण',
    },
    'burn_treatment': {
      'en': 'Burn Treatment',
      'hi': 'जलने का इलाज',
      'mr': 'जळण्याचा उपचार',
    },
    'cut_treatment_wound_care': {
      'en': 'Cut Treatment & Wound Care',
      'hi': 'कटने का इलाज और घाव की देखभाल',
      'mr': 'कापण्याचा उपचार आणि जखमेची काळजी',
    },
    'head_to_toe_assessment': {
      'en': 'Head-to-Toe Assessment',
      'hi': 'सिर से पैर तक मूल्यांकन',
      'mr': 'डोक्यापासून पायापर्यंत मूल्यांकन',
    },
    'shock_treatment': {
      'en': 'Shock Treatment',
      'hi': 'शॉक का इलाज',
      'mr': 'शॉकचा उपचार',
    },
  };

  // First Aid Categories
  static const Map<String, Map<String, String>> categories = {
    'life_saving': {
      'en': 'Life-Saving',
      'hi': 'जीवन-रक्षक',
      'mr': 'जीवनरक्षक',
    },
    'trauma_care': {
      'en': 'Trauma Care',
      'hi': 'आघात देखभाल',
      'mr': 'आघात काळजी',
    },
    'emergency_care': {
      'en': 'Emergency Care',
      'hi': 'आपातकालीन देखभाल',
      'mr': 'आपत्कालीन काळजी',
    },
    'basic_first_aid': {
      'en': 'Basic First Aid',
      'hi': 'बुनियादी प्राथमिक चिकित्सा',
      'mr': 'मूलभूत प्राथमिक वैद्यकीय मदत',
    },
    'emergency_assessment': {
      'en': 'Emergency Assessment',
      'hi': 'आपातकालीन मूल्यांकन',
      'mr': 'आपत्कालीन मूल्यांकन',
    },
  };

  // Modal Headers
  static const Map<String, String> modalTitle = {
    'en': 'Medical First Aid Guide',
    'hi': 'चिकित्सा प्राथमिक चिकित्सा गाइड',
    'mr': 'वैद्यकीय प्राथमिक वैद्यकीय मदत मार्गदर्शक',
  };

  static const Map<String, String> modalSubtitle = {
    'en': 'Emergency medical procedures for disaster situations',
    'hi': 'आपदा स्थितियों के लिए आपातकालीन चिकित्सा प्रक्रियाएं',
    'mr': 'आपत्ती परिस्थितींसाठी आपत्कालीन वैद्यकीय प्रक्रिया',
  };

  static const Map<String, String> visualGuide = {
    'en': 'Visual Guide',
    'hi': 'दृश्य गाइड',
    'mr': 'दृश्य मार्गदर्शक',
  };

  static const Map<String, String> emergencyProcedureSteps = {
    'en': 'Emergency Procedure Steps:',
    'hi': 'आपातकालीन प्रक्रिया के चरण:',
    'mr': 'आपत्कालीन प्रक्रियेचे पावले:',
  };

  static const Map<String, String> watchVideo = {
    'en': 'Watch',
    'hi': 'देखें',
    'mr': 'पहा',
  };

  // CPR During Disasters Steps
  static const Map<String, List<String>> cprDuringDisastersSteps = {
    'en': [
      "Ensure area safety - check for electrical hazards, debris, or contaminated water",
      "Check responsiveness and breathing",
      "Call for help immediately (911 or local emergency)",
      "Position on firm, flat surface away from hazards",
      "Place hands on center of chest, interlock fingers",
      "Push hard and fast at least 2 inches deep, 100-120 compressions/minute",
      "Allow complete chest recoil between compressions",
      "Give 30 compressions, then 2 rescue breaths if trained",
      "Continue cycles until emergency services arrive"
    ],
    'hi': [
      "क्षेत्र की सुरक्षा सुनिश्चित करें - बिजली के खतरे, मलबे या दूषित पानी की जांच करें",
      "प्रतिक्रिया और सांस की जांच करें",
      "तुरंत मदद के लिए कॉल करें (112 या स्थानीय आपातकाल)",
      "खतरों से दूर मजबूत, समतल सतह पर स्थिति बनाएं",
      "छाती के केंद्र पर हाथ रखें, उंगलियों को जोड़ें",
      "कम से कम 2 इंच गहरा, 100-120 संपीड़न/मिनट की दर से जोर से और तेज दबाएं",
      "संपीड़न के बीच छाती को पूरी तरह वापस आने दें",
      "30 संपीड़न दें, फिर प्रशिक्षित होने पर 2 बचाव सांस दें",
      "आपातकालीन सेवाओं के आने तक चक्र जारी रखें"
    ],
    'mr': [
      "क्षेत्राची सुरक्षा सुनिश्चित करा - विद्युत धोके, ढिगारे किंवा दूषित पाण्याची तपासणी करा",
      "प्रतिसाद आणि श्वासोच्छवासाची तपासणी करा",
      "ताबडतोब मदतीसाठी कॉल करा (112 किंवा स्थानिक आपत्कालीन)",
      "धोक्यांपासून दूर मजबूत, सपाट पृष्ठभागावर स्थिती घ्या",
      "छातीच्या मध्यभागी हात ठेवा, बोटे जोडा",
      "किमान 2 इंच खोल, 100-120 कम्प्रेशन/मिनिटाच्या दराने जोरात आणि वेगाने दाबा",
      "कम्प्रेशन दरम्यान छाती पूर्णपणे परत येऊ द्या",
      "30 कम्प्रेशन द्या, नंतर प्रशिक्षित असल्यास 2 बचाव श्वास द्या",
      "आपत्कालीन सेवा येईपर्यंत चक्र सुरू ठेवा"
    ],
  };

  // Wound Care & Bleeding Control Steps
  static const Map<String, List<String>> woundCareBleedingControlSteps = {
    'en': [
      "Ensure your safety first - wear gloves if available",
      "Assess wound severity and location",
      "Apply direct pressure with clean cloth or sterile gauze",
      "Maintain firm, continuous pressure",
      "If bleeding soaks through, add more dressings without removing first layer",
      "Elevate injured area above heart level if possible",
      "Apply pressure bandage to secure dressing",
      "Monitor for signs of shock",
      "Seek immediate medical attention for severe wounds"
    ],
    'hi': [
      "पहले अपनी सुरक्षा सुनिश्चित करें - यदि उपलब्ध हो तो दस्ताने पहनें",
      "घाव की गंभीरता और स्थान का आकलन करें",
      "साफ कपड़े या बाँझ गॉज़ से सीधा दबाव डालें",
      "मजबूत, निरंतर दबाव बनाए रखें",
      "यदि खून रिस जाए तो पहली परत हटाए बिना अधिक ड्रेसिंग जोड़ें",
      "यदि संभव हो तो घायल क्षेत्र को दिल के स्तर से ऊपर उठाएं",
      "ड्रेसिंग को सुरक्षित करने के लिए दबाव बैंडेज लगाएं",
      "शॉक के संकेतों की निगरानी करें",
      "गंभीर घावों के लिए तुरंत चिकित्सा सहायता लें"
    ],
    'mr': [
      "प्रथम आपली सुरक्षा सुनिश्चित करा - उपलब्ध असल्यास हातमोजे घाला",
      "जखमेची तीव्रता आणि स्थान यांचे मूल्यांकन करा",
      "स्वच्छ कापड किंवा निर्जंतुकीकृत कापसाने थेट दबाव टाका",
      "मजबूत, सतत दबाव राखा",
      "रक्तस्राव झिरपत असल्यास पहिला थर काढल्याशिवाय अधिक ड्रेसिंग जोडा",
      "शक्य असल्यास जखमी भाग हृदयाच्या पातळीपेक्षा वर उचला",
      "ड्रेसिंग सुरक्षित करण्यासाठी दबाव पट्टी लावा",
      "शॉकच्या लक्षणांचे निरीक्षण करा",
      "गंभीर जखमांसाठी तातडीने वैद्यकीय मदत घ्या"
    ],
  };

  // Jaw Injury & Head Trauma Steps
  static const Map<String, List<String>> jawInjuryHeadTraumaSteps = {
    'en': [
      "Keep person still and calm",
      "Support jaw gently without forcing movement",
      "Check for breathing difficulties",
      "Do not remove objects embedded in wounds",
      "Apply cold compress to reduce swelling",
      "Support jaw with soft bandage if needed",
      "Monitor consciousness level",
      "Prepare for possible vomiting - position safely",
      "Get immediate medical help"
    ],
    'hi': [
      "व्यक्ति को शांत और स्थिर रखें",
      "जबड़े को जबरदस्ती हिलाए बिना धीरे से सहारा दें",
      "सांस लेने में कठिनाई की जांच करें",
      "घावों में धंसी हुई वस्तुओं को न निकालें",
      "सूजन कम करने के लिए ठंडी सिकाई करें",
      "यदि आवश्यक हो तो नरम पट्टी से जबड़े को सहारा दें",
      "चेतना के स्तर की निगरानी करें",
      "संभावित उल्टी के लिए तैयार रहें - सुरक्षित स्थिति में रखें",
      "तुरंत चिकित्सा सहायता लें"
    ],
    'mr': [
      "व्यक्तीला शांत आणि स्थिर ठेवा",
      "हालचाल जबरदस्तीने न करता जबड्याला हळूवारपणे आधार द्या",
      "श्वासोच्छवासात अडचण येत असल्यास तपासा",
      "जखमांमध्ये खोलवर गेलेल्या वस्तू काढू नका",
      "सूज कमी करण्यासाठी थंड पट्टी लावा",
      "आवश्यक असल्यास मऊ पट्टीने जबड्याला आधार द्या",
      "चेतनेच्या पातळीचे निरीक्षण करा",
      "संभाव्य उलट्यासाठी तयार रहा - सुरक्षित स्थितीत ठेवा",
      "तातडीने वैद्यकीय मदत घ्या"
    ],
  };

  // Fracture Stabilization Steps
  static const Map<String, List<String>> fractureStabilizationSteps = {
    'en': [
      "Do not move person if spinal injury suspected",
      "Check circulation below injury (pulse, color, sensation)",
      "Immobilize fracture in position found",
      "Support joints above and below fracture",
      "Use splints - boards, magazines, or rigid materials",
      "Pad splints to prevent pressure points",
      "Secure with bandages, cloth strips, or tape",
      "Re-check circulation after splinting",
      "Monitor for shock and transport carefully"
    ],
    'hi': [
      "रीढ़ की हड्डी की चोट का संदेह हो तो व्यक्ति को न हिलाएं",
      "चोट के नीचे रक्त संचार की जांच करें (नाड़ी, रंग, संवेदना)",
      "फ्रैक्चर को मिली स्थिति में स्थिर करें",
      "फ्रैक्चर के ऊपर और नीचे के जोड़ों को सहारा दें",
      "स्प्लिंट का उपयोग करें - बोर्ड, पत्रिकाएं या कठोर सामग्री",
      "दबाव बिंदुओं को रोकने के लिए स्प्लिंट पर गद्दी लगाएं",
      "पट्टियों, कपड़े की पट्टियों या टेप से सुरक्षित करें",
      "स्प्लिंटिंग के बाद रक्त संचार की दोबारा जांच करें",
      "शॉक की निगरानी करें और सावधानी से परिवहन करें"
    ],
    'mr': [
      "पाठीच्या कण्याची दुखापत संशयित असल्यास व्यक्तीला हलवू नका",
      "दुखापतीच्या खाली रक्ताभिसरण तपासा (नाडी, रंग, संवेदना)",
      "फ्रॅक्चर मिळालेल्या स्थितीत स्थिर करा",
      "फ्रॅक्चरच्या वर आणि खाली असलेल्या सांध्यांना आधार द्या",
      "स्प्लिंट वापरा - बोर्ड, मासिके किंवा कठोर साहित्य",
      "दबाव बिंदू टाळण्यासाठी स्प्लिंटवर पॅडिंग करा",
      "पट्टी, कापडाच्या पट्ट्या किंवा टेपने सुरक्षित करा",
      "स्प्लिंटिंगनंतर रक्ताभिसरण पुन्हा तपासा",
      "शॉकचे निरीक्षण करा आणि काळजीपूर्वक वाहतूक करा"
    ],
  };

  // Burn Treatment Steps
  static const Map<String, List<String>> burnTreatmentSteps = {
    'en': [
      "Remove person from heat source safely",
      "Stop the burning process - drop, roll if on fire",
      "Cool burn with cool (not cold) water for 10-15 minutes",
      "Remove jewelry and tight clothing before swelling",
      "Do not break blisters or apply ice",
      "Cover with sterile, non-stick dressing",
      "For severe burns, wrap loosely and avoid water",
      "Treat for shock - elevate legs, keep warm",
      "Seek immediate medical attention for severe burns"
    ],
    'hi': [
      "व्यक्ति को गर्मी के स्रोत से सुरक्षित रूप से हटाएं",
      "जलने की प्रक्रिया को रोकें - गिरें, आग लगी हो तो लुढ़कें",
      "जले हुए स्थान को 10-15 मिनट तक ठंडे (बर्फीले नहीं) पानी से ठंडा करें",
      "सूजन से पहले गहने और तंग कपड़े हटा दें",
      "छाले न फोड़ें या बर्फ न लगाएं",
      "बाँझ, नॉन-स्टिक ड्रेसिंग से ढकें",
      "गंभीर जलन के लिए, ढीले से लपेटें और पानी से बचें",
      "शॉक के लिए इलाज करें - पैर उठाएं, गर्म रखें",
      "गंभीर जलन के लिए तुरंत चिकित्सा सहायता लें"
    ],
    'mr': [
      "व्यक्तीला उष्णता स्रोतापासून सुरक्षितपणे काढा",
      "जळण्याची प्रक्रिया थांबवा - पडा, आग लागली असल्यास लोळा",
      "जळालेल्या जागेला 10-15 मिनिटे थंड (बर्फाळ नाही) पाण्याने थंड करा",
      "सूज येण्यापूर्वी दागिने आणि घट्ट कपडे काढा",
      "फोड फोडू नका किंवा बर्फ लावू नका",
      "निर्जंतुक, नॉन-स्टिक ड्रेसिंगने झाका",
      "गंभीर भाजण्यासाठी, सैलपणे गुंडाळा आणि पाणी टाळा",
      "शॉकसाठी उपचार करा - पाय वर करा, उबदार ठेवा",
      "गंभीर भाजण्यासाठी तातडीने वैद्यकीय मदत घ्या"
    ],
  };

  // Cut Treatment & Wound Care Steps
  static const Map<String, List<String>> cutTreatmentWoundCareSteps = {
    'en': [
      "Clean your hands before treating wound",
      "Control bleeding with direct pressure",
      "Clean wound gently with clean water if available",
      "Apply antibiotic ointment if available",
      "Cover with sterile bandage or clean cloth",
      "Change dressing regularly and keep dry",
      "Watch for signs of infection (redness, swelling, warmth)",
      "Seek medical attention for deep cuts or signs of infection"
    ],
    'hi': [
      "घाव का इलाज करने से पहले अपने हाथ साफ करें",
      "सीधे दबाव से खून बहना रोकें",
      "यदि उपलब्ध हो तो साफ पानी से घाव को धीरे से साफ करें",
      "यदि उपलब्ध हो तो एंटीबायोटिक मरहम लगाएं",
      "बाँझ पट्टी या साफ कपड़े से ढकें",
      "नियमित रूप से ड्रेसिंग बदलें और सूखा रखें",
      "संक्रमण के संकेतों को देखें (लालिमा, सूजन, गर्मी)",
      "गहरे कटने या संक्रमण के संकेतों के लिए चिकित्सा सहायता लें"
    ],
    'mr': [
      "जखमेवर उपचार करण्यापूर्वी आपले हात स्वच्छ करा",
      "थेट दबावाने रक्तस्राव नियंत्रित करा",
      "उपलब्ध असल्यास स्वच्छ पाण्याने जखम हळूवारपणे स्वच्छ करा",
      "उपलब्ध असल्यास प्रतिजैविक मलम लावा",
      "निर्जंतुक पट्टी किंवा स्वच्छ कापडाने झाका",
      "नियमितपणे ड्रेसिंग बदला आणि कोरडे ठेवा",
      "संसर्गाची चिन्हे पहा (लालसरपणा, सूज, उष्णता)",
      "खोल कापण्यासाठी किंवा संसर्गाच्या चिन्हांसाठी वैद्यकीय मदत घ्या"
    ],
  };

  // Head-to-Toe Assessment Steps
  static const Map<String, List<String>> headToToeAssessmentSteps = {
    'en': [
      "Ensure scene safety before approaching victim",
      "Check responsiveness - tap shoulders, call name",
      "Assess airway, breathing, and circulation (ABCs)",
      "Examine head and neck for injuries",
      "Check chest for breathing difficulties",
      "Assess abdomen for pain or distension",
      "Examine arms and legs for fractures",
      "Look for bleeding, burns, or other obvious injuries",
      "Monitor vital signs and consciousness level",
      "Document findings and communicate to emergency services"
    ],
    'hi': [
      "पीड़ित के पास जाने से पहले दृश्य की सुरक्षा सुनिश्चित करें",
      "प्रतिक्रिया की जांच करें - कंधे थपथपाएं, नाम पुकारें",
      "वायुमार्ग, सांस और रक्त संचार (ABCs) का आकलन करें",
      "सिर और गर्दन की चोटों की जांच करें",
      "सांस लेने में कठिनाई के लिए छाती की जांच करें",
      "दर्द या फूलने के लिए पेट का आकलन करें",
      "फ्रैक्चर के लिए बाहों और पैरों की जांच करें",
      "खून बहना, जलना या अन्य स्पष्ट चोटों को देखें",
      "जीवन संकेतों और चेतना के स्तर की निगरानी करें",
      "निष्कर्षों का दस्तावेजीकरण करें और आपातकालीन सेवाओं को सूचित करें"
    ],
    'mr': [
      "पीडितेकडे जाण्यापूर्वी दृश्याची सुरक्षितता सुनिश्चित करा",
      "प्रतिसाद तपासा - खांदे थोपटा, नाव हाका",
      "वायुमार्ग, श्वासोच्छवास आणि रक्ताभिसरण (ABCs) चे मूल्यांकन करा",
      "डोके आणि मानेच्या दुखापतींची तपासणी करा",
      "श्वासोच्छवासातील अडचणीसाठी छातीची तपासणी करा",
      "वेदना किंवा फुगव्यासाठी पोटाचे मूल्यांकन करा",
      "फ्रॅक्चरसाठी हात आणि पायांची तपासणी करा",
      "रक्तस्राव, भाजणे किंवा इतर स्पष्ट जखमा पहा",
      "जीवन चिन्हे आणि चेतनेच्या पातळीचे निरीक्षण करा",
      "निष्कर्षांचे दस्तऐवजीकरण करा आणि आपत्कालीन सेवांना कळवा"
    ],
  };

  // Shock Treatment Steps
  static const Map<String, List<String>> shockTreatmentSteps = {
    'en': [
      "Keep person lying down in safe location",
      "Elevate legs 8-12 inches if no spinal injury suspected",
      "Keep person warm with blankets or clothing",
      "Loosen tight clothing around neck and chest",
      "Do not give food or water",
      "Monitor breathing and pulse regularly",
      "Reassure and keep person calm",
      "Turn on side if vomiting occurs",
      "Get emergency medical help immediately"
    ],
    'hi': [
      "व्यक्ति को सुरक्षित स्थान पर लेटाकर रखें",
      "यदि रीढ़ की चोट का संदेह न हो तो पैरों को 8-12 इंच ऊपर उठाएं",
      "कंबल या कपड़ों से व्यक्ति को गर्म रखें",
      "गर्दन और छाती के आसपास के तंग कपड़े ढीले करें",
      "खाना या पानी न दें",
      "सांस और नाड़ी की नियमित निगरानी करें",
      "आश्वासन दें और व्यक्ति को शांत रखें",
      "उल्टी होने पर बगल में लिटाएं",
      "तुरंत आपातकालीन चिकित्सा सहायता लें"
    ],
    'mr': [
      "व्यक्तीला सुरक्षित ठिकाणी झोपून ठेवा",
      "पाठीच्या कण्याच्या दुखापतीचा संशय नसल्यास पाय 8-12 इंच वर करा",
      "ब्लँकेट किंवा कपड्यांनी व्यक्तीला उबदार ठेवा",
      "मान आणि छातीभोवतीचे घट्ट कपडे सैल करा",
      "अन्न किंवा पाणी देऊ नका",
      "श्वासोच्छवास आणि नाडीचे नियमित निरीक्षण करा",
      "धीर द्या आणि व्यक्तीला शांत ठेवा",
      "उलटी झाल्यास बाजूला फिरवा",
      "तातडीने आपत्कालीन वैद्यकीय मदत घ्या"
    ],
  };

  // Image Guides (Visual descriptions)
  static const Map<String, Map<String, String>> imageGuides = {
    'cpr_during_disasters': {
      'en': 'Show hand placement on chest center, compression depth demonstration',
      'hi': 'छाती के केंद्र पर हाथ की स्थिति दिखाएं, संपीड़न गहराई का प्रदर्शन',
      'mr': 'छातीच्या मध्यभागी हाताची स्थिती दाखवा, कम्प्रेशन खोलीचे प्रात्यक्षिक',
    },
    'wound_care_bleeding_control': {
      'en': 'Direct pressure application, pressure point locations, proper bandaging',
      'hi': 'सीधा दबाव अनुप्रयोग, दबाव बिंदु स्थान, उचित पट्टी',
      'mr': 'थेट दबाव वापर, दबाव बिंदू स्थाने, योग्य पट्टी',
    },
    'jaw_injury_head_trauma': {
      'en': 'Jaw support positioning, bandage application, airway protection',
      'hi': 'जबड़े की सहायता स्थिति, पट्टी अनुप्रयोग, वायुमार्ग सुरक्षा',
      'mr': 'जबड्याची आधार स्थिती, पट्टी वापर, वायुमार्ग संरक्षण',
    },
    'fracture_stabilization': {
      'en': 'Splinting techniques, immobilization methods, circulation checks',
      'hi': 'स्प्लिंटिंग तकनीक, स्थिरीकरण विधियां, रक्त संचार जांच',
      'mr': 'स्प्लिंटिंग तंत्र, स्थिरीकरण पद्धती, रक्ताभिसरण तपासणी',
    },
    'burn_treatment': {
      'en': 'Burn severity assessment, cooling techniques, proper dressing application',
      'hi': 'जलन गंभीरता मूल्यांकन, शीतलन तकनीक, उचित ड्रेसिंग अनुप्रयोग',
      'mr': 'भाजण्याची तीव्रता मूल्यांकन, थंड करण्याची तंत्रे, योग्य ड्रेसिंग वापर',
    },
    'cut_treatment_wound_care': {
      'en': 'Wound cleaning technique, bandage application, infection signs',
      'hi': 'घाव सफाई तकनीक, पट्टी अनुप्रयोग, संक्रमण के संकेत',
      'mr': 'जखम स्वच्छता तंत्र, पट्टी वापर, संसर्गाची चिन्हे',
    },
    'head_to_toe_assessment': {
      'en': 'Systematic assessment technique, vital sign checks, injury documentation',
      'hi': 'व्यवस्थित मूल्यांकन तकनीक, जीवन संकेत जांच, चोट दस्तावेजीकरण',
      'mr': 'पद्धतशीर मूल्यांकन तंत्र, जीवन चिन्ह तपासणी, दुखापत दस्तऐवजीकरण',
    },
    'shock_treatment': {
      'en': 'Proper positioning, leg elevation, warming techniques',
      'hi': 'उचित स्थिति, पैर उठाना, गर्म करने की तकनीक',
      'mr': 'योग्य स्थिती, पाय उंचावणे, उबदार करण्याची तंत्रे',
    },
  };

  // Video Titles
  static const Map<String, Map<String, String>> videoTitles = {
    'cpr_during_disasters': {
      'en': 'CPR During Disasters Guide',
      'hi': 'आपदाओं के दौरान सीपीआर गाइड',
      'mr': 'आपत्तींच्या वेळी सीपीआर मार्गदर्शक',
    },
    'wound_care_bleeding_control': {
      'en': 'Wound Care and Bleeding Control',
      'hi': 'घाव देखभाल और खून बहना नियंत्रण',
      'mr': 'जखमेची काळजी आणि रक्तस्राव नियंत्रण',
    },
    'jaw_injury_head_trauma': {
      'en': 'Jaw Injury Bandage Technique',
      'hi': 'जबड़े की चोट पट्टी तकनीक',
      'mr': 'जबड्याच्या दुखापतीची पट्टी तंत्र',
    },
    'fracture_stabilization': {
      'en': 'Fracture Stabilization Guide',
      'hi': 'फ्रैक्चर स्थिरीकरण गाइड',
      'mr': 'फ्रॅक्चर स्थिरीकरण मार्गदर्शक',
    },
    'burn_treatment': {
      'en': 'Burn Treatment Guide',
      'hi': 'जलने का इलाज गाइड',
      'mr': 'जळण्याच्या उपचाराचे मार्गदर्शक',
    },
    'cut_treatment_wound_care': {
      'en': 'Cut Treatment Guide',
      'hi': 'कटने का इलाज गाइड',
      'mr': 'कापण्याच्या उपचाराचे मार्गदर्शक',
    },
    'head_to_toe_assessment': {
      'en': 'Head-to-Toe Assessment Guide',
      'hi': 'सिर से पैर तक मूल्यांकन गाइड',
      'mr': 'डोक्यापासून पायापर्यंत मूल्यांकन मार्गदर्शक',
    },
    'shock_treatment': {
      'en': 'Shock Treatment Protocol',
      'hi': 'शॉक उपचार प्रोटोकॉल',
      'mr': 'शॉक उपचार प्रोटोकॉल',
    },
  };

  // Disaster Types Translations
  static const Map<String, Map<String, String>> disasterTypes = {
    'flood': {
      'en': 'Flood',
      'hi': 'बाढ़',
      'mr': 'पूर',
    },
    'earthquake': {
      'en': 'Earthquake',
      'hi': 'भूकंप',
      'mr': 'भूकंप',
    },
    'cyclone': {
      'en': 'Cyclone',
      'hi': 'चक्रवात',
      'mr': 'चक्रीवादळ',
    },
    'general_emergency': {
      'en': 'General Emergency',
      'hi': 'सामान्य आपातकाल',
      'mr': 'सामान्य आपत्कालीन',
    },
    'forest_fire': {
      'en': 'Forest Fire',
      'hi': 'वन आग',
      'mr': 'वन आग',
    },
    'all_disasters': {
      'en': 'All Disasters',
      'hi': 'सभी आपदाएं',
      'mr': 'सर्व आपत्ती',
    },
  };

  // Complete multilingual first aid guide data structure
  static Map<String, dynamic> getFirstAidGuide(String languageCode) {
    return [
      {
        "key": "cpr_during_disasters",
        "title": titles['cpr_during_disasters']?[languageCode] ?? titles['cpr_during_disasters']?['en'],
        "category": categories['life_saving']?[languageCode] ?? categories['life_saving']?['en'],
        "disasterTypes": ["Flood", "Earthquake", "Cyclone", "General Emergency"],
        "steps": cprDuringDisastersSteps[languageCode] ?? cprDuringDisastersSteps['en'],
        "icon": "favorite",
        "videoUrl": "videos/cpr_emergency_response.webm",
        "videoTitle": videoTitles['cpr_during_disasters']?[languageCode] ?? videoTitles['cpr_during_disasters']?['en'],
        "imageGuide": imageGuides['cpr_during_disasters']?[languageCode] ?? imageGuides['cpr_during_disasters']?['en'],
      },
      {
        "key": "wound_care_bleeding_control",
        "title": titles['wound_care_bleeding_control']?[languageCode] ?? titles['wound_care_bleeding_control']?['en'],
        "category": categories['trauma_care']?[languageCode] ?? categories['trauma_care']?['en'],
        "disasterTypes": ["Earthquake", "Forest Fire", "Cyclone", "General Emergency"],
        "steps": woundCareBleedingControlSteps[languageCode] ?? woundCareBleedingControlSteps['en'],
        "icon": "healing",
        "videoUrl": "videos/wound_care_bleeding.webm",
        "videoTitle": videoTitles['wound_care_bleeding_control']?[languageCode] ?? videoTitles['wound_care_bleeding_control']?['en'],
        "imageGuide": imageGuides['wound_care_bleeding_control']?[languageCode] ?? imageGuides['wound_care_bleeding_control']?['en'],
      },
      {
        "key": "jaw_injury_head_trauma",
        "title": titles['jaw_injury_head_trauma']?[languageCode] ?? titles['jaw_injury_head_trauma']?['en'],
        "category": categories['trauma_care']?[languageCode] ?? categories['trauma_care']?['en'],
        "disasterTypes": ["Earthquake", "Cyclone", "General Emergency"],
        "steps": jawInjuryHeadTraumaSteps[languageCode] ?? jawInjuryHeadTraumaSteps['en'],
        "icon": "face",
        "videoUrl": "videos/jaw_injury_bandage.webm",
        "videoTitle": videoTitles['jaw_injury_head_trauma']?[languageCode] ?? videoTitles['jaw_injury_head_trauma']?['en'],
        "imageGuide": imageGuides['jaw_injury_head_trauma']?[languageCode] ?? imageGuides['jaw_injury_head_trauma']?['en'],
      },
      {
        "key": "fracture_stabilization",
        "title": titles['fracture_stabilization']?[languageCode] ?? titles['fracture_stabilization']?['en'],
        "category": categories['trauma_care']?[languageCode] ?? categories['trauma_care']?['en'],
        "disasterTypes": ["Earthquake", "Cyclone", "General Emergency"],
        "steps": fractureStabilizationSteps[languageCode] ?? fractureStabilizationSteps['en'],
        "icon": "healing",
        "videoUrl": "videos/fracture_stabilization.webm",
        "videoTitle": videoTitles['fracture_stabilization']?[languageCode] ?? videoTitles['fracture_stabilization']?['en'],
        "imageGuide": imageGuides['fracture_stabilization']?[languageCode] ?? imageGuides['fracture_stabilization']?['en'],
      },
      {
        "key": "burn_treatment",
        "title": titles['burn_treatment']?[languageCode] ?? titles['burn_treatment']?['en'],
        "category": categories['emergency_care']?[languageCode] ?? categories['emergency_care']?['en'],
        "disasterTypes": ["Forest Fire", "Earthquake", "General Emergency"],
        "steps": burnTreatmentSteps[languageCode] ?? burnTreatmentSteps['en'],
        "icon": "local_fire_department",
        "videoUrl": "videos/burn_treatment.webm",
        "videoTitle": videoTitles['burn_treatment']?[languageCode] ?? videoTitles['burn_treatment']?['en'],
        "imageGuide": imageGuides['burn_treatment']?[languageCode] ?? imageGuides['burn_treatment']?['en'],
      },
      {
        "key": "cut_treatment_wound_care",
        "title": titles['cut_treatment_wound_care']?[languageCode] ?? titles['cut_treatment_wound_care']?['en'],
        "category": categories['basic_first_aid']?[languageCode] ?? categories['basic_first_aid']?['en'],
        "disasterTypes": ["General Emergency", "Forest Fire", "Earthquake"],
        "steps": cutTreatmentWoundCareSteps[languageCode] ?? cutTreatmentWoundCareSteps['en'],
        "icon": "healing",
        "videoUrl": "videos/cut_treatment.webm",
        "videoTitle": videoTitles['cut_treatment_wound_care']?[languageCode] ?? videoTitles['cut_treatment_wound_care']?['en'],
        "imageGuide": imageGuides['cut_treatment_wound_care']?[languageCode] ?? imageGuides['cut_treatment_wound_care']?['en'],
      },
      {
        "key": "head_to_toe_assessment",
        "title": titles['head_to_toe_assessment']?[languageCode] ?? titles['head_to_toe_assessment']?['en'],
        "category": categories['emergency_assessment']?[languageCode] ?? categories['emergency_assessment']?['en'],
        "disasterTypes": ["All Disasters", "General Emergency"],
        "steps": headToToeAssessmentSteps[languageCode] ?? headToToeAssessmentSteps['en'],
        "icon": "personal_injury",
        "videoUrl": "videos/head_to_toe_assessment.webm",
        "videoTitle": videoTitles['head_to_toe_assessment']?[languageCode] ?? videoTitles['head_to_toe_assessment']?['en'],
        "imageGuide": imageGuides['head_to_toe_assessment']?[languageCode] ?? imageGuides['head_to_toe_assessment']?['en'],
      },
      {
        "key": "shock_treatment",
        "title": titles['shock_treatment']?[languageCode] ?? titles['shock_treatment']?['en'],
        "category": categories['emergency_care']?[languageCode] ?? categories['emergency_care']?['en'],
        "disasterTypes": ["All Disasters", "General Emergency"],
        "steps": shockTreatmentSteps[languageCode] ?? shockTreatmentSteps['en'],
        "icon": "monitor_heart",
        "videoUrl": "videos/shock_treatment.webm",
        "videoTitle": videoTitles['shock_treatment']?[languageCode] ?? videoTitles['shock_treatment']?['en'],
        "imageGuide": imageGuides['shock_treatment']?[languageCode] ?? imageGuides['shock_treatment']?['en'],
      },
    ];
  }

  // Helper function to translate disaster types
  static String translateDisasterType(String disasterType, String languageCode) {
    String key = disasterType.toLowerCase().replaceAll(' ', '_');
    return disasterTypes[key]?[languageCode] ?? disasterType;
  }

  // Helper function to get all translated disaster types for a guide
  static List<String> getTranslatedDisasterTypes(List<String> originalTypes, String languageCode) {
    return originalTypes.map((type) => translateDisasterType(type, languageCode)).toList();
  }
}