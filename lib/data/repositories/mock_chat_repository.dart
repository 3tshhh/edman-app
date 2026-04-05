import 'dart:math';

import 'chat_repository.dart';

class MockChatRepository extends ChatRepositoryBase {
  final _random = Random();

  @override
  Future<Map<String, dynamic>> sendMessage(
      String sessionId, String content) async {
    await Future.delayed(
      Duration(milliseconds: 1000 + _random.nextInt(1000)),
    );
    return {
      'content': _pickResponse(content),
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  String _pickResponse(String input) {
    final lower = input.toLowerCase();

    if (lower.contains('قوانين') || lower.contains('قواعد')) {
      return 'القوانين والقواعد الأساسية للمتطوعين تشمل الالتزام بمواعيد الحملات، '
          'والتصوير أثناء التواجد، وعدم مغادرة الموقع بدون إذن. '
          'يمكنك مراجعة القوانين كاملة من صفحة حسابي.';
    }

    if (lower.contains('حملة') || lower.contains('مهمة') || lower.contains('مهام')) {
      return 'المهام والحملات تظهر يومياً في تبويب المهام. '
          'يمكنك التسجيل في أي مهمة متاحة والتوجه للموقع في الوقت المحدد. '
          'تأكد من تفعيل الموقع الجغرافي للحصول على أفضل تجربة.';
    }

    if (lower.contains('مشكلة') || lower.contains('مساعدة')) {
      return 'أنا هنا لمساعدتك! إذا كنت تواجه مشكلة تقنية، '
          'يرجى التواصل مع إدارة البرنامج. '
          'أما إذا كان سؤالك عن إجراءات التطوع فسأكون سعيداً بالإجابة.';
    }

    if (lower.contains('تسجيل') || lower.contains('حضور')) {
      return 'لتسجيل حضورك، توجه إلى تبويب المهام واختر المهمة المتاحة ثم اضغط "تطوع". '
          'بعد ذلك توجه للموقع وسيتم تأكيد وصولك تلقائياً.';
    }

    return 'شكراً على سؤالك. كمساعد دعم المتطوعين، '
        'يمكنني مساعدتك في قواعد البرنامج وإرشادات الحملات وإجراءات التطوع. '
        'هل يمكنك تحديد ما تحتاج المساعدة فيه بشكل أكثر تفصيلاً؟';
  }
}
