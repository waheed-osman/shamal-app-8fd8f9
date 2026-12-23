import 'package:flutter_test/flutter_test.dart';
import 'package:shamal_app/models/task_item.dart';

void main() {
  test('TaskItem model serialization test', () {
    final task = TaskItem(id: '100', title: 'اختبار الوحدة', isCompleted: true, category: 'اختبارات');
    
    final json = task.toJson();
    expect(json['id'], '100');
    expect(json['title'], 'اختبار الوحدة');
    expect(json['isCompleted'], true);
    expect(json['category'], 'اختبارات');

    final decoded = TaskItem.fromJson(json);
    expect(decoded.id, task.id);
    expect(decoded.title, task.title);
    expect(decoded.isCompleted, task.isCompleted);
  });
}
