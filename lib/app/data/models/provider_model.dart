import 'provider_type.dart';
import 'specialty.dart';

/// Bir sağlık sağlayıcısını (doktor/klinik/hastane) temsil eder.
///
/// Eksik veri yönetimini ciddiye aldığım için `id` dışındaki tüm görüntü
/// alanları nullable. View tarafı bu alanları null-safe formatlayıcılarla
/// gösteriyor, böylece API'den eksik gelen bir kayıt UI'ı bozmuyor.
class ProviderModel {
  const ProviderModel({
    required this.id,
    this.type = ProviderType.doctor,
    this.name,
    this.specialty,
    this.city,
    this.countryCode,
    this.rating,
    this.reviewCount,
    this.avatarUrl,
    this.isAvailable,
    this.nextAvailableDay,
    this.bio,
    this.hospital,
    this.address,
    this.addressLine2,
    this.phone,
    this.website,
    this.yearsExperience,
    this.patientsCount,
  });

  final String id;

  /// Sağlayıcı türü (hekim/klinik/hastane/eczane/laboratuvar). Diğer alanların
  /// aksine zorunlu bir sınıflandırma; veri eksikse `doctor`'a düşer.
  final ProviderType type;
  final String? name;
  final Specialty? specialty;
  final String? city;
  final String? countryCode;
  final double? rating;
  final int? reviewCount;
  final String? avatarUrl;
  final bool? isAvailable;
  final String? nextAvailableDay;
  final String? bio;
  final String? hospital;
  final String? address;
  final String? addressLine2;
  final String? phone;
  final String? website;
  final int? yearsExperience;
  final int? patientsCount;

  /// JSON parse'ı savunmacı: yanlış tip ya da eksik anahtar geldiğinde
  /// exception fırlatmak yerine null'a düşüyorum.
  factory ProviderModel.fromJson(Map<String, dynamic> json) {
    return ProviderModel(
      id: json['id']?.toString() ?? '',
      // Tür eksik/bozuk gelirse en yaygın değere (doctor) düşüyorum; böylece
      // tür filtresi ve rozetler her zaman anlamlı bir değerle çalışıyor.
      type: ProviderType.fromKey(json['type'] as String?) ?? ProviderType.doctor,
      name: json['name'] as String?,
      specialty: Specialty.fromKey(json['specialty'] as String?),
      city: json['city'] as String?,
      countryCode: json['countryCode'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      reviewCount: (json['reviewCount'] as num?)?.toInt(),
      avatarUrl: json['avatarUrl'] as String?,
      isAvailable: json['isAvailable'] as bool?,
      nextAvailableDay: json['nextAvailableDay'] as String?,
      bio: json['bio'] as String?,
      hospital: json['hospital'] as String?,
      address: json['address'] as String?,
      addressLine2: json['addressLine2'] as String?,
      phone: json['phone'] as String?,
      website: json['website'] as String?,
      yearsExperience: (json['yearsExperience'] as num?)?.toInt(),
      patientsCount: (json['patientsCount'] as num?)?.toInt(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'name': name,
        'specialty': specialty?.name,
        'city': city,
        'countryCode': countryCode,
        'rating': rating,
        'reviewCount': reviewCount,
        'avatarUrl': avatarUrl,
        'isAvailable': isAvailable,
        'nextAvailableDay': nextAvailableDay,
        'bio': bio,
        'hospital': hospital,
        'address': address,
        'addressLine2': addressLine2,
        'phone': phone,
        'website': website,
        'yearsExperience': yearsExperience,
        'patientsCount': patientsCount,
      };

  ProviderModel copyWith({
    String? id,
    ProviderType? type,
    String? name,
    Specialty? specialty,
    String? city,
    String? countryCode,
    double? rating,
    int? reviewCount,
    String? avatarUrl,
    bool? isAvailable,
    String? nextAvailableDay,
    String? bio,
    String? hospital,
    String? address,
    String? addressLine2,
    String? phone,
    String? website,
    int? yearsExperience,
    int? patientsCount,
  }) {
    return ProviderModel(
      id: id ?? this.id,
      type: type ?? this.type,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      city: city ?? this.city,
      countryCode: countryCode ?? this.countryCode,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isAvailable: isAvailable ?? this.isAvailable,
      nextAvailableDay: nextAvailableDay ?? this.nextAvailableDay,
      bio: bio ?? this.bio,
      hospital: hospital ?? this.hospital,
      address: address ?? this.address,
      addressLine2: addressLine2 ?? this.addressLine2,
      phone: phone ?? this.phone,
      website: website ?? this.website,
      yearsExperience: yearsExperience ?? this.yearsExperience,
      patientsCount: patientsCount ?? this.patientsCount,
    );
  }
}
