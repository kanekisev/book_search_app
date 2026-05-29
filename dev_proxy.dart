import 'package:cors_enabler/cors_enabler.dart';

void main() async {
  const targetHost = 'www.googleapis.com';
  const proxyPort = 8080;

  print('🚀 Запуск CORS прокси для $targetHost на порту $proxyPort...');
  
  // Создаем прокси, который будет перенаправлять запросы к Google API
  final proxy = CorsProxy(
    target: Uri.https(targetHost, ''),
    port: proxyPort,
  );
  
  await proxy.start();

  print('✅ Прокси успешно запущен на порту $proxyPort!');
  print('👉 Теперь запустите ваше Flutter приложение в ДРУГОМ терминале командой:');
  print('flutter run -d chrome --web-port=5000 --dart-define=PROXY_PORT=$proxyPort');
  
  // Оставляем прокси работать
  await Future.delayed(Duration(days: 365));
}