import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/models/task.dart';
import 'package:taskflow/models/user.dart';

void main() {
  test('Task convierte JSON y conserva los datos al serializar', () {
    final json = <String, dynamic>{
      'id': 1,
      'userId': 2,
      'title': 'Revisar sistema',
      'completed': false,
    };
    final task = Task.fromJson(json);
    expect(task.id, 1);
    expect(task.userId, 2);
    expect(task.completed, isFalse);
    expect(task.toJson(), json);
  });
  test('User interpreta los campos requeridos de la API', () {
    final user = User.fromJson(<String, dynamic>{
      'id': 2,
      'name': 'Usuario de prueba',
      'username': 'test',
      'email': 'test@example.com',
      'phone': '123',
      'website': 'example.com',
    });
    expect(user.id, 2);
    expect(user.name, 'Usuario de prueba');
    expect(user.username, 'test');
    expect(user.email, 'test@example.com');
    expect(user.phone, '123');
    expect(user.website, 'example.com');
  });
}
