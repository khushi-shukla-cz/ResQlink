# 🔄 Flutter to React Native Component Mapping Guide

## 📋 **Direct Component Conversion Table**

| Flutter Component | React Native Equivalent | Implementation Notes |
|-------------------|-------------------------|---------------------|
| `MaterialApp` | `NavigationContainer` + `PaperProvider` | Wrap entire app |
| `Scaffold` | `SafeAreaView` + `View` | Safe area handling |
| `AppBar` | Custom header or Stack navigation options | Use `@react-navigation/stack` |
| `BottomNavigationBar` | `@react-navigation/bottom-tabs` | Tab navigation |
| `FloatingActionButton` | Custom `TouchableOpacity` with styling | Create emergency SOS button |
| `Container` | `View` | Basic container |
| `Column` | `View` with `flexDirection: 'column'` | Vertical layout |
| `Row` | `View` with `flexDirection: 'row'` | Horizontal layout |
| `Expanded` | `View` with `flex: 1` | Flexible sizing |
| `Padding` | `View` with `padding` styles | Spacing |
| `Center` | `View` with `justifyContent: 'center', alignItems: 'center'` | Centering |
| `Text` | `Text` | Direct equivalent |
| `RichText` | `Text` with nested `Text` components | Rich formatting |
| `TextField` | `TextInput` | Input field |
| `ElevatedButton` | `TouchableOpacity` or `Button` | Pressable button |
| `IconButton` | `TouchableOpacity` with `Icon` | Custom icon button |
| `Card` | `Card` from `react-native-paper` | Material card |
| `ListTile` | Custom component with `TouchableOpacity` | List item |
| `ListView` | `FlatList` or `SectionList` | Scrollable lists |
| `GridView` | `FlatList` with `numColumns` | Grid layout |
| `SingleChildScrollView` | `ScrollView` | Scrollable content |
| `TabBar` | `@react-navigation/material-top-tabs` | Tab bar |
| `Drawer` | `@react-navigation/drawer` | Side drawer |
| `AlertDialog` | `Alert` API or custom modal | Dialogs |
| `SnackBar` | `react-native-paper` Snackbar | Toast messages |
| `CircularProgressIndicator` | `ActivityIndicator` | Loading spinner |
| `LinearProgressIndicator` | `ProgressBar` from react-native-paper | Progress bar |
| `Image` | `Image` or `FastImage` | Image display |
| `Icon` | `react-native-vector-icons` | Icons |
| `Switch` | `Switch` | Toggle switch |
| `Checkbox` | `Checkbox` from react-native-paper | Checkbox |
| `Radio` | `RadioButton` from react-native-paper | Radio button |
| `Slider` | `@react-native-community/slider` | Range slider |

## 🎨 **Styling Conversion**

### Flutter Widget Styling → React Native StyleSheet

```typescript
// Flutter
Container(
  width: 100.w,
  height: 50.h,
  decoration: BoxDecoration(
    color: Colors.red,
    borderRadius: BorderRadius.circular(8),
    boxShadow: [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 4,
        offset: Offset(0, 2),
      ),
    ],
  ),
  child: Text('Hello'),
)

// React Native
<View style={styles.container}>
  <Text>Hello</Text>
</View>

const styles = StyleSheet.create({
  container: {
    width: '100%',
    height: 50,
    backgroundColor: '#F44336',
    borderRadius: 8,
    elevation: 4, // Android shadow
    shadowColor: '#000', // iOS shadow
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.26,
    shadowRadius: 4,
  },
});
```

## 🗺️ **Screen-by-Screen Conversion Map**

### 1. **Splash Screen Conversion**

**Flutter**: `lib/presentation/splash_screen/splash_screen.dart`
**React Native**: `src/screens/SplashScreen/index.tsx`

```typescript
// Flutter equivalent converted
import React, { useEffect } from 'react';
import { View, Text, StyleSheet, StatusBar } from 'react-native';
import { useNavigation } from '@react-navigation/native';

const SplashScreen: React.FC = () => {
  const navigation = useNavigation();

  useEffect(() => {
    // Initialize app services here
    const initializeApp = async () => {
      // Database initialization
      // Bluetooth service setup
      // Location permissions
      
      setTimeout(() => {
        navigation.navigate('Main' as never);
      }, 2000);
    };

    initializeApp();
  }, [navigation]);

  return (
    <View style={styles.container}>
      <StatusBar backgroundColor="#D32F2F" barStyle="light-content" />
      <Text style={styles.title}>🚨 HackNova Aid</Text>
      <Text style={styles.subtitle}>Emergency Response System</Text>
    </View>
  );
};
```

### 2. **Home Dashboard Conversion**

**Flutter**: `lib/presentation/home_dashboard_screen/home_dashboard_screen.dart`
**React Native**: `src/screens/HomeScreen/index.tsx`

```typescript
// Convert Flutter home dashboard structure
import React, { useState, useEffect } from 'react';
import { View, ScrollView, Text, StyleSheet } from 'react-native';
import { useSelector, useDispatch } from 'react-redux';
import { RootState } from '../../store';

const HomeScreen: React.FC = () => {
  const dispatch = useDispatch();
  const [selectedBottomNavIndex, setSelectedBottomNavIndex] = useState(2);

  // Convert Flutter quick actions
  const quickActions = [
    { title: 'Weather Forecast', icon: 'wb-sunny', onTap: () => {} },
    { title: 'Disaster Alerts', icon: 'warning', onTap: () => {} },
    { title: 'Emergency Map', icon: 'map', onTap: () => {} },
    { title: 'First Aid', icon: 'medical-services', onTap: () => {} },
  ];

  return (
    <ScrollView style={styles.container}>
      {/* Emergency banner */}
      <View style={styles.emergencyBanner}>
        <Text style={styles.bannerTitle}>Emergency Dashboard</Text>
      </View>

      {/* SOS Button - converted from Flutter */}
      <View style={styles.sosContainer}>
        {/* SOS Button Component */}
      </View>

      {/* Quick actions grid - converted from Flutter */}
      <View style={styles.quickActionsGrid}>
        {quickActions.map((action, index) => (
          <QuickActionCard key={index} {...action} />
        ))}
      </View>

      {/* Recent alerts - converted from Flutter */}
      <View style={styles.recentAlerts}>
        <Text style={styles.sectionTitle}>Recent Alerts</Text>
        {/* Alert list component */}
      </View>
    </ScrollView>
  );
};
```

### 3. **Emergency Response Screen Conversion**

**Flutter**: `lib/presentation/emergency_response_screen/emergency_response_screen.dart`
**React Native**: `src/screens/EmergencyResponseScreen/index.tsx`

```typescript
// Convert first aid guides from Flutter
const firstAidGuides = [
  {
    id: 'cpr_disaster',
    title: 'CPR During Disasters',
    category: 'Life-Saving',
    disasterTypes: ['Flood', 'Earthquake', 'Cyclone'],
    steps: [
      'Ensure area safety - check for electrical hazards',
      'Check responsiveness and breathing',
      'Call for help immediately (911)',
      'Position on firm, flat surface',
      'Place hands on center of chest',
      'Push hard and fast 2 inches deep, 100-120 compressions/min',
    ],
    videoUrl: 'videos/cpr_emergency_response.webm',
    icon: 'favorite',
  },
  // ... more guides converted from Flutter
];

const EmergencyResponseScreen: React.FC = () => {
  const [selectedCategory, setSelectedCategory] = useState('All');
  const [searchQuery, setSearchQuery] = useState('');

  return (
    <View style={styles.container}>
      {/* SOS Button at top - converted from Flutter */}
      <View style={styles.sosSection}>
        <EmergencySOSButton />
      </View>

      {/* Category filter - converted from Flutter */}
      <View style={styles.categoryFilter}>
        <ScrollView horizontal showsHorizontalScrollIndicator={false}>
          {categories.map(category => (
            <CategoryChip 
              key={category}
              title={category}
              selected={selectedCategory === category}
              onPress={() => setSelectedCategory(category)}
            />
          ))}
        </ScrollView>
      </View>

      {/* First aid guides list - converted from Flutter */}
      <FlatList
        data={filteredGuides}
        renderItem={({ item }) => <FirstAidCard guide={item} />}
        keyExtractor={item => item.id}
        style={styles.guidesList}
      />
    </View>
  );
};
```

### 4. **Bluetooth SOS Screen Conversion**

**Flutter**: `lib/presentation/bluetooth_sos_screen/bluetooth_sos_screen.dart`
**React Native**: `src/screens/BluetoothSOSScreen/index.tsx`

```typescript
// Convert Bluetooth service from Flutter
import BluetoothSerial from 'react-native-bluetooth-serial-next';

const BluetoothSOSScreen: React.FC = () => {
  const [devices, setDevices] = useState<BluetoothDevice[]>([]);
  const [messages, setMessages] = useState<DisasterMessage[]>([]);
  const [connectionStatus, setConnectionStatus] = useState<Record<string, boolean>>({});

  // Convert Flutter Bluetooth initialization
  useEffect(() => {
    initializeBluetoothService();
  }, []);

  const initializeBluetoothService = async () => {
    try {
      // Request permissions
      await requestBluetoothPermissions();
      
      // Enable Bluetooth
      await BluetoothSerial.enable();
      
      // Start device discovery
      await discoverDevices();
    } catch (error) {
      console.error('Bluetooth initialization error:', error);
    }
  };

  // Convert Flutter emergency SOS function
  const sendEmergencySOS = async () => {
    const sosMessage: DisasterMessage = {
      id: generateId(),
      senderId: await getDeviceId(),
      senderName: 'Emergency User',
      content: '🆘 EMERGENCY SOS - Immediate assistance needed!',
      type: 'emergency',
      timestamp: new Date(),
    };

    await broadcastMessage(sosMessage);
  };

  return (
    <View style={styles.container}>
      <TabView
        navigationState={{ index: tabIndex, routes: tabRoutes }}
        renderScene={renderScene}
        onIndexChange={setTabIndex}
      />
    </View>
  );
};
```

### 5. **Interactive Map Screen Conversion**

**Flutter**: `lib/presentation/interactive_map_screen/interactive_map_screen.dart`
**React Native**: `src/screens/InteractiveMapScreen/index.tsx`

```typescript
// Convert Flutter map to React Native Maps
import MapView, { Marker, Polyline } from 'react-native-maps';

const InteractiveMapScreen: React.FC = () => {
  const [userLocation, setUserLocation] = useState<Location | null>(null);
  const [emergencyLocations, setEmergencyLocations] = useState<EmergencyLocation[]>([]);
  const [isEmergencyMode, setIsEmergencyMode] = useState(false);

  // Convert Flutter location service
  useEffect(() => {
    getCurrentLocation();
    loadEmergencyLocations();
  }, []);

  const getCurrentLocation = async () => {
    try {
      const position = await Geolocation.getCurrentPosition();
      setUserLocation({
        latitude: position.coords.latitude,
        longitude: position.coords.longitude,
      });
    } catch (error) {
      console.error('Location error:', error);
    }
  };

  // Convert Flutter emergency mode banner
  const renderEmergencyBanner = () => {
    if (!isEmergencyMode) return null;

    return (
      <View style={styles.emergencyBanner}>
        <Text style={styles.emergencyText}>Emergency Mode Active</Text>
        <TouchableOpacity onPress={() => setIsEmergencyMode(false)}>
          <Icon name="close" color="white" size={20} />
        </TouchableOpacity>
      </View>
    );
  };

  return (
    <View style={styles.container}>
      <MapView
        style={styles.map}
        initialRegion={{
          latitude: userLocation?.latitude || 0,
          longitude: userLocation?.longitude || 0,
          latitudeDelta: 0.0922,
          longitudeDelta: 0.0421,
        }}
        showsUserLocation
        followsUserLocation
      >
        {emergencyLocations.map(location => (
          <Marker
            key={location.id}
            coordinate={location.coordinates}
            title={location.name}
            description={location.type}
          />
        ))}
      </MapView>

      {renderEmergencyBanner()}

      <View style={styles.mapControls}>
        <TouchableOpacity 
          style={styles.emergencyButton}
          onPress={() => setIsEmergencyMode(!isEmergencyMode)}
        >
          <Text style={styles.emergencyButtonText}>Emergency Mode</Text>
        </TouchableOpacity>
      </View>
    </View>
  );
};
```

## 📱 **Service Layer Conversion**

### 1. **Bluetooth Service Conversion**

**Flutter**: `lib/core/services/disaster_bluetooth_service.dart`
**React Native**: `src/services/BluetoothService.ts`

```typescript
// Convert Flutter Bluetooth service
import BluetoothSerial from 'react-native-bluetooth-serial-next';
import { DisasterMessage, MessageType } from '../types/emergency';

export class BluetoothSOSService {
  private static instance: BluetoothSOSService;
  private connectedDevices: Map<string, any> = new Map();
  private messageQueue: Map<string, DisasterMessage[]> = new Map();

  public static getInstance(): BluetoothSOSService {
    if (!BluetoothSOSService.instance) {
      BluetoothSOSService.instance = new BluetoothSOSService();
    }
    return BluetoothSOSService.instance;
  }

  // Convert Flutter initialize method
  async initialize(): Promise<void> {
    try {
      await this.requestPermissions();
      await BluetoothSerial.enable();
      this.startDeviceDiscovery();
    } catch (error) {
      console.error('Bluetooth initialization error:', error);
      throw error;
    }
  }

  // Convert Flutter sendEmergencySOS method
  async sendEmergencySOS(location?: { latitude: number; longitude: number }): Promise<void> {
    const sosMessage: DisasterMessage = {
      id: this.generateId(),
      senderId: await this.getDeviceId(),
      senderName: 'Emergency User',
      content: '🆘 EMERGENCY SOS - Immediate assistance needed!',
      type: 'emergency',
      timestamp: new Date(),
      location,
    };

    await this.broadcastMessage(sosMessage);
  }

  // Convert Flutter broadcastMessage method
  private async broadcastMessage(message: DisasterMessage): Promise<void> {
    const messageData = JSON.stringify(message);
    
    for (const [deviceId, device] of this.connectedDevices) {
      try {
        await BluetoothSerial.writeToDevice(deviceId, messageData);
      } catch (error) {
        console.error(`Failed to send message to ${deviceId}:`, error);
        // Add to queue for retry
        this.addToMessageQueue(deviceId, message);
      }
    }
  }
}
```

### 2. **OCR Service Conversion**

**Flutter**: `lib/presentation/ocr_screen/` and `lib/presentation/ocr_summarizer_clean.dart`
**React Native**: `src/services/OCRService.ts`

```typescript
// Convert Flutter OCR service
import TextRecognition from 'react-native-text-recognition';
import ImagePicker from 'react-native-image-picker';
import { ScannedDocument } from '../types/document';

export class OCRService {
  // Convert Flutter scanDocument method
  async scanDocument(): Promise<ScannedDocument> {
    try {
      // Launch camera/gallery - converted from Flutter ImagePicker
      const result = await ImagePicker.launchCamera({
        mediaType: 'photo',
        quality: 0.8,
        includeBase64: false,
      });

      if (result.assets && result.assets[0]) {
        const imageUri = result.assets[0].uri!;
        
        // Extract text using OCR - converted from Flutter
        const extractedText = await TextRecognition.recognize(imageUri);
        
        // Generate summary - converted from Flutter AI summarization
        const summary = await this.generateSummary(extractedText);
        
        // Categorize document - converted from Flutter logic
        const category = this.categorizeDocument(extractedText);

        const document: ScannedDocument = {
          id: this.generateId(),
          title: this.generateTitle(extractedText),
          extractedText,
          summary,
          imageUri,
          scanDate: new Date(),
          category,
        };

        // Save to local storage - converted from Flutter storage
        await this.saveDocument(document);
        
        return document;
      }
      
      throw new Error('No image selected');
    } catch (error) {
      console.error('OCR scanning error:', error);
      throw error;
    }
  }

  // Convert Flutter summarization logic
  private async generateSummary(text: string): Promise<string> {
    // Implement AI summarization
    // Could use local ML model or cloud service
    if (text.length <= 200) return text;
    
    // Simple extractive summarization for now
    const sentences = text.split(/[.!?]+/);
    const importantSentences = sentences
      .filter(sentence => sentence.length > 20)
      .slice(0, 3);
    
    return importantSentences.join('. ') + '.';
  }

  // Convert Flutter document categorization
  private categorizeDocument(text: string): 'medical' | 'insurance' | 'identification' | 'emergency_contact' {
    const lowerText = text.toLowerCase();
    
    if (lowerText.includes('medical') || lowerText.includes('prescription')) {
      return 'medical';
    }
    if (lowerText.includes('insurance') || lowerText.includes('policy')) {
      return 'insurance';
    }
    if (lowerText.includes('id') || lowerText.includes('license')) {
      return 'identification';
    }
    
    return 'emergency_contact';
  }
}
```

## 🎯 **State Management Conversion**

### Convert Flutter Provider/setState to Redux

```typescript
// Flutter state management converted to Redux

// Emergency state slice
interface EmergencyState {
  activeSOS: boolean;
  emergencyContacts: EmergencyContact[];
  firstAidGuides: FirstAidGuide[];
  currentEmergency?: string;
  emergencyMode: boolean;
}

const emergencySlice = createSlice({
  name: 'emergency',
  initialState: {
    activeSOS: false,
    emergencyContacts: [],
    firstAidGuides: [],
    emergencyMode: false,
  } as EmergencyState,
  reducers: {
    // Convert Flutter SOS toggle
    toggleSOS: (state) => {
      state.activeSOS = !state.activeSOS;
    },
    // Convert Flutter emergency mode
    setEmergencyMode: (state, action: PayloadAction<boolean>) => {
      state.emergencyMode = action.payload;
    },
    // Convert Flutter contacts management
    setEmergencyContacts: (state, action: PayloadAction<EmergencyContact[]>) => {
      state.emergencyContacts = action.payload;
    },
    // Convert Flutter first aid guides
    setFirstAidGuides: (state, action: PayloadAction<FirstAidGuide[]>) => {
      state.firstAidGuides = action.payload;
    },
  },
});

// Bluetooth state slice
interface BluetoothState {
  isEnabled: boolean;
  isScanning: boolean;
  devices: BluetoothDevice[];
  connectedDevices: string[];
  messages: DisasterMessage[];
  connectionStatus: Record<string, boolean>;
}

const bluetoothSlice = createSlice({
  name: 'bluetooth',
  initialState: {
    isEnabled: false,
    isScanning: false,
    devices: [],
    connectedDevices: [],
    messages: [],
    connectionStatus: {},
  } as BluetoothState,
  reducers: {
    // Convert Flutter Bluetooth state management
    setBluetoothEnabled: (state, action: PayloadAction<boolean>) => {
      state.isEnabled = action.payload;
    },
    setScanning: (state, action: PayloadAction<boolean>) => {
      state.isScanning = action.payload;
    },
    addDevice: (state, action: PayloadAction<BluetoothDevice>) => {
      const deviceExists = state.devices.find(d => d.id === action.payload.id);
      if (!deviceExists) {
        state.devices.push(action.payload);
      }
    },
    addMessage: (state, action: PayloadAction<DisasterMessage>) => {
      state.messages.push(action.payload);
    },
    updateConnectionStatus: (state, action: PayloadAction<{ deviceId: string; connected: boolean }>) => {
      state.connectionStatus[action.payload.deviceId] = action.payload.connected;
    },
  },
});
```

## 📱 **Asset Migration**

### Convert Flutter Assets to React Native

1. **Images**: Copy from `assets/images/` to `src/assets/images/`
2. **Videos**: Copy from `videos/` to `src/assets/videos/`
3. **Icons**: Use `react-native-vector-icons` instead of Flutter icons

```typescript
// Flutter asset usage
Image.asset('assets/images/app_logo.svg')

// React Native equivalent
import { SvgUri } from 'react-native-svg';
<SvgUri uri={require('../../assets/images/app_logo.svg')} />

// Or for regular images
<Image source={require('../../assets/images/no-image.jpg')} />
```

## 🔧 **Build Configuration Conversion**

### Android Configuration

**Flutter**: `android/app/build.gradle`
**React Native**: Update existing `android/app/build.gradle`

```gradle
// Add permissions for emergency features
android {
    defaultConfig {
        // Emergency app configurations
        applicationId "com.hacknova.aid"
        minSdkVersion 21
        targetSdkVersion 33
    }
}

// Add dependencies for emergency features
dependencies {
    implementation 'com.google.android.gms:play-services-location:21.0.1'
    implementation 'com.google.android.gms:play-services-maps:18.1.0'
}
```

### iOS Configuration

**Flutter**: `ios/Runner/Info.plist`
**React Native**: Update `ios/YourApp/Info.plist`

```xml
<!-- Add emergency permissions -->
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs location access for emergency services</string>
<key>NSCameraUsageDescription</key>
<string>This app needs camera access for document scanning</string>
<key>NSMicrophoneUsageDescription</key>
<string>This app needs microphone access for voice emergency assistance</string>
<key>NSBluetoothAlwaysUsageDescription</key>
<string>This app uses Bluetooth for emergency communication</string>
```

This mapping guide provides a systematic approach to convert each Flutter component to its React Native equivalent, ensuring nothing is lost in translation and avoiding bottlenecks during conversion.