class AppConfig {
  // API Configuration
  static const String apiBaseUrl = 'http://localhost:8000/api';
  static const String apiVersion = 'v1';
  
  // App Information
  static const String appName = 'EduNext AI Learning Hub';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  
  // Feature Flags
  static const bool enableVoiceInput = true;
  static const bool enableOfflineMode = true;
  static const bool enablePushNotifications = true;
  static const bool enableAnalytics = true;
  
  // UI Configuration
  static const double defaultPadding = 16.0;
  static const double cardElevation = 4.0;
  static const double borderRadius = 12.0;
  
  // Learning Configuration
  static const int maxQuestionsPerQuiz = 50;
  static const int minQuestionsPerQuiz = 5;
  static const int defaultQuestionCount = 10;
  
  // Subscription Configuration
  static const int freeTierDailyCalls = 100;
  static const double proSubscriptionPrice = 9.99;
  
  // Cache Configuration
  static const int lessonCacheHours = 24;
  static const int quizCacheHours = 12;
  static const int tutorCacheHours = 6;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Error Messages
  static const String networkErrorMessage = 'Please check your internet connection';
  static const String serverErrorMessage = 'Server error. Please try again later';
  static const String unknownErrorMessage = 'An unknown error occurred';
  
  // Success Messages
  static const String lessonGeneratedMessage = 'Lesson generated successfully!';
  static const String quizCompletedMessage = 'Quiz completed! Great job!';
  static const String profileUpdatedMessage = 'Profile updated successfully!';
  
  // Learning Domains
  static const Map<String, List<String>> learningDomains = {
    'School Education': [
      'NCERT Class 6-12',
      'CBSE Curriculum',
      'ICSE Curriculum',
      'State Boards',
    ],
    'Government Exams': [
      'UPSC Civil Services',
      'SSC CGL/CHSL',
      'Banking Exams',
      'Railway Exams',
      'Defense Exams',
    ],
    'Programming': [
      'Python Programming',
      'Java Programming',
      'C/C++ Programming',
      'Web Development',
      'Mobile Development',
      'Data Science',
    ],
    'AI/ML Courses': [
      'Machine Learning',
      'Deep Learning',
      'Natural Language Processing',
      'Computer Vision',
      'Data Analytics',
    ],
  };
  
  // Difficulty Levels
  static const List<String> difficultyLevels = [
    'beginner',
    'intermediate',
    'advanced',
  ];
  
  // Quiz Categories
  static const Map<String, List<String>> quizCategories = {
    'Programming': [
      'Python Programming',
      'Java Programming',
      'C Programming',
      'JavaScript',
      'Data Structures',
      'Algorithms',
    ],
    'Mathematics': [
      'Algebra',
      'Geometry',
      'Trigonometry',
      'Calculus',
      'Statistics',
      'Probability',
    ],
    'Science': [
      'Physics',
      'Chemistry',
      'Biology',
      'Environmental Science',
    ],
    'General Knowledge': [
      'History',
      'Geography',
      'Current Affairs',
      'Literature',
    ],
  };
  
  // API Endpoints
  static const Map<String, String> apiEndpoints = {
    'lesson': '/lesson',
    'quiz': '/quiz',
    'tutor': '/tutor',
    'health': '/health',
    'profile': '/profile',
    'leaderboard': '/leaderboard',
  };
  
  // Storage Keys
  static const Map<String, String> storageKeys = {
    'userProfile': 'user_profile',
    'recentLessons': 'recent_lessons',
    'favoriteLessons': 'favorite_lessons',
    'quizHistory': 'quiz_history',
    'settings': 'app_settings',
    'subscription': 'subscription_info',
  };
  
  // Notification Channels
  static const Map<String, String> notificationChannels = {
    'lessons': 'new_lessons',
    'quizzes': 'quiz_reminders',
    'achievements': 'achievements',
    'general': 'general_notifications',
  };
  
  // Analytics Events
  static const Map<String, String> analyticsEvents = {
    'lessonStarted': 'lesson_started',
    'lessonCompleted': 'lesson_completed',
    'quizStarted': 'quiz_started',
    'quizCompleted': 'quiz_completed',
    'tutorMessage': 'tutor_message',
    'profileUpdated': 'profile_updated',
    'subscriptionUpgraded': 'subscription_upgraded',
  };
  
  // Theme Colors
  static const Map<String, int> themeColors = {
    'primary': 0xFF2196F3,
    'secondary': 0xFF03DAC6,
    'error': 0xFFB00020,
    'surface': 0xFFFFFFFF,
    'background': 0xFFF5F5F5,
  };
  
  // Font Sizes
  static const Map<String, double> fontSizes = {
    'small': 12.0,
    'medium': 16.0,
    'large': 20.0,
    'xlarge': 24.0,
    'xxlarge': 32.0,
  };
  
  // Spacing
  static const Map<String, double> spacing = {
    'xs': 4.0,
    'sm': 8.0,
    'md': 16.0,
    'lg': 24.0,
    'xl': 32.0,
    'xxl': 48.0,
  };
  
  // Breakpoints
  static const Map<String, double> breakpoints = {
    'mobile': 600.0,
    'tablet': 900.0,
    'desktop': 1200.0,
  };
  
  // Validation Rules
  static const Map<String, dynamic> validationRules = {
    'minPasswordLength': 8,
    'maxPasswordLength': 128,
    'minUsernameLength': 3,
    'maxUsernameLength': 30,
    'maxMessageLength': 1000,
    'maxLessonTitleLength': 100,
    'maxQuizTitleLength': 100,
  };
  
  // Rate Limiting
  static const Map<String, int> rateLimits = {
    'apiCallsPerMinute': 60,
    'lessonGenerationPerHour': 10,
    'quizGenerationPerHour': 20,
    'tutorMessagesPerHour': 50,
  };
  
  // Cache TTL (Time To Live) in seconds
  static const Map<String, int> cacheTTL = {
    'lesson': 86400, // 24 hours
    'quiz': 43200,   // 12 hours
    'tutor': 21600,  // 6 hours
    'profile': 3600, // 1 hour
    'leaderboard': 1800, // 30 minutes
  };
  
  // File Upload Limits
  static const Map<String, int> fileUploadLimits = {
    'maxImageSize': 5 * 1024 * 1024, // 5MB
    'maxDocumentSize': 10 * 1024 * 1024, // 10MB
    'maxAudioSize': 20 * 1024 * 1024, // 20MB
    'maxVideoSize': 100 * 1024 * 1024, // 100MB
  };
  
  // Supported File Types
  static const Map<String, List<String>> supportedFileTypes = {
    'images': ['jpg', 'jpeg', 'png', 'gif', 'webp'],
    'documents': ['pdf', 'doc', 'docx', 'txt'],
    'audio': ['mp3', 'wav', 'm4a', 'aac'],
    'video': ['mp4', 'mov', 'avi', 'mkv'],
  };
  
  // Social Media Links
  static const Map<String, String> socialLinks = {
    'website': 'https://edunext.com',
    'twitter': 'https://twitter.com/edunext',
    'facebook': 'https://facebook.com/edunext',
    'instagram': 'https://instagram.com/edunext',
    'linkedin': 'https://linkedin.com/company/edunext',
    'youtube': 'https://youtube.com/edunext',
  };
  
  // Support Information
  static const Map<String, String> supportInfo = {
    'email': 'support@edunext.com',
    'phone': '+1-800-EDUNEXT',
    'website': 'https://edunext.com/support',
    'faq': 'https://edunext.com/faq',
    'privacy': 'https://edunext.com/privacy',
    'terms': 'https://edunext.com/terms',
  };
  
  // Development Configuration
  static const bool isDevelopment = true;
  static const bool enableLogging = true;
  static const bool enableCrashReporting = true;
  static const bool enablePerformanceMonitoring = true;
  
  // Production Configuration
  static const bool isProduction = false;
  static const bool enableAnalyticsProduction = true;
  static const bool enableCrashReportingProduction = true;
  static const bool enablePerformanceMonitoringProduction = true;
}
