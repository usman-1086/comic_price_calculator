import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../bloc/paywall/paywall_bloc.dart';
import '../bloc/paywall/paywall_event.dart';
import '../bloc/paywall/paywall_state.dart';
import '../utils/plan_card.dart';
import 'home_screen.dart';

class PaywallScreen extends StatelessWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          BlocBuilder<PaywallBloc, PaywallState>(
            builder: (context, state) {
              return TextButton(
                onPressed: state.isLoading
                    ? null
                    : () => context.read<PaywallBloc>().add(const RestorePurchases()),
                child: Text(
                  "Restore",
                  style: TextStyle(
                    color: theme.colorScheme.primary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            },
          ),
          SizedBox(width: width * 0.02),
        ],
      ),
      body: BlocListener<PaywallBloc, PaywallState>(
        listenWhen: (previous, current) => previous.isPurchaseSuccess != current.isPurchaseSuccess,
        listener: (context, state) async {
          if (state.isPurchaseSuccess) {
            final SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setBool('is_first_time', false);

            if (context.mounted) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
                    (route) => false,
              );
            }
          }
        },
        child: BlocBuilder<PaywallBloc, PaywallState>(
          builder: (context, state) {
            final bloc = context.read<PaywallBloc>();

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Icon(Icons.flash_on, size: 60, color: theme.colorScheme.primary),
                    ),
                  ),
                  SizedBox(height: height * 0.025),

                  Text(
                    "Get Unlimited Access",
                    style: TextStyle(
                      color: theme.colorScheme.onSurface,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: height * 0.025),

                  _buildFeatureRow(Icons.qr_code_scanner, "Scan Unlimited Comic Books", theme),
                  _buildFeatureRow(Icons.trending_up, "Get Accurate Market Value", theme),
                  _buildFeatureRow(Icons.layers, "Organize Your Card Collection", theme),

                  SizedBox(height: height * 0.025),

                  PlanCard(
                    title: "Weekly Plan",
                    subtitle: "3 days free then Rs 1,950/week",
                    planId: "weekly",
                    selectedPlan: state.selectedPlan,
                    badgeText: "FREE",
                    onTap: () => bloc.add(const SelectPlan('weekly')),
                  ),
                  PlanCard(
                    title: "Yearly Plan",
                    subtitle: "Rs 8,400/year",
                    planId: "yearly",
                    selectedPlan: state.selectedPlan,
                    badgeText: "Save 85%",
                    onTap: () => bloc.add(const SelectPlan('yearly')),
                  ),
                  PlanCard(
                    title: "Lifetime Plan",
                    subtitle: "Rs 11,200",
                    planId: "lifetime",
                    selectedPlan: state.selectedPlan,
                    onTap: () => bloc.add(const SelectPlan('lifetime')),
                  ),

                  SizedBox(height: height * 0.01),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                      color: isLight ? Colors.white : const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(16),
                      border: isLight ? Border.all(color: Colors.grey.shade200, width: 1) : null,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Free Trial Enabled",
                          style: TextStyle(
                            color: theme.colorScheme.onSurface,
                            fontSize: 15,
                          ),
                        ),
                        Switch(
                          value: state.isFreeTrialEnabled,
                          activeThumbColor: Colors.white,
                          activeTrackColor: theme.colorScheme.primary,
                          onChanged: (val) => bloc.add(ToggleFreeTrial(val)),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: height * 0.03),

                  SizedBox(
                    width: double.infinity,
                    height: height * 0.055,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: state.isLoading ? null : () => bloc.add(const ProcessSubscription()),
                      child: state.isLoading
                          ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                          : Text(
                        state.isFreeTrialEnabled ? "Start Free Trial" : "Continue",
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Text(
                    "✓ Cancel Anytime - Secured with Play Store",
                    style: TextStyle(
                      color: isLight ? Colors.black45 : Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 16),

                  Center(
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        "Privacy Policy",
                        style: TextStyle(
                          color: isLight ? Colors.black54 : Colors.grey,
                          decoration: TextDecoration.underline,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.03),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String text, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary, size: 22),
          const SizedBox(width: 14),
          Text(
            text,
            style: TextStyle(
              color: theme.colorScheme.onSurface.withOpacity(0.9),
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}