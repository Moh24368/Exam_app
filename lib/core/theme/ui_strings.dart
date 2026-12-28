class UiStrings {
  UiStrings._();

  static const String appName = 'Elevate';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String login = 'Login';
  static const String enterEmail = 'Enter your email';
  static const String enterPassword = 'Enter your password';
  static const String forgotPassword = 'Forgot Password?';
  static const String rememberMe = 'Remember me';
  static const String dontHaveAccount = "Don't have an account?";
  static const String signUp = 'Sign Up';
  static const String home = 'Home';
  static const String passwordValErr =
      'Password must contain at least 8 characters,\n one letter, one number,\n and one special character';
  static const String emailValErr = 'Please enter a valid email';
  static const String pleaseEnterPassword = 'Please enter your password';
  static const String loginSuccess = 'Login successful';
  static const String pleaseEnterUsername = 'Please enter your username';
  static const String pleaseEnterFirstName = 'Please enter your first name';
  static const String pleaseEnterLastName = 'Please enter your last name';
  static const String pleaseEnterPhone = 'Please enter your phone number';
  static const String phoneValErr = 'Enter a valid phone number';
  static const String pleaseConfirmPassword = 'Please confirm your password';
  static const String passwordsDontMatch = 'Passwords do not match';
  static const String userName = 'User name';
  static const String enterYourUserName = 'Enter you user name';
  static const String firstName = 'First name';
  static const String enterFirstName = 'Enter first name';
  static const String lastName = 'Last name';
  static const String enterLastName = 'Enter last name';
  static const String confirmPassword = 'Confirm password';
  static const String phoneNumber = 'Phone number';
  static const String enterPhoneNumber = 'Enter phone number';
  static const String alreadyHaveAcc = 'Already have an account?';
  static const String accCraetedSuccessfuly = 'Account created successfuly';

  static const String passwordAppBarTitle = 'Password';
  static const String continueLabel = 'Continue';
  static const String resend = 'Resend';

  static const String forgotPasswordTitle = 'Forget password';
  static const String forgotPasswordSubtitle =
      'Please enter your email associated to\nyour account';
  static const String emailLabel = 'Email';
  static const String emailHint = 'Enter your email';

  static const String verificationCodeTitle = 'Email verification';
  static const String verificationCodeSubtitle =
      'Please enter your code that send to your\nemail address';
  static const String didNotReceiveCode = "Didn't receive code?";
  static const String invalidCode = 'Invalid code';

  static const String resetPasswordTitle = 'Reset password';
  static const String resetPasswordSubtitle =
      'Password must not be empty and must contain\n6 characters with upper case letter and one\nnumber at least';
  static const String newPasswordLabel = 'New password';
  static const String newPasswordHint = 'Enter your password';
  static const String confirmPasswordLabel = 'Confirm password';
  static const String confirmPasswordHint = 'Confirm password';

  static const String exam = 'Exam';
  static const String back = 'Back';
  static const String next = 'Next';
  static const String finish = 'Finish';
  static const String timeOut = 'Time out !!';
  static const String viewScore = 'View score';
  static const String retry = 'Retry';
  static const String noQuestions = 'No questions available for this exam';
  static const String leaveExamTitle = 'Leave the exam?';
  static const String leaveExamMessage = 'Your answers will be lost.';
  static const String stay = 'Stay';
  static const String leave = 'Leave';
  static const String examScore = 'Exam score';
  static const String yourScore = 'Your score';
  static const String correct = 'Correct';
  static const String incorrect = 'Incorrect';
  static const String showResults = 'Show results';
  static const String startAgain = 'Start again';

  static String questionProgress(int current, int total) =>
      'Question $current of $total';

  static const String exploreTab = 'Explore';
  static const String resultTab = 'Result';
  static const String profileTab = 'Profile';
  static const String answers = 'Answers';

  // Results
  static const String results = 'Results';
  static const String noResultsYet =
      'No results yet. Finish an exam and it will show up here.';

  static String questionsCount(int count) => '$count Question';
  static String minutesCount(int count) => '$count Minutes';
  static String correctedAnswersIn(int correct, int minutes) =>
      '$correct corrected answers in $minutes min.';

  // Explore
  static const String survey = 'Survey';
  static const String noExamsAvailable =
      'No exams available for this subject yet';
  static const String minutes = 'Minutes';
  static const String question = 'Question';
  static const String tryAgain = 'Try again';

  static const String stableConnection =
      'Make sure you have a stable internet connection.';
  static const String doNotCloseApp =
      'Do not close the app until you submit your answers.';

  static String examHasQuestions(int count) =>
      'This exam has $count questions.';

  static String timeToFinish(int duration) =>
      'You have $duration minutes to finish it.';

    static const String browseBySubject = 'Browse by subject';

    static const String startExam = 'Start Exam';
    static const String noResultsFound = 'No results found';
    static const String noSubjectsFound = 'No subjects found';
    static const String instructions = 'Instructions';
    
  static const String update = 'Update';
  static const String change = 'Change';
  static const String currentPassword = 'Current password';
  static const String invalidPassword = 'Invalid password';
  static const String profileUpdated = 'Profile updated';
  static const String passwordUpdated = 'Password updated';
  static const String logout = 'Logout';
  static const String logoutTitle = 'Log out?';
  static const String logoutMessage = 'Are you sure you want to log out?';
  static const String cancel = 'Cancel';
}
