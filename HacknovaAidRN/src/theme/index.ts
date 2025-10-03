// Theme configuration converted from Flutter AppTheme

export const colors = {
  // Emergency palette from Flutter - High-Contrast Safety Colors
  primary: '#D32F2F',          // Critical emergency red
  primaryDark: '#B71C1C',      // Deep red for errors
  secondary: '#FFA000',        // Warning amber
  secondaryDark: '#FF8F00',    // Darker amber
  success: '#388E3C',          // Safety green
  background: '#FAFAFA',       // Light neutral background
  surface: '#FFFFFF',          // Clean white surface
  error: '#F44336',           // Error red
  warning: '#FF9800',         // Warning orange
  info: '#2196F3',            // Info blue
  
  // Dark theme colors
  backgroundDark: '#121212',   // Dark background
  surfaceDark: '#1E1E1E',     // Dark surface
  
  // Text colors
  text: {
    primary: '#212121',       // Primary text
    secondary: '#757575',     // Secondary text
    disabled: '#BDBDBD',      // Disabled text
    primaryDark: '#FFFFFF',   // Primary text dark
    secondaryDark: '#B3B3B3', // Secondary text dark
    disabledDark: '#666666',  // Disabled text dark
  },
  
  // State colors
  onPrimary: '#FFFFFF',
  onSecondary: '#000000',
  onSurface: '#000000',
  onBackground: '#000000',
  onError: '#FFFFFF',
  
  // Outline colors
  outline: '#79747E',
  outlineDark: '#938F99',
  
  // Shadow and overlay
  shadow: '#000000',
  overlay: 'rgba(0, 0, 0, 0.5)',
};

export const spacing = {
  xs: 4,
  sm: 8,
  md: 16,
  lg: 24,
  xl: 32,
  xxl: 48,
};

export const borderRadius = {
  small: 4,
  medium: 8,
  large: 16,
  round: 50,
};

export const typography = {
  h1: { 
    fontSize: 32, 
    fontWeight: '700' as const,
    lineHeight: 40,
  },
  h2: { 
    fontSize: 24, 
    fontWeight: '600' as const,
    lineHeight: 32,
  },
  h3: { 
    fontSize: 20, 
    fontWeight: '600' as const,
    lineHeight: 28,
  },
  body: { 
    fontSize: 16, 
    fontWeight: '400' as const,
    lineHeight: 24,
  },
  bodySmall: { 
    fontSize: 14, 
    fontWeight: '400' as const,
    lineHeight: 20,
  },
  caption: { 
    fontSize: 12, 
    fontWeight: '400' as const,
    lineHeight: 16,
  },
  button: { 
    fontSize: 16, 
    fontWeight: '500' as const,
    lineHeight: 24,
  },
};

export const shadows = {
  small: {
    shadowColor: colors.shadow,
    shadowOffset: { width: 0, height: 1 },
    shadowOpacity: 0.22,
    shadowRadius: 2.22,
    elevation: 3,
  },
  medium: {
    shadowColor: colors.shadow,
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.25,
    shadowRadius: 3.84,
    elevation: 5,
  },
  large: {
    shadowColor: colors.shadow,
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.30,
    shadowRadius: 4.65,
    elevation: 8,
  },
};

export const theme = {
  colors,
  spacing,
  borderRadius,
  typography,
  shadows,
};

export type Theme = typeof theme;