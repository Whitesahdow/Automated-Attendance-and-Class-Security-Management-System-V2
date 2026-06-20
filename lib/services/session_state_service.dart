class SessionStateService {
  String? _activeCourseId;

  String? get activeCourseId => _activeCourseId;

  void setActiveCourseId(String? courseId) {
    _activeCourseId = courseId;
  }

  void clear() {
    _activeCourseId = null;
  }
}

