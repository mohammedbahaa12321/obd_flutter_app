import 'package:flutter/material.dart' hide ConnectionState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:obd_flutter_app/core/theme/app_colors.dart';
import 'package:obd_flutter_app/features/settings/presentation/screens/settings_screen.dart';
import 'package:obd_flutter_app/features/obd/domain/entities/sensor_reading.dart';
import 'package:obd_flutter_app/features/obd/presentation/widgets/data_card.dart';
import 'package:obd_flutter_app/features/obd/presentation/screens/connection_screen.dart';

import '../cubit/connection/connection_cubit.dart';
import '../cubit/dashboard/dashboard_cubit.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          BlocBuilder<ConnectionCubit, ConnectionState>(
            builder: (context, state) {
              final isConnected = state is ConnectionSuccess;
              final type = isConnected ? state.type : null;
              return Row(
                children: [
                  Icon(
                    Icons.wifi,
                    color: isConnected && type == ConnectionType.wifi
                        ? theme.primaryColor
                        : theme.disabledColor,
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.bluetooth,
                    color: isConnected && type == ConnectionType.bluetooth
                        ? theme.primaryColor
                        : theme.disabledColor,
                  ),
                  IconButton(
                    icon: const Icon(Icons.link_off, color: AppColors.error),
                    tooltip: 'Disconnect',
                    onPressed: () {
                      // --- START OF THE FIX ---
                      // 1. Tell the cubit to disconnect to update the state.
                      context.read<ConnectionCubit>().disconnect();

                      // 2. Explicitly navigate back to the ConnectionScreen and replace the dashboard.
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => const ConnectionScreen()),
                      );
                      // --- END OF THE FIX ---
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.settings, color: theme.appBarTheme.iconTheme?.color),
                    tooltip: 'Settings',
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (context) => const SettingsScreen()),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          if (state is DashboardLoaded) {
            return _buildDashboardContent(context, state.reading);
          }
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 16),
                Text(
                  "Receiving data...",
                  style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.7), fontSize: 18),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildAiInput(context),
    );
  }

  Widget _buildDashboardContent(BuildContext context, SensorReading reading) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final double cardHeight = screenHeight * 0.18;
    final double cardWidth =
        (screenWidth - (screenWidth * 0.08) - (screenWidth * 0.04)) / 2;
    final double aspectRatio = cardWidth / cardHeight * 1.2;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
      child: Column(
        children: [
          SizedBox(
            height: screenHeight * 0.03,
          ),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: screenWidth * 0.015,
            crossAxisSpacing: screenWidth * 0.015,
            childAspectRatio: aspectRatio,
            children: [
              DataCard(
                icon: Icons.speed,
                title: 'Speed',
                value: reading.speed.toStringAsFixed(0),
                unit: 'km/h',
              ),
              DataCard(
                icon: Icons.rotate_right,
                title: 'RPM',
                value: reading.rpm.toString(),
                unit: '',
              ),
              DataCard(
                icon: Icons.thermostat,
                title: 'Coolant',
                value: reading.coolantTemp.toStringAsFixed(1),
                unit: '°C',
                iconColor: Colors.orangeAccent,
              ),
              DataCard(
                icon: Icons.local_gas_station,
                title: 'Fuel',
                value: reading.fuelLevel.toStringAsFixed(0),
                unit: '%',
              ),
              DataCard(
                icon: Icons.battery_full,
                title: 'Battery',
                value: reading.batteryVoltage.toStringAsFixed(1),
                unit: 'V',
              ),
              DataCard(
                icon: Icons.filter_alt,
                title: 'Throttle',
                value: reading.throttlePosition.toStringAsFixed(0),
                unit: '%',
              ),
            ],
          ),
          SizedBox(height: screenHeight * 0.03),
          _buildAiSuggestionsCard(context),
        ],
      ),
    );
  }

  Widget _buildAiSuggestionsCard(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.primaryColor.withOpacity(0.5)),
      ),
      elevation: 5,
      shadowColor: theme.primaryColor.withOpacity(0.3),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'AI Suggestions',
              style: TextStyle(
                color: theme.colorScheme.onSurface,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Engine temperature slightly high, check coolant soon.',
              style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.7), fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAiInput(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
          12, 12, 12, MediaQuery.of(context).viewInsets.bottom + 12),
      child: TextField(
        style: TextStyle(color: theme.colorScheme.onSurface),
        decoration: InputDecoration(
          hintText: "Ask AI for help...",
          hintStyle: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.7)),
          filled: true,
          fillColor: theme.cardColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),
            borderSide: BorderSide.none,
          ),
          contentPadding:
          const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          suffixIcon: Icon(Icons.mic, color: theme.colorScheme.onSurface.withOpacity(0.7)),
        ),
      ),
    );
  }
}