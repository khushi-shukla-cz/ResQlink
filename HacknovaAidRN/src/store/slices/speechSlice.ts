// Speech Q&A state management converted from Flutter
import { createSlice, PayloadAction } from '@reduxjs/toolkit';
import { EmergencyQuery, EmergencyResponse } from '../../types/emergency';

interface SpeechState {
  isListening: boolean;
  isSpeaking: boolean;
  currentQuery?: EmergencyQuery;
  queryHistory: EmergencyQuery[];
  isVoiceEnabled: boolean;
  selectedLanguage: string;
  supportedLanguages: string[];
  lastResponse?: EmergencyResponse;
}

const initialState: SpeechState = {
  isListening: false,
  isSpeaking: false,
  queryHistory: [],
  isVoiceEnabled: true,
  selectedLanguage: 'en-US',
  supportedLanguages: ['en-US', 'hi-IN', 'mr-IN'],
};

const speechSlice = createSlice({
  name: 'speech',
  initialState,
  reducers: {
    setListening: (state, action: PayloadAction<boolean>) => {
      state.isListening = action.payload;
    },
    
    setSpeaking: (state, action: PayloadAction<boolean>) => {
      state.isSpeaking = action.payload;
    },
    
    setCurrentQuery: (state, action: PayloadAction<EmergencyQuery | undefined>) => {
      state.currentQuery = action.payload;
    },
    
    addQueryToHistory: (state, action: PayloadAction<EmergencyQuery>) => {
      state.queryHistory.unshift(action.payload);
      // Keep only last 20 queries
      if (state.queryHistory.length > 20) {
        state.queryHistory = state.queryHistory.slice(0, 20);
      }
    },
    
    clearQueryHistory: (state) => {
      state.queryHistory = [];
    },
    
    setVoiceEnabled: (state, action: PayloadAction<boolean>) => {
      state.isVoiceEnabled = action.payload;
    },
    
    setSelectedLanguage: (state, action: PayloadAction<string>) => {
      state.selectedLanguage = action.payload;
    },
    
    setLastResponse: (state, action: PayloadAction<EmergencyResponse>) => {
      state.lastResponse = action.payload;
    },
  },
});

export const {
  setListening,
  setSpeaking,
  setCurrentQuery,
  addQueryToHistory,
  clearQueryHistory,
  setVoiceEnabled,
  setSelectedLanguage,
  setLastResponse,
} = speechSlice.actions;

export default speechSlice.reducer;