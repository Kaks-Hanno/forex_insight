// lib/utils/navigation_flags.dart

/// Shared flag to indicate if ProfileScreen should automatically open PremiumMemberPage.
/// Set to true when "Unlock Premium" button is tapped in SubscriptionOverlay.
/// Reset to false after opening PremiumMemberPage.
bool openPremiumFromUnlockButton = false;