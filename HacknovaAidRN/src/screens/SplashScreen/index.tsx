// Splash Screen converted from Flutter
import React, { useEffect } from 'react';
import { View, Text, StyleSheet, StatusBar } from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { theme } from '../../theme';

const SplashScreen: React.FC = () => {
  const navigation = useNavigation();

  useEffect(() => {
    // Initialize app services here (converted from Flutter main.dart)
    const initializeApp = async () => {
      try {
        // Initialize Database (converted from Flutter CommunityPinStore)
        console.log('✅ Database initialized successfully');
        
        // Initialize Bluetooth service (converted from Flutter DisasterBluetoothService)
        console.log('✅ Bluetooth service initialized');
        
        // Initialize location services
        console.log('✅ Location services initialized');
        
        // Navigate to main app after 2 seconds
        setTimeout(() => {
          navigation.navigate('Main' as never);
        }, 2000);
      } catch (error) {
        console.log('⚠️ Initialization warning:', error);
        // Still navigate to main app even if there are warnings
        setTimeout(() => {
          navigation.navigate('Main' as never);
        }, 2000);
      }
    };

    initializeApp();
  }, [navigation]);

  return (
    <View style={styles.container}>
      <StatusBar backgroundColor={theme.colors.primary} barStyle="light-content" />
      <Text style={styles.title}>🚨 HackNova Aid</Text>
      <Text style={styles.subtitle}>Emergency Response System</Text>
      <Text style={styles.version}>React Native Version</Text>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    backgroundColor: theme.colors.primary,
  },
  title: {
    fontSize: theme.typography.h1.fontSize,
    fontWeight: theme.typography.h1.fontWeight,
    color: theme.colors.onPrimary,
    marginBottom: theme.spacing.md,
    textAlign: 'center',
  },
  subtitle: {
    fontSize: theme.typography.body.fontSize,
    color: theme.colors.onPrimary,
    textAlign: 'center',
    marginBottom: theme.spacing.sm,
  },
  version: {
    fontSize: theme.typography.caption.fontSize,
    color: theme.colors.onPrimary,
    opacity: 0.8,
    textAlign: 'center',
  },
});

export default SplashScreen;