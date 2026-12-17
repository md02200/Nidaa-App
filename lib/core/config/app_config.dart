/// إعدادات التطبيق العامة.
///
/// التطبيق متصل دائمًا بالـ Backend الحقيقي عبر طلبات HTTP إلى [baseUrl].
/// لا توجد بيانات محلية أو تجريبية — كل البيانات تأتي من الخادم.
class AppConfig {
  AppConfig._();

  /// رابط الخادم (الـ Backend) — جذر الـ API الخاص بجهة المواطن
  /// في خادم NEDAA (cmers_backend) المُشغَّل عبر docker-compose.
  ///
  /// يُضبط وقت التشغيل/البناء دون تعديل الكود:
  ///   flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000/api/v1
  /// - القيمة الافتراضية (127.0.0.1): جهاز حقيقي عبر `adb reverse tcp:8000 tcp:8000`، أو الويب/سطح المكتب.
  /// - محاكي أندرويد: http://10.0.2.2:8000/api/v1 (عنوان الجهاز المضيف من داخل المحاكي).
  /// - جهاز حقيقي على نفس الشبكة: http://<IP جهاز الخادم>:8000/api/v1
  ///
  /// تذكير: أضف عنوان المضيف إلى ALLOWED_HOSTS في cmers_backend/.env.
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://127.0.0.1:8000/api/v1',
  );

  /// مهلة الاتصال بالخادم (بالثواني).
  static const int connectTimeoutSeconds = 10;

  /// مهلة استقبال الاستجابة (بالثواني).
  static const int receiveTimeoutSeconds = 20;
}