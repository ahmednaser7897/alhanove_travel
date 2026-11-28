class ApiUrls {
  static const String baseUrl = "https://hala-cars.com";
  static const String baseApiUrl = "$baseUrl/api/";

  static String carDynamicLink(String id) {
    return "$baseUrl/Car/$id";
  }

  static String packageDynamicLink(String id) {
    return "$baseUrl/Package/$id";
  }

  static String getGinralImageLink(String image) {
    return "$baseUrl/$image";
  }

  static String getStorageImageLink(String image) {
    return "$baseUrl/storage/$image";
  }

  //AUTH APIS
  static const String login = 'site/auth/login';
  static const String register = 'site/auth/register';
  static const String logout = 'site/auth/logout';
  static const String forgotPassword = 'site/auth/forgot-password';
  static const String verifyResetOtp = 'site/auth/verify-reset-otp';
  static const String resetPassword = 'site/auth/reset-password';
  //Home Apis
  static const String allBrands = '${baseApiUrl}brands';
  static const String allSliders = '${baseApiUrl}all-sliders';
  static const String allBodyShapes = '${baseApiUrl}all-body-shapes';
  static const String allCars = '${baseApiUrl}allCars';
  static const String cars = '${baseApiUrl}cars';
  static const String allYears = '${baseApiUrl}years';
  static const String allCategories = '${baseApiUrl}models';
  static const String allModels = '${baseApiUrl}category';
  static const String allColors = '${baseApiUrl}colors';
  static const String favoriteCars = '${baseApiUrl}favorites';
  static const String changeCarsFavoriteState = '${baseApiUrl}favorite/toggle';

  //Offers Apis
  static const String allOffers = '${baseApiUrl}all-offers';

  //Packages Apis
  static const String carePackages = '${baseApiUrl}care-packages';
  static const String extendedWarranties = '${baseApiUrl}extended-warranties';

  static const String changePackagesRequestState =
      '${baseApiUrl}packages-request/toggle';
  static const String bookedPackages = '${baseApiUrl}packages-request';

  //More Apis
  static const String allBranches = '${baseApiUrl}all-branches';
  static const String allCompanies = '${baseApiUrl}companies';
  static const String privacyPolicy = '${baseApiUrl}privacy-policy';
  static const String termsConditions = '${baseApiUrl}terms-and-conditions';
  static const String siteContents = '${baseApiUrl}site-contents';
  static const String contactUs = '${baseApiUrl}contact-us';
  static const String sendInquiry = '${baseApiUrl}send-inquiry';
  static const String updateProfile = 'site/auth/me';
  static const String deleteAccount = 'site/auth/me';
  static const String carRequests = 'site/purchase-requests';

  //store request
  static const String storeRequest = '${baseApiUrl}site/purchase-requests';
}
