// Bluetooth state management converted from Flutter
import { createSlice, PayloadAction } from '@reduxjs/toolkit';
import { BluetoothDevice, BluetoothConnectionStatus } from '../../types/bluetooth';
import { DisasterMessage } from '../../types/emergency';

interface BluetoothState {
  isEnabled: boolean;
  isScanning: boolean;
  isInitialized: boolean;
  devices: BluetoothDevice[];
  connectedDevices: string[];
  messages: DisasterMessage[];
  connectionStatus: Record<string, BluetoothConnectionStatus>;
  lastScanTimestamp?: Date;
  error?: string;
}

const initialState: BluetoothState = {
  isEnabled: false,
  isScanning: false,
  isInitialized: false,
  devices: [],
  connectedDevices: [],
  messages: [],
  connectionStatus: {},
};

const bluetoothSlice = createSlice({
  name: 'bluetooth',
  initialState,
  reducers: {
    // Convert Flutter Bluetooth initialization
    setInitialized: (state, action: PayloadAction<boolean>) => {
      state.isInitialized = action.payload;
    },
    
    // Convert Flutter Bluetooth enable/disable
    setBluetoothEnabled: (state, action: PayloadAction<boolean>) => {
      state.isEnabled = action.payload;
      if (!action.payload) {
        state.devices = [];
        state.connectedDevices = [];
        state.connectionStatus = {};
      }
    },
    
    // Convert Flutter scanning state
    setScanning: (state, action: PayloadAction<boolean>) => {
      state.isScanning = action.payload;
      if (action.payload) {
        state.lastScanTimestamp = new Date();
      }
    },
    
    // Convert Flutter device discovery
    addDevice: (state, action: PayloadAction<BluetoothDevice>) => {
      const deviceExists = state.devices.find(d => d.id === action.payload.id);
      if (!deviceExists) {
        state.devices.push(action.payload);
      } else {
        // Update existing device
        const index = state.devices.findIndex(d => d.id === action.payload.id);
        state.devices[index] = action.payload;
      }
    },
    
    removeDevice: (state, action: PayloadAction<string>) => {
      state.devices = state.devices.filter(device => device.id !== action.payload);
      state.connectedDevices = state.connectedDevices.filter(id => id !== action.payload);
      delete state.connectionStatus[action.payload];
    },
    
    clearDevices: (state) => {
      state.devices = [];
      state.connectedDevices = [];
      state.connectionStatus = {};
    },
    
    // Convert Flutter connection management
    setDeviceConnected: (state, action: PayloadAction<{ deviceId: string; connected: boolean }>) => {
      const { deviceId, connected } = action.payload;
      
      if (connected && !state.connectedDevices.includes(deviceId)) {
        state.connectedDevices.push(deviceId);
      } else if (!connected) {
        state.connectedDevices = state.connectedDevices.filter(id => id !== deviceId);
      }
      
      // Update device connection status
      const deviceIndex = state.devices.findIndex(d => d.id === deviceId);
      if (deviceIndex >= 0) {
        state.devices[deviceIndex].connected = connected;
      }
    },
    
    // Convert Flutter connection status tracking
    updateConnectionStatus: (state, action: PayloadAction<BluetoothConnectionStatus>) => {
      state.connectionStatus[action.payload.deviceId] = action.payload;
    },
    
    // Convert Flutter message handling
    addMessage: (state, action: PayloadAction<DisasterMessage>) => {
      state.messages.push(action.payload);
      // Keep only last 100 messages for performance
      if (state.messages.length > 100) {
        state.messages = state.messages.slice(-100);
      }
    },
    
    clearMessages: (state) => {
      state.messages = [];
    },
    
    // Convert Flutter error handling
    setError: (state, action: PayloadAction<string | undefined>) => {
      state.error = action.payload;
    },
    
    clearError: (state) => {
      state.error = undefined;
    },
  },
});

export const {
  setInitialized,
  setBluetoothEnabled,
  setScanning,
  addDevice,
  removeDevice,
  clearDevices,
  setDeviceConnected,
  updateConnectionStatus,
  addMessage,
  clearMessages,
  setError,
  clearError,
} = bluetoothSlice.actions;

export default bluetoothSlice.reducer;