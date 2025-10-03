// Map state management converted from Flutter
import { createSlice, PayloadAction } from '@reduxjs/toolkit';
import { EmergencyLocation } from '../../types/emergency';

interface MapState {
  userLocation?: {
    latitude: number;
    longitude: number;
  };
  emergencyLocations: EmergencyLocation[];
  selectedLocation?: EmergencyLocation;
  showUserLocation: boolean;
  isLocationEnabled: boolean;
  emergencyMode: boolean;
  evacuationRoute: Array<{
    latitude: number;
    longitude: number;
  }>;
  mapRegion: {
    latitude: number;
    longitude: number;
    latitudeDelta: number;
    longitudeDelta: number;
  };
}

const initialState: MapState = {
  emergencyLocations: [],
  showUserLocation: true,
  isLocationEnabled: false,
  emergencyMode: false,
  evacuationRoute: [],
  mapRegion: {
    latitude: 0,
    longitude: 0,
    latitudeDelta: 0.0922,
    longitudeDelta: 0.0421,
  },
};

const mapSlice = createSlice({
  name: 'map',
  initialState,
  reducers: {
    // Convert Flutter location management
    setUserLocation: (state, action: PayloadAction<{ latitude: number; longitude: number }>) => {
      state.userLocation = action.payload;
      // Update map region to center on user location
      state.mapRegion = {
        ...state.mapRegion,
        latitude: action.payload.latitude,
        longitude: action.payload.longitude,
      };
    },
    
    // Convert Flutter emergency locations
    setEmergencyLocations: (state, action: PayloadAction<EmergencyLocation[]>) => {
      state.emergencyLocations = action.payload;
    },
    
    addEmergencyLocation: (state, action: PayloadAction<EmergencyLocation>) => {
      state.emergencyLocations.push(action.payload);
    },
    
    // Convert Flutter location selection
    setSelectedLocation: (state, action: PayloadAction<EmergencyLocation | undefined>) => {
      state.selectedLocation = action.payload;
    },
    
    // Convert Flutter location settings
    setShowUserLocation: (state, action: PayloadAction<boolean>) => {
      state.showUserLocation = action.payload;
    },
    
    setLocationEnabled: (state, action: PayloadAction<boolean>) => {
      state.isLocationEnabled = action.payload;
    },
    
    // Convert Flutter emergency mode
    setEmergencyMode: (state, action: PayloadAction<boolean>) => {
      state.emergencyMode = action.payload;
    },
    
    // Convert Flutter evacuation routing
    setEvacuationRoute: (state, action: PayloadAction<Array<{ latitude: number; longitude: number }>>) => {
      state.evacuationRoute = action.payload;
    },
    
    clearEvacuationRoute: (state) => {
      state.evacuationRoute = [];
    },
    
    // Convert Flutter map region
    setMapRegion: (state, action: PayloadAction<{
      latitude: number;
      longitude: number;
      latitudeDelta: number;
      longitudeDelta: number;
    }>) => {
      state.mapRegion = action.payload;
    },
  },
});

export const {
  setUserLocation,
  setEmergencyLocations,
  addEmergencyLocation,
  setSelectedLocation,
  setShowUserLocation,
  setLocationEnabled,
  setEmergencyMode,
  setEvacuationRoute,
  clearEvacuationRoute,
  setMapRegion,
} = mapSlice.actions;

export default mapSlice.reducer;