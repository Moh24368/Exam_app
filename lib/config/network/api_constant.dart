class ApiConstants {
  static const String baseUrl = 'https://exam.elevateegy.com/api/';
  static const String login = 'v1/auth/signin';
  static const String signup = 'v1/auth/signup';
  static const String genericErrorMsg =
      "Something went wrong, please try again later.";
  static const String forgotPassword = 'v1/auth/forgotPassword';
  static const String verifyResetCode = 'v1/auth/verifyResetCode';
  static const String resetPassword = 'v1/auth/resetPassword';
  static const String getAllSubjects = 'v1/subjects';
  static const String getExamsBySubject = 'v1/exams';
  static const String subjectQuery = 'subject';
  static const String examQuery = 'exam';
  static const String questions = 'v1/questions';
  static const String checkQuestions = 'v1/questions/check';
  static const String unAnswered = 'UNANSWERED';
  static const String editProfile = 'v1/auth/editProfile';
  static const String changePassword = 'v1/auth/changePassword';
  static const String profileData = 'v1/auth/profileData';
  static const String logout = 'v1/auth/logout';
}
