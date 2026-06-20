class ApiConstants {
  const ApiConstants._();

  static const String baseUrl = 'https://besufikadyilma.tech';

  static const String studentLogin = '/student/auth/login';
  static const String instructorLogin = '/instructor/auth/login';
  static const String studentLogout = '/student/auth/logout';
  static const String instructorLogout = '/instructor/auth/logout';

  static const String studentProfile = '/student/me';
  static const String instructorProfile = '/instructor/me';
  static const String instructorCourses = '/instructor/my-courses';
  static const String studentClassLookup = '/instructor/get-class';
  static const String courseById = '/course/getid';
  static const String studentAnnouncement = '/student/my-announcment';
  static const String roomList = '/room/get';
  static const String instructorSession = '/instructor/get-session';
  static const String createSession = '/instructor/auth/create-session';
  static const String deleteSession = '/instructor/auth/delete-session';
  static const String activeClass = '/instructor/in-class';
  static const String endSession = '/activate/end/session/';
}

