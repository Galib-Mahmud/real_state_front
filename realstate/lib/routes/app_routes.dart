import 'package:get/get.dart';
import 'package:realstate/features/ai/screens/ai_chat_screen.dart';
import 'package:realstate/features/ai/screens/ai_message_history_screen.dart';
import 'package:realstate/features/auth/bindings/auth_binding.dart';
import 'package:realstate/features/auth/screens/login_screen.dart';
import 'package:realstate/features/auth/screens/signup_screen.dart';
import 'package:realstate/features/favourite/screens/agent_profile_screen.dart';
import 'package:realstate/features/favourite/screens/fav_screen.dart';
import 'package:realstate/features/favourite/screens/favourite_home_screen.dart';
import 'package:realstate/features/favourite/screens/followed_agents_screen.dart';
import 'package:realstate/features/favourite/screens/map_screen.dart';
import 'package:realstate/features/home/screens/home_screen.dart';
import 'package:realstate/features/home/screens/main_home_screen.dart';
import 'package:realstate/features/home/screens/main_screen.dart';
import 'package:realstate/features/home/screens/property_details_screen.dart';
import 'package:realstate/features/home/screens/property_story_screen.dart';
import 'package:realstate/features/message/bindings/chat_binding.dart';
import 'package:realstate/features/message/screens/chat_screen.dart';
import 'package:realstate/features/onboarding/screen/ai_assistant_intro_screen.dart';
import 'package:realstate/features/onboarding/screen/onboarding_screen.dart';
import 'package:realstate/features/onboarding/screen/whatsapp_ai_notification.dart';
import 'package:realstate/features/profile/screens/account_settings_screen.dart';
import 'package:realstate/features/profile/screens/privacy_portal_screen.dart';
import 'package:realstate/features/profile/screens/search_preference_screen.dart';
import 'package:realstate/features/profile/screens/terms_of_usage_screen.dart';
import 'package:realstate/features/profile/screens/user_profile_screen.dart';
import 'package:realstate/routes/routes_name.dart';

class AppRoutes {
  static List<GetPage> pages = [
    GetPage(
      name: RoutesName.initial,
      page: () => OnboardingScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.login,
      binding: AuthBinding(),
      page: () => LoginScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      binding: AuthBinding(),
      name: RoutesName.signup,
      page: () => SignupScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.aiAssistantIntro,
      page: () => AiAssistantIntroScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.whatsappNotification,
      page: () => WhatsappAiNotification(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.mainScreen,
      page: () => MainScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.userProfile,
      page: () => UserProfileScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.searchPreference,
      page: () => SearchPreferenceScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.accountSettings,
      page: () => AccountSettingsScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.privacyPortal,
      page: () => PrivacyPortalScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.termsOfUse,
      page: () => TermsOfUsageScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.chatScreen,
      page: () => ChatScreen(),
      binding: ChatBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.aiChatHistory,
      page: () => AiMessageHistoryScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.aiChat,
      page: () => AiChatScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.favScreen,
      page: () => FavScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.followedAgent,
      page: () => FollowedAgentsScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.favHome,
      page: () => FavouriteHomeScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.home,
      page: () => HomeScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.mapScreen,
      page: () => MapScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.mainHome,
      page: () => MainHomeScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.story,
      page: () => PropertyStoryScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.propertyDetails,
      page: () => PropertyDetailsScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RoutesName.agentDetails,
      page: () => AgentProfileScreen(),
      transition: Transition.rightToLeft,
    ),
  ];
}
