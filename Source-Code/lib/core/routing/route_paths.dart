class RoutePaths {
  RoutePaths._();
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const services = '/services';
  static const tracker = '/tracker';
  static const favourites = '/favourites';
  static const profile = '/profile';
  static String serviceDetails(String id) => '/services/$id';
  static String serviceEligibility(String id) => '/services/$id/eligibility';
  static String serviceChecklist(String id) => '/services/$id/checklist';
  static String applicationForm([String? id]) => id == null ? '/tracker/new' : '/tracker/$id/edit';
  static const settings = '/settings';
  static const about = '/about';
  static const privacy = '/privacy';
}
