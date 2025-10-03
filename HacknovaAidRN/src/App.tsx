// Main App component
import React from 'react';
import { Provider } from 'react-redux';
import { PaperProvider } from 'react-native-paper';
import { store } from './store';
import { AppNavigator } from './navigation/AppNavigator';
import { theme } from './theme';

const App: React.FC = () => {
  return (
    <Provider store={store}>
      <PaperProvider theme={{ colors: theme.colors }}>
        <AppNavigator />
      </PaperProvider>
    </Provider>
  );
};

export default App;