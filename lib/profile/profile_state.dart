import '../../models/movies_model.dart';

// الكلاس ده شايل البيانات الحالية لشاشة البروفايل والتعديل
class ProfileState {
  final String name; // اسم المستخدم
  final String phone; // رقم الموبايل
  final int avatarIndex; // رقم الأفاتار المختار (من 0 لـ 8)
  final int tabIndex; // 0 يعني Watch List و 1 يعني History
  final List<Movie> watchList; // قايمة الأفلام المحفوظة
  final List<Movie> history; // قايمة الأفلام اللي اتشافت مؤخراً

  const ProfileState({
    this.name = 'John Safwat',
    this.phone = '01200000000',
    this.avatarIndex = 0,
    this.tabIndex = 0,
    this.watchList = const [],
    this.history = const [],
  });
}