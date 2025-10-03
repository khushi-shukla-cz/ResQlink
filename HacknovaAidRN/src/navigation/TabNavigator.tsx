// Tab Navigator converted from Flutter BottomNavigationBar
import React from 'react';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import Icon from 'react-native-vector-icons/MaterialIcons';
import { theme } from '../theme';

// Import screens
import HomeScreen from '../screens/HomeScreen';
import EmergencyResponseScreen from '../screens/EmergencyResponseScreen';
import BluetoothSOSScreen from '../screens/BluetoothSOSScreen';
import OCRScreen from '../screens/OCRScreen';
import SpeechQAScreen from '../screens/SpeechQAScreen';

export type TabParamList = {
  OCR: undefined;
  'SOS Chat': undefined;
  Home: undefined;
  'Speech Q&A': undefined;
  Response: undefined;
};

const Tab = createBottomTabNavigator<TabParamList>();

export const TabNavigator: React.FC = () => {
  return (
    <Tab.Navigator
      screenOptions={({ route }) => ({
        tabBarIcon: ({ focused, color, size }) => {
          let iconName: string;
          
          switch (route.name) {
            case 'OCR':
              iconName = 'text-fields';
              break;
            case 'SOS Chat':
              iconName = 'bluetooth';
              break;
            case 'Home':
              iconName = 'home';
              break;
            case 'Speech Q&A':
              iconName = 'mic';
              break;
            case 'Response':
              iconName = 'emergency';
              break;
            default:
              iconName = 'help';
          }
          
          return <Icon name={iconName} size={size} color={color} />;
        },
        tabBarActiveTintColor: theme.colors.primary,
        tabBarInactiveTintColor: theme.colors.text.secondary,
        tabBarStyle: {
          backgroundColor: theme.colors.surface,
          borderTopColor: theme.colors.outline,
          paddingBottom: 5,
          height: 60,
        },
        tabBarLabelStyle: {
          fontSize: 12,
          fontWeight: '500',
        },
        headerShown: false,
      })}
    >
      <Tab.Screen 
        name="OCR" 
        component={OCRScreen}
        options={{
          tabBarLabel: 'OCR',
        }}
      />
      <Tab.Screen 
        name="SOS Chat" 
        component={BluetoothSOSScreen}
        options={{
          tabBarLabel: 'SOS Chat',
        }}
      />
      <Tab.Screen 
        name="Home" 
        component={HomeScreen}
        options={{
          tabBarLabel: 'Home',
        }}
      />
      <Tab.Screen 
        name="Speech Q&A" 
        component={SpeechQAScreen}
        options={{
          tabBarLabel: 'Speech Q&A',
        }}
      />
      <Tab.Screen 
        name="Response" 
        component={EmergencyResponseScreen}
        options={{
          tabBarLabel: 'Response',
        }}
      />
    </Tab.Navigator>
  );
};