import 'package:flutter_test/flutter_test.dart';
import 'package:course_emis/users_portal/panels/student/student_panel_screen.dart';
import 'package:course_emis/users_portal/panels/parent/parent_panel_screen.dart';

void main() {
  test('student and parent portal screens are part of the unified app', () {
    expect(StudentPanelScreen, isNotNull);
    expect(ParentPanelScreen, isNotNull);
  });
}
