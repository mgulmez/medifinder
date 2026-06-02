/// `value != null && value!.trim().isNotEmpty` tekrarını tek yerde topluyorum;
/// view'lar ve modeller boş/null string kontrolünü buradan yapsın.
extension StringExtensions on String? {
  /// String null, boş ya da sadece boşluk karakterlerinden oluşuyorsa true.
  bool get isNullOrBlank {
    final value = this;
    return value == null || value.trim().isEmpty;
  }

  /// Anlamlı (boşluk dışı) içerik varsa true.
  bool get isNotBlank => !isNullOrBlank;
}
