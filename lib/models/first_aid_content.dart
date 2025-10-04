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
    // Add more titles from the original file...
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
    // Add more categories from the original file...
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

  // Helper function to translate disaster types
  static String translateDisasterType(String disasterType, String languageCode) {
    String key = disasterType.toLowerCase().replaceAll(' ', '_');
    return disasterTypes[key]?[languageCode] ?? disasterType;
  }

  // Helper function to get all translated disaster types for a guide
  static List<String> getTranslatedDisasterTypes(List<String> originalTypes, String languageCode) {
    return originalTypes.map((type) => translateDisasterType(type, languageCode)).toList();
  }

  // Complete multilingual first aid guide data structure
  static List<Map<String, dynamic>> getFirstAidGuide(String languageCode) {
    return [
      {
        "key": "cpr_during_disasters",
        "title": titles['cpr_during_disasters']?[languageCode] ?? titles['cpr_during_disasters']?['en'],
        "category": categories['life_saving']?[languageCode] ?? categories['life_saving']?['en'],
        "disasterTypes": getTranslatedDisasterTypes(["Flood", "Earthquake", "Cyclone", "General Emergency"], languageCode),
        "steps": [
          // Add steps from the original file...
        ],
        "icon": "favorite",
        "videoUrl": "videos/cpr_emergency_response.webm",
        "videoTitle": "CPR During Disasters Guide",
      },
      // Add more guides from the original file...
    ];
  }
}