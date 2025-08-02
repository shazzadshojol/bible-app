class AppUrls {
  // Base URL
  static const String baseUrl = 'https://bible-api.screeny.live';

  // Authentication Endpoints
  static const String studentRegister = '$baseUrl/auth/register/student';
  static const String studentLogin = '$baseUrl/auth/login';
  static const String logout = '$baseUrl/logout';

  // Search Parent
  static const String searchParent = '$baseUrl/parents';
  static const String requestParent = '$baseUrl/permissions/request';
  static const String studentProfile = '$baseUrl/student/profile';
}
