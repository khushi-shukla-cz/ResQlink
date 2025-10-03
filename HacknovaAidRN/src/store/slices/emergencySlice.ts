// Emergency state management converted from Flutter
import { createSlice, PayloadAction } from '@reduxjs/toolkit';
import { FirstAidGuide, EmergencyContact, DisasterAlert } from '../../types/emergency';

interface EmergencyState {
  activeSOS: boolean;
  emergencyMode: boolean;
  emergencyContacts: EmergencyContact[];
  firstAidGuides: FirstAidGuide[];
  currentEmergency?: string;
  recentAlerts: DisasterAlert[];
  userLocation?: {
    latitude: number;
    longitude: number;
  };
  nearestShelter?: {
    name: string;
    distance: number;
    coordinates: {
      latitude: number;
      longitude: number;
    };
  };
}

const initialState: EmergencyState = {
  activeSOS: false,
  emergencyMode: false,
  emergencyContacts: [],
  firstAidGuides: [],
  recentAlerts: [],
};

const emergencySlice = createSlice({
  name: 'emergency',
  initialState,
  reducers: {
    // Convert Flutter SOS toggle functionality
    toggleSOS: (state) => {
      state.activeSOS = !state.activeSOS;
    },
    
    // Convert Flutter emergency mode
    setEmergencyMode: (state, action: PayloadAction<boolean>) => {
      state.emergencyMode = action.payload;
    },
    
    // Convert Flutter emergency contacts management
    setEmergencyContacts: (state, action: PayloadAction<EmergencyContact[]>) => {
      state.emergencyContacts = action.payload;
    },
    
    addEmergencyContact: (state, action: PayloadAction<EmergencyContact>) => {
      state.emergencyContacts.push(action.payload);
    },
    
    removeEmergencyContact: (state, action: PayloadAction<string>) => {
      state.emergencyContacts = state.emergencyContacts.filter(
        contact => contact.id !== action.payload
      );
    },
    
    // Convert Flutter first aid guides
    setFirstAidGuides: (state, action: PayloadAction<FirstAidGuide[]>) => {
      state.firstAidGuides = action.payload;
    },
    
    // Convert Flutter current emergency tracking
    setCurrentEmergency: (state, action: PayloadAction<string>) => {
      state.currentEmergency = action.payload;
    },
    
    clearCurrentEmergency: (state) => {
      state.currentEmergency = undefined;
    },
    
    // Convert Flutter alert management
    addAlert: (state, action: PayloadAction<DisasterAlert>) => {
      state.recentAlerts.unshift(action.payload);
      // Keep only last 10 alerts
      if (state.recentAlerts.length > 10) {
        state.recentAlerts = state.recentAlerts.slice(0, 10);
      }
    },
    
    removeAlert: (state, action: PayloadAction<string>) => {
      state.recentAlerts = state.recentAlerts.filter(
        alert => alert.id !== action.payload
      );
    },
    
    // Convert Flutter location tracking
    setUserLocation: (state, action: PayloadAction<{ latitude: number; longitude: number }>) => {
      state.userLocation = action.payload;
    },
    
    // Convert Flutter nearest shelter tracking
    setNearestShelter: (state, action: PayloadAction<{
      name: string;
      distance: number;
      coordinates: { latitude: number; longitude: number };
    }>) => {
      state.nearestShelter = action.payload;
    },
  },
});

export const {
  toggleSOS,
  setEmergencyMode,
  setEmergencyContacts,
  addEmergencyContact,
  removeEmergencyContact,
  setFirstAidGuides,
  setCurrentEmergency,
  clearCurrentEmergency,
  addAlert,
  removeAlert,
  setUserLocation,
  setNearestShelter,
} = emergencySlice.actions;

export default emergencySlice.reducer;