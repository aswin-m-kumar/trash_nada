import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primary.withOpacity(0.1),
            colorScheme.surface,
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: AppBar(
            backgroundColor: Colors.transparent,
            scrolledUnderElevation: 0,
            title: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                'TrashNada',
                style: TextStyle(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 28,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.logout, color: colorScheme.primary),
                onPressed: () {
                  Navigator.pop(context);
                },
                tooltip: 'Logout',
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Adjusted calculations to prevent 5.2px overflow
              final double maxWidth = constraints.maxWidth;
              final double horizontalPadding = maxWidth * 0.035; // Reduced from 0.04
              final double availableWidth = maxWidth - (horizontalPadding * 2);
              
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AspectRatio(
                      aspectRatio: 3/1,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: availableWidth * 0.3,
                          maxHeight: 60,
                        ),
                        child: Image.asset(
                          'assets/Logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'Welcome to TrashNada',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.0,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Card(
                      elevation: 0,
                      margin: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: colorScheme.outlineVariant,
                          width: 1,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(availableWidth * 0.025), // Reduced from 0.03
                        child: Column(
                          children: [
                            _buildButtonRow(
                              context,
                              availableWidth,
                              [
                                DashboardButtonData(
                                  title: 'Upload',
                                  icon: Icons.cloud_upload,
                                  message: 'Waste tracking is in development.',
                                ),
                                DashboardButtonData(
                                  title: 'Buy',
                                  icon: Icons.shopping_cart,
                                  message: 'Buy reports is in development.',
                                ),
                              ],
                            ),
                            SizedBox(height: availableWidth * 0.025), // Reduced from 0.03
                            _buildButtonRow(
                              context,
                              availableWidth,
                              [
                                DashboardButtonData(
                                  title: 'Sell',
                                  icon: Icons.sell,
                                  message: 'Sell feature is in development.',
                                ),
                                DashboardButtonData(
                                  title: 'Settings',
                                  icon: Icons.settings,
                                  message: 'Settings is in development.',
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        floatingActionButton: Padding(
          padding: const EdgeInsets.all(2.0), // Reduced from 4.0
          child: FittedBox(
            child: FloatingActionButton.extended(
              onPressed: () {
                _showSnackBar(context, 'Chatbot is coming soon!');
              },
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text('Chat with us'),
              tooltip: 'Chat with us',
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButtonRow(
    BuildContext context,
    double availableWidth,
    List<DashboardButtonData> buttons,
  ) {
    final double buttonSpacing = 6; // Reduced from 8
    final double buttonWidth = (availableWidth - (buttonSpacing + 12)) / 2; // Reduced padding consideration

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: buttons.map((button) {
        return Padding(
          padding: EdgeInsets.only(right: buttons.last == button ? 0 : buttonSpacing),
          child: _buildDashboardButton(
            context: context,
            width: buttonWidth,
            data: button,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDashboardButton({
    required BuildContext context,
    required double width,
    required DashboardButtonData data,
  }) {
    return SizedBox(
      width: width,
      child: FilledButton.tonal(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 6, // Reduced from 8
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () => _showSnackBar(context, data.message),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(data.icon),
              const SizedBox(width: 6), // Reduced from 8
              Text(
                data.title,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}

class DashboardButtonData {
  final String title;
  final IconData icon;
  final String message;

  const DashboardButtonData({
    required this.title,
    required this.icon,
    required this.message,
  });
}