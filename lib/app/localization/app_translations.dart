import 'package:get/get.dart';

import 'langs/en_us.dart';
import 'langs/tr_tr.dart';

/// GetX'in [GetMaterialApp.translations] alanına verilen çeviri kaynağı.
/// Yeni bir dil eklemek için: `langs/` altına haritayı oluşturup
/// [keys] içine `'<locale>': <map>` satırını ekleyin.
class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': enUS,
        'tr_TR': trTR,
      };
}
