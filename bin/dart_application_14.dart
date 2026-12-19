// Задание A
void runTaskA() {
  const int n = 7;
  print(n % 2 == 0 ? 'Чётное' : 'Нечётное');

  const int a = 15;
  const int b = 23;
  final int maxVal = a > b ? a : b;
  print('Максимум: $maxVal');
}

// Задание B
void runTaskB() {
  const int hour = 14;
  String period;
  if (hour >= 5 && hour < 12) {
    period = 'Утро';
  } else if (hour >= 12 && hour < 18) {
    period = 'День';
  } else if (hour >= 18 && hour < 23) {
    period = 'Вечер';
  } else {
    period = 'Ночь';
  }
  print('Время суток: $period');

  const int day = 3;
  final String dayName = switch (day) {
    1 => 'Понедельник',
    2 => 'Вторник',
    3 => 'Среда',
    4 => 'Четверг',
    5 => 'Пятница',
    6 => 'Суббота',
    7 => 'Воскресенье',
    _ => 'Некорректный день',
  };
  print('День недели: $dayName');
}

// Задание C
void runTaskC() {
  const String login = 'user123';
  const String password = 'user123';

  final List<String> errors = [];
  if (password.length < 8) {
    errors.add('длина меньше 8 символов');
  }
  if (!RegExp(r'\d').hasMatch(password)) {
    errors.add('нет цифры');
  }
  if (password == login) {
    errors.add('совпадает с логином');
  }

  if (errors.isEmpty) {
    print('Пароль надёжный');
  } else {
    print('Нарушены условия: ${errors.join(', ')}');
  }
}

void main() {
  runTaskA();
  runTaskB();
  runTaskC();
}