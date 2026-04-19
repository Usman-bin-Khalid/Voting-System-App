class ApiConstants {
  // Use the live server link of the APIs deployed on Render
  static const String baseUrl = 'https://votingsystem-j8re.onrender.com/api'; 
  
  // Auth Endpoints
  static const String signup = '/auth/signup';
  static const String login = '/auth/login';
  
  // Candidate Endpoints
  static const String candidates = '/candidates';
  
  // Vote Endpoints
  static const String vote = '/vote';
  static const String results = '/vote/results';
  static const String adminVoters = '/vote/admin/voters';
  
  // Profile Endpoints
  static const String profile = '/profile';
}
