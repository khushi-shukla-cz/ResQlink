// Home Screen converted from Flutter home_dashboard_screen
import React, { useEffect, useState } from 'react';
import { 
  View, 
  Text, 
  StyleSheet, 
  ScrollView, 
  TouchableOpacity, 
  SafeAreaView,
  StatusBar,
  Alert
} from 'react-native';
import { useSelector, useDispatch } from 'react-redux';
import Icon from 'react-native-vector-icons/MaterialIcons';
import { RootState } from '../../store';
import { toggleSOS, setEmergencyMode } from '../../store/slices/emergencySlice';
import { theme } from '../../theme';

const HomeScreen: React.FC = () => {
  const dispatch = useDispatch();
  const { activeSOS, emergencyMode, recentAlerts } = useSelector((state: RootState) => state.emergency);
  const [selectedBottomNavIndex] = useState(2); // Home tab is index 2

  // Convert Flutter quick actions
  const quickActions = [
    { 
      title: 'Weather Forecast', 
      icon: 'wb-sunny', 
      color: theme.colors.info,
      onTap: () => handleQuickAction('weather') 
    },
    { 
      title: 'Disaster Alerts', 
      icon: 'warning', 
      color: theme.colors.warning,
      onTap: () => handleQuickAction('alerts') 
    },
    { 
      title: 'Emergency Map', 
      icon: 'map', 
      color: theme.colors.success,
      onTap: () => handleQuickAction('map') 
    },
    { 
      title: 'First Aid', 
      icon: 'medical-services', 
      color: theme.colors.error,
      onTap: () => handleQuickAction('firstaid') 
    },
  ];

  const handleSOSToggle = () => {
    if (!activeSOS) {
      // Show confirmation dialog before activating SOS
      Alert.alert(
        'Emergency SOS',
        'This will send emergency alerts to all connected devices and emergency contacts. Continue?',
        [
          { text: 'Cancel', style: 'cancel' },
          { 
            text: 'Activate SOS', 
            style: 'destructive',
            onPress: () => {
              dispatch(toggleSOS());
              dispatch(setEmergencyMode(true));
            }
          },
        ]
      );
    } else {
      dispatch(toggleSOS());
      dispatch(setEmergencyMode(false));
    }
  };

  const handleQuickAction = (actionType: string) => {
    console.log('Quick action pressed:', actionType);
    // TODO: Implement navigation to respective screens
    Alert.alert('Quick Action', `${actionType} feature will be implemented in next phase`);
  };

  const renderQuickActionCard = (action: typeof quickActions[0], index: number) => (
    <TouchableOpacity 
      key={index}
      style={[styles.quickActionCard, { borderColor: action.color }]}
      onPress={action.onTap}
      activeOpacity={0.7}
    >
      <Icon name={action.icon} size={32} color={action.color} />
      <Text style={styles.quickActionTitle}>{action.title}</Text>
    </TouchableOpacity>
  );

  const renderEmergencyBanner = () => {
    if (!emergencyMode) return null;

    return (
      <View style={styles.emergencyBanner}>
        <Icon name="warning" size={24} color={theme.colors.onPrimary} />
        <Text style={styles.emergencyBannerText}>Emergency Mode Active</Text>
        <TouchableOpacity onPress={() => dispatch(setEmergencyMode(false))}>
          <Icon name="close" size={24} color={theme.colors.onPrimary} />
        </TouchableOpacity>
      </View>
    );
  };

  return (
    <SafeAreaView style={styles.container}>
      <StatusBar backgroundColor={emergencyMode ? theme.colors.error : theme.colors.primary} />
      
      {renderEmergencyBanner()}
      
      <ScrollView style={styles.scrollView} showsVerticalScrollIndicator={false}>
        {/* Header Section */}
        <View style={[styles.header, { backgroundColor: emergencyMode ? theme.colors.error : theme.colors.primary }]}>
          <Text style={styles.headerTitle}>Emergency Dashboard</Text>
          <Text style={styles.headerSubtitle}>Quick access to emergency features</Text>
        </View>

        {/* SOS Button Section - Converted from Flutter */}
        <View style={styles.sosContainer}>
          <TouchableOpacity
            style={[
              styles.sosButton,
              activeSOS ? styles.sosButtonActive : styles.sosButtonInactive,
            ]}
            onPress={handleSOSToggle}
            activeOpacity={0.8}
          >
            <Icon 
              name="emergency" 
              size={48} 
              color={theme.colors.onPrimary} 
            />
            <Text style={styles.sosButtonTitle}>
              {activeSOS ? 'SOS ACTIVE' : 'EMERGENCY SOS'}
            </Text>
            <Text style={styles.sosButtonSubtitle}>
              {activeSOS ? 'Tap to deactivate' : 'Tap to activate emergency alert'}
            </Text>
          </TouchableOpacity>
        </View>

        {/* Quick Actions Grid - Converted from Flutter */}
        <View style={styles.quickActionsSection}>
          <Text style={styles.sectionTitle}>Quick Actions</Text>
          <View style={styles.quickActionsGrid}>
            {quickActions.map((action, index) => renderQuickActionCard(action, index))}
          </View>
        </View>

        {/* Recent Alerts Section - Converted from Flutter */}
        <View style={styles.recentAlertsSection}>
          <Text style={styles.sectionTitle}>Recent Alerts</Text>
          {recentAlerts.length === 0 ? (
            <View style={styles.noAlertsContainer}>
              <Icon name="info" size={48} color={theme.colors.text.disabled} />
              <Text style={styles.noAlertsText}>No recent alerts</Text>
            </View>
          ) : (
            recentAlerts.slice(0, 3).map((alert, index) => (
              <View key={alert.id} style={styles.alertCard}>
                <Icon name="warning" size={24} color={theme.colors.warning} />
                <View style={styles.alertContent}>
                  <Text style={styles.alertTitle}>{alert.title}</Text>
                  <Text style={styles.alertDescription}>{alert.description}</Text>
                </View>
              </View>
            ))
          )}
        </View>
      </ScrollView>
    </SafeAreaView>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: theme.colors.background,
  },
  scrollView: {
    flex: 1,
  },
  emergencyBanner: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: theme.colors.error,
    paddingHorizontal: theme.spacing.lg,
    paddingVertical: theme.spacing.md,
  },
  emergencyBannerText: {
    color: theme.colors.onPrimary,
    fontSize: theme.typography.body.fontSize,
    fontWeight: '600',
    flex: 1,
    marginLeft: theme.spacing.sm,
  },
  header: {
    paddingHorizontal: theme.spacing.lg,
    paddingVertical: theme.spacing.xl,
  },
  headerTitle: {
    fontSize: theme.typography.h1.fontSize,
    fontWeight: theme.typography.h1.fontWeight,
    color: theme.colors.onPrimary,
  },
  headerSubtitle: {
    fontSize: theme.typography.body.fontSize,
    color: theme.colors.onPrimary,
    marginTop: theme.spacing.sm,
    opacity: 0.9,
  },
  sosContainer: {
    alignItems: 'center',
    paddingVertical: theme.spacing.xl,
  },
  sosButton: {
    width: 200,
    height: 200,
    borderRadius: 100,
    justifyContent: 'center',
    alignItems: 'center',
    ...theme.shadows.large,
  },
  sosButtonInactive: {
    backgroundColor: theme.colors.error,
  },
  sosButtonActive: {
    backgroundColor: theme.colors.primaryDark,
  },
  sosButtonTitle: {
    fontSize: 16,
    fontWeight: '700',
    color: theme.colors.onPrimary,
    textAlign: 'center',
    marginTop: theme.spacing.sm,
  },
  sosButtonSubtitle: {
    fontSize: 12,
    color: theme.colors.onPrimary,
    textAlign: 'center',
    opacity: 0.9,
    marginTop: theme.spacing.xs,
  },
  quickActionsSection: {
    paddingHorizontal: theme.spacing.lg,
    paddingVertical: theme.spacing.lg,
  },
  sectionTitle: {
    fontSize: theme.typography.h2.fontSize,
    fontWeight: theme.typography.h2.fontWeight,
    color: theme.colors.text.primary,
    marginBottom: theme.spacing.md,
  },
  quickActionsGrid: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    justifyContent: 'space-between',
  },
  quickActionCard: {
    width: '48%',
    backgroundColor: theme.colors.surface,
    borderRadius: theme.borderRadius.medium,
    padding: theme.spacing.lg,
    alignItems: 'center',
    marginBottom: theme.spacing.md,
    borderWidth: 2,
    ...theme.shadows.small,
  },
  quickActionTitle: {
    fontSize: theme.typography.bodySmall.fontSize,
    fontWeight: '600',
    color: theme.colors.text.primary,
    textAlign: 'center',
    marginTop: theme.spacing.sm,
  },
  recentAlertsSection: {
    paddingHorizontal: theme.spacing.lg,
    paddingBottom: theme.spacing.xl,
  },
  noAlertsContainer: {
    alignItems: 'center',
    paddingVertical: theme.spacing.xl,
  },
  noAlertsText: {
    fontSize: theme.typography.body.fontSize,
    color: theme.colors.text.disabled,
    marginTop: theme.spacing.sm,
  },
  alertCard: {
    flexDirection: 'row',
    backgroundColor: theme.colors.surface,
    borderRadius: theme.borderRadius.medium,
    padding: theme.spacing.md,
    marginBottom: theme.spacing.sm,
    alignItems: 'center',
    ...theme.shadows.small,
  },
  alertContent: {
    flex: 1,
    marginLeft: theme.spacing.md,
  },
  alertTitle: {
    fontSize: theme.typography.bodySmall.fontSize,
    fontWeight: '600',
    color: theme.colors.text.primary,
  },
  alertDescription: {
    fontSize: theme.typography.caption.fontSize,
    color: theme.colors.text.secondary,
    marginTop: theme.spacing.xs,
  },
});

export default HomeScreen;