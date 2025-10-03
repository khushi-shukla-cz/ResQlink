// OCR state management converted from Flutter
import { createSlice, PayloadAction } from '@reduxjs/toolkit';
import { ScannedDocument } from '../../types/emergency';

interface OCRState {
  documents: ScannedDocument[];
  isScanning: boolean;
  currentDocument?: ScannedDocument;
  searchQuery: string;
  filteredDocuments: ScannedDocument[];
  categories: string[];
}

const initialState: OCRState = {
  documents: [],
  isScanning: false,
  searchQuery: '',
  filteredDocuments: [],
  categories: ['medical', 'insurance', 'identification', 'emergency_contact'],
};

const ocrSlice = createSlice({
  name: 'ocr',
  initialState,
  reducers: {
    setScanning: (state, action: PayloadAction<boolean>) => {
      state.isScanning = action.payload;
    },
    
    addDocument: (state, action: PayloadAction<ScannedDocument>) => {
      state.documents.push(action.payload);
      state.filteredDocuments = state.documents;
    },
    
    removeDocument: (state, action: PayloadAction<string>) => {
      state.documents = state.documents.filter(doc => doc.id !== action.payload);
      state.filteredDocuments = state.documents;
    },
    
    setCurrentDocument: (state, action: PayloadAction<ScannedDocument | undefined>) => {
      state.currentDocument = action.payload;
    },
    
    setSearchQuery: (state, action: PayloadAction<string>) => {
      state.searchQuery = action.payload;
      // Filter documents based on search query
      if (action.payload.trim() === '') {
        state.filteredDocuments = state.documents;
      } else {
        state.filteredDocuments = state.documents.filter(doc =>
          doc.title.toLowerCase().includes(action.payload.toLowerCase()) ||
          doc.extractedText.toLowerCase().includes(action.payload.toLowerCase())
        );
      }
    },
    
    filterByCategory: (state, action: PayloadAction<string>) => {
      if (action.payload === 'all') {
        state.filteredDocuments = state.documents;
      } else {
        state.filteredDocuments = state.documents.filter(
          doc => doc.category === action.payload
        );
      }
    },
  },
});

export const {
  setScanning,
  addDocument,
  removeDocument,
  setCurrentDocument,
  setSearchQuery,
  filterByCategory,
} = ocrSlice.actions;

export default ocrSlice.reducer;