import React, { useEffect, useState, useCallback } from 'react';
import {
  ScrollView,
  View,
  Text,
  StyleSheet,
  RefreshControl,
  Platform,
} from 'react-native';
import {
  getAvailableMemory,
  getBatteryPercentage,
  getDevice,
  getDeviceBrand,
  getDeviceManufacturer,
  getDeviceModel,
  getHardware,
  getIsACBatteryCharge,
  getIsBatteryCharging,
  getIsLowMemory,
  getIsUSBBatteryCharge,
  getOsName,
  getOsVersion,
  getProduct,
  getReadableVersion,
  getTotalMemory,
} from 'rn-turbo-device-info';

import {SafeAreaView} from 'react-native-safe-area-context';
const COLORS = {
  bg: '#F3F5F8',
  surface: '#FFFFFF',
  ink: '#10151B',
  muted: '#6B7480',
  hairline: '#E4E7EC',
  accent: '#2952E3',
  good: '#16A34A',
  warn: '#F5A524',
  bad: '#DC2626',
  track: '#EBEDF1',
};



function bytesToReadable(raw: string): string {
  const bytes = Number(raw);
  if (!Number.isFinite(bytes) || bytes <= 0) return '—';
  const gb = bytes / (1024 * 1024 * 1024);
  if (gb >= 1) return `${gb.toFixed(2)} GB`;
  const mb = bytes / (1024 * 1024);
  return `${mb.toFixed(0)} MB`;
}

function Eyebrow({ children, color }: { children: string; color: string }) {
  return (
    <View style={styles.eyebrowRow}>
      <View style={[styles.accentDot, { backgroundColor: color }]} />
      <Text style={styles.eyebrow}>{children}</Text>
    </View>
  );
}

function DataRow({ label, value }: { label: string; value: string }) {
  return (
    <View style={styles.dataRow}>
      <Text style={styles.dataLabel}>{label}</Text>
      <Text style={styles.dataValue} numberOfLines={1}>
        {value}
      </Text>
    </View>
  );
}

function Pill({ active, label }: { active: boolean; label: string }) {
  return (
    <View style={[styles.pill, { backgroundColor: active ? '#E7F6EC' : '#F0F1F3' }]}>
      <View style={[styles.pillDot, { backgroundColor: active ? COLORS.good : COLORS.muted }]} />
      <Text style={[styles.pillText, { color: active ? COLORS.good : COLORS.muted }]}>
        {label}
      </Text>
    </View>
  );
}

function Gauge({ percent, dangerLow = false }: { percent: number; dangerLow?: boolean }) {
  const clamped = Math.max(0, Math.min(100, percent));
  const color = dangerLow
    ? clamped < 20
      ? COLORS.bad
      : clamped < 50
        ? COLORS.warn
        : COLORS.good
    : COLORS.accent;
  return (
    <View style={styles.gaugeTrack}>
      <View style={[styles.gaugeFill, { width: `${clamped}%`, backgroundColor: color }]} />
    </View>
  );
}

function Panel({
  accent,
  title,
  children,
}: {
  accent: string;
  title: string;
  children: React.ReactNode;
}) {
  return (
    <View style={styles.panel}>
      <View style={[styles.panelStrip, { backgroundColor: accent }]} />
      <View style={styles.panelBody}>
        <Eyebrow color={accent}>{title}</Eyebrow>
        {children}
      </View>
    </View>
  );
}

type Snapshot = {
  brand: string;
  manufacturer: string;
  device: string;
  hardware: string;
  model: string;
  product: string;
  osName: string;
  osVersion: string;
  appVersion: string;
  isCharging: boolean;
  isAC: boolean;
  isUSB: boolean;
  batteryPct: number;
  isLowMemory: boolean;
  available: string;
  total: string;
};

export default function App() {
  const [snapshot, setSnapshot] = useState<Snapshot | null>(null);
  const [refreshing, setRefreshing] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const load = useCallback(() => {
    try {
      setSnapshot({
        brand: getDeviceBrand(),
        manufacturer: getDeviceManufacturer(),
        device: getDevice(),
        hardware: getHardware(),
        model: getDeviceModel(),
        product: getProduct(),
        osName: getOsName(),
        osVersion: getOsVersion(),
        appVersion: getReadableVersion(),
        isCharging: Boolean(getIsBatteryCharging()),
        isAC: Boolean(getIsACBatteryCharge()),
        isUSB: Boolean(getIsUSBBatteryCharge()),
        batteryPct: Number(getBatteryPercentage()),
        isLowMemory: Boolean(getIsLowMemory()),
        available: getAvailableMemory(),
        total: getTotalMemory(),
      });
      setError(null);
    } catch (e) {
      setError(String(e));
    }
  }, []);

  useEffect(() => {
    load();
  }, [load]);

  const onRefresh = () => {
    setRefreshing(true);
    load();
    setRefreshing(false);
  };

  return (
    <SafeAreaView style={styles.safeArea}>
      <ScrollView
        contentContainerStyle={styles.container}
        refreshControl={<RefreshControl refreshing={refreshing} onRefresh={onRefresh} tintColor={COLORS.accent} />}
      >
        <View style={styles.header}>
          <Text style={styles.headerEyebrow}>RN TURBO DEVICE INFO</Text>
          <Text style={styles.headerTitle}>Device Inspector</Text>
          <Text style={styles.headerSubtitle}>Live native readout · pull to refresh</Text>
        </View>

        {error && (
          <View style={styles.errorBox}>
            <Text style={styles.errorText}>{error}</Text>
          </View>
        )}

        {snapshot && (
          <>
            <Panel accent={COLORS.accent} title="DEVICE">
              <DataRow label="Brand" value={snapshot.brand} />
              <DataRow label="Manufacturer" value={snapshot.manufacturer} />
              <DataRow label="Model" value={snapshot.model} />
              <DataRow label="Device" value={snapshot.device} />
              <DataRow label="Hardware" value={snapshot.hardware} />
              <DataRow label="Product" value={snapshot.product} />
              <DataRow label="OS" value={`${snapshot.osName} ${snapshot.osVersion}`} />
              <DataRow label="App version" value={snapshot.appVersion} />
            </Panel>

            <Panel accent={COLORS.warn} title="BATTERY">
              <View style={styles.gaugeHeader}>
                <Text style={styles.gaugeValue}>{snapshot.batteryPct.toFixed(0)}%</Text>
                <View style={styles.pillRow}>
                  <Pill active={snapshot.isAC} label="AC" />
                  <Pill active={snapshot.isUSB} label="USB" />
                </View>
              </View>
              <Gauge percent={snapshot.batteryPct} dangerLow />
              <View style={styles.statusLine}>
                <View
                  style={[
                    styles.statusDot,
                    { backgroundColor: snapshot.isCharging ? COLORS.good : COLORS.muted },
                  ]}
                />
                <Text style={styles.statusText}>
                  {snapshot.isCharging ? 'Charging' : 'Not charging'}
                </Text>
              </View>
            </Panel>

            <Panel accent={COLORS.good} title="MEMORY">
              <View style={styles.gaugeHeader}>
                <Text style={styles.gaugeValue}>{bytesToReadable(snapshot.total)}</Text>
                <Text style={styles.gaugeSubtext}>total device memory</Text>
              </View>
              <DataRow label="Available" value={bytesToReadable(snapshot.available)} />
              <View style={styles.statusLine}>
                <View
                  style={[
                    styles.statusDot,
                    { backgroundColor: snapshot.isLowMemory ? COLORS.bad : COLORS.good },
                  ]}
                />
                <Text style={styles.statusText}>
                  {snapshot.isLowMemory ? 'Low memory warning active' : 'Memory pressure normal'}
                </Text>
              </View>
            </Panel>
          </>
        )}
      </ScrollView>
    </SafeAreaView>
  );
}

const monoFont = Platform.select({ ios: 'Menlo', android: 'monospace', default: 'monospace' });

const styles = StyleSheet.create({
  safeArea: { flex: 1, backgroundColor: COLORS.bg },
  container: { paddingVertical: 44,paddingHorizontal:16},

  header: { marginBottom: 24, marginTop: 8 },
  headerEyebrow: {
    fontSize: 11,
    fontWeight: '700',
    color: COLORS.accent,
    letterSpacing: 1.5,
    marginBottom: 6,
  },
  headerTitle: { fontSize: 28, fontWeight: '700', color: COLORS.ink },
  headerSubtitle: { fontSize: 13, color: COLORS.muted, marginTop: 4 },

  errorBox: {
    backgroundColor: '#FDECEC',
    borderRadius: 10,
    padding: 14,
    marginBottom: 16,
  },
  errorText: { color: COLORS.bad, fontSize: 13 },

  panel: {
    flexDirection: 'row',
    backgroundColor: COLORS.surface,
    borderRadius: 14,
    marginBottom: 16,
    overflow: 'hidden',
    shadowColor: '#000',
    shadowOpacity: 0.04,
    shadowOffset: { width: 0, height: 2 },
    shadowRadius: 6,
    elevation: 1,
  },
  panelStrip: { width: 4 },
  panelBody: { flex: 1, padding: 18 },

  eyebrowRow: { flexDirection: 'row', alignItems: 'center', marginBottom: 14 },
  accentDot: { width: 6, height: 6, borderRadius: 3, marginRight: 8 },
  eyebrow: { fontSize: 11, fontWeight: '700', color: COLORS.muted, letterSpacing: 1.2 },

  dataRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingVertical: 9,
    borderTopWidth: StyleSheet.hairlineWidth,
    borderTopColor: COLORS.hairline,
  },
  dataLabel: { fontSize: 13.5, color: COLORS.muted, flex: 1 },
  dataValue: {
    fontSize: 13.5,
    color: COLORS.ink,
    fontFamily: monoFont,
    flexShrink: 1,
    textAlign: 'right',
    marginLeft: 12,
  },

  gaugeHeader: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'flex-end', marginBottom: 10 },
  gaugeValue: { fontSize: 24, fontWeight: '700', color: COLORS.ink, fontFamily: monoFont },
  gaugeSubtext: { fontSize: 12, color: COLORS.muted, marginBottom: 3 },

  gaugeTrack: { height: 8, borderRadius: 4, backgroundColor: COLORS.track, overflow: 'hidden' },
  gaugeFill: { height: '100%', borderRadius: 4 },

  statusLine: { flexDirection: 'row', alignItems: 'center', marginTop: 12 },
  statusDot: { width: 7, height: 7, borderRadius: 3.5, marginRight: 8 },
  statusText: { fontSize: 13, color: COLORS.ink },

  pillRow: { flexDirection: 'row', gap: 6 },
  pill: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingHorizontal: 9,
    paddingVertical: 4,
    borderRadius: 20,
  },
  pillDot: { width: 5, height: 5, borderRadius: 2.5, marginRight: 5 },
  pillText: { fontSize: 11, fontWeight: '600' },
});