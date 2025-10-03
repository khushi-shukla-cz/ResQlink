// Bluetooth types for emergency communication

export interface BluetoothDevice {
  id: string;
  name: string;
  address: string;
  paired: boolean;
  connected: boolean;
  rssi?: number;
}

export interface BluetoothConnectionStatus {
  deviceId: string;
  connected: boolean;
  lastSeen: Date;
  signalStrength?: number;
}

export interface BluetoothService {
  uuid: string;
  name: string;
  characteristics: BluetoothCharacteristic[];
}

export interface BluetoothCharacteristic {
  uuid: string;
  properties: string[];
  value?: string;
}

export interface BluetoothScanResult {
  devices: BluetoothDevice[];
  scanDuration: number;
  timestamp: Date;
}

export interface BluetoothMessageQueue {
  deviceId: string;
  messages: any[];
  retryCount: number;
  lastAttempt: Date;
}