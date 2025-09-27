import 'package:flutter/material.dart' hide ConnectionState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:obd_flutter_app/core/theme/app_colors.dart';
import 'package:obd_flutter_app/features/obd/presentation/screens/dashboard_screen.dart';
import 'package:obd_flutter_app/features/obd/presentation/widgets/connection_type_card.dart';

import '../cubit/connection/connection_cubit.dart';

class ConnectionScreen extends StatefulWidget {
  const ConnectionScreen({super.key});

  @override
  State<ConnectionScreen> createState() => _ConnectionScreenState();
}

class _ConnectionScreenState extends State<ConnectionScreen> {
  ConnectionType? _selectedType;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('OBD Connect'),
      ),
      body: BlocListener<ConnectionCubit, ConnectionState>(
        listener: (context, state) {
          if (state is ConnectionSuccess) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const DashboardScreen()),
            );
          } else if (state is ConnectionFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 48),
                        Text(
                          'Choose how you want to connect to your OBD device.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: theme.colorScheme.onSurface.withOpacity(0.7),
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(height: 120),
                        ConnectionTypeCard(
                          icon: Icons.wifi,
                          text: 'Connect via WiFi',
                          isSelected:
                          _selectedType == ConnectionType.wifi,
                          onTap: () => setState(
                                  () => _selectedType = ConnectionType.wifi),
                        ),
                        const SizedBox(height: 24),
                        ConnectionTypeCard(
                          icon: Icons.bluetooth,
                          text: 'Connect via Bluetooth',
                          isSelected:
                          _selectedType == ConnectionType.bluetooth,
                          onTap: () => setState(
                                  () => _selectedType = ConnectionType.bluetooth),
                        ),
                      ],
                    ),
                  ),
                ),
                BlocBuilder<ConnectionCubit, ConnectionState>(
                  builder: (context, state) {
                    if (state is ConnectionLoading) {
                      return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: CircularProgressIndicator(),
                          ));
                    }
                    return ElevatedButton(
                      onPressed: (_selectedType == null)
                          ? null
                          : () {
                        context
                            .read<ConnectionCubit>()
                            .connect(_selectedType!);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primaryColor,
                        disabledBackgroundColor: theme.disabledColor,
                        padding: const EdgeInsets.symmetric(
                            vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Continue',
                        style: TextStyle(
                            fontSize: 16,
                            color: theme.colorScheme.onPrimary,
                            fontWeight: FontWeight.bold),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}