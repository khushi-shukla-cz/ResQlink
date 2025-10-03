// Redux store configuration
import { configureStore } from '@reduxjs/toolkit';
import emergencySlice from './slices/emergencySlice';
import bluetoothSlice from './slices/bluetoothSlice';
import mapSlice from './slices/mapSlice';
import ocrSlice from './slices/ocrSlice';
import speechSlice from './slices/speechSlice';

export const store = configureStore({
  reducer: {
    emergency: emergencySlice,
    bluetooth: bluetoothSlice,
    map: mapSlice,
    ocr: ocrSlice,
    speech: speechSlice,
  },
  middleware: (getDefaultMiddleware) =>
    getDefaultMiddleware({
      serializableCheck: {
        ignoredActions: ['persist/PERSIST', 'persist/REHYDRATE'],
        ignoredPaths: ['emergency.timestamp', 'bluetooth.messages.timestamp'],
      },
    }),
});

export type RootState = ReturnType<typeof store.getState>;
export type AppDispatch = typeof store.dispatch;