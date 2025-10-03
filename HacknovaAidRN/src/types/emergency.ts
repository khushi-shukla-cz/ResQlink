// Emergency types converted from Flutter models

export type MessageType = 'emergency' | 'medical' | 'fire' | 'rescue' | 'general';

export interface DisasterMessage {
  id: string;
  senderId: string;
  senderName: string;
  content: string;
  type: MessageType;
  timestamp: Date;
  location?: {
    latitude: number;
    longitude: number;
  };
}

export interface FirstAidGuide {
  id: string;
  title: string;
  category: 'Life-Saving' | 'Trauma Care' | 'Emergency Care' | 'Emergency Assessment';
  disasterTypes: string[];
  steps: string[];
  videoUrl?: string;
  imageGuide?: string;
  icon: string;
}

export interface EmergencyContact {
  id: string;
  name: string;
  phone: string;
  type: 'personal' | 'medical' | 'authority';
  relationship?: string;
}

export interface EmergencyLocation {
  id: string;
  name: string;
  type: 'shelter' | 'hospital' | 'fire_station' | 'police';
  coordinates: {
    latitude: number;
    longitude: number;
  };
  capacity?: number;
  contact?: string;
  facilities: string[];
  address: string;
}

export interface DisasterAlert {
  id: string;
  type: 'earthquake' | 'flood' | 'fire' | 'storm' | 'tsunami' | 'general';
  severity: 'low' | 'medium' | 'high' | 'extreme';
  title: string;
  description: string;
  location: {
    latitude: number;
    longitude: number;
    radius: number; // km
  };
  timestamp: Date;
  expiresAt: Date;
  source: string;
}

export interface IncidentReport {
  id: string;
  type: 'fire' | 'accident' | 'flooding' | 'medical' | 'infrastructure';
  title: string;
  description: string;
  location: {
    latitude: number;
    longitude: number;
    address: string;
  };
  media: {
    photos: string[];
    videos: string[];
  };
  severity: 1 | 2 | 3 | 4 | 5;
  reporterId: string;
  timestamp: Date;
  status: 'pending' | 'verified' | 'resolved';
}

export interface ScannedDocument {
  id: string;
  title: string;
  extractedText: string;
  summary: string;
  imageUri: string;
  scanDate: Date;
  category: 'medical' | 'insurance' | 'identification' | 'emergency_contact';
}

export interface EmergencyResponse {
  leadMessage: string;
  actions: string[];
  supportingInfo: string;
  nearestShelter?: string;
  sources: string;
}

export interface EmergencyQuery {
  id: string;
  question: string;
  response: EmergencyResponse;
  timestamp: Date;
  language: string;
}