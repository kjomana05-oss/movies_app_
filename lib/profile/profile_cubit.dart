import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/movies_model.dart';
import 'profile_state.dart';

// الكيوبيت ده مسؤول عن تغيير بيانات البروفايل وتحديث الواجهة
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(const ProfileState());

  // بنستخدم الدالة دي عشان نبدل بين تاب Watch List و تاب History
  void changeTab(int index) {
    emit(
      ProfileState(
        name: state.name,
        phone: state.phone,
        avatarIndex: state.avatarIndex,
        tabIndex: index,
        watchList: state.watchList,
        history: state.history,
      ),
    );
  }

  // بنختار بيها رقم الأفاتار من القائمة
  void selectAvatar(int index) {
    emit(
      ProfileState(
        name: state.name,
        phone: state.phone,
        avatarIndex: index,
        tabIndex: state.tabIndex,
        watchList: state.watchList,
        history: state.history,
      ),
    );
  }

  // بنحدث بيها الاسم ورقم الموبايل بعد التعديل
  void updateProfile(String newName, String newPhone) {
    // لو المستخدم ساب الاسم أو الرقم فاضي بنحتفظ بالقيمة القديمة
    final String finalName =
    newName.trim().isEmpty ? state.name : newName.trim();
    final String finalPhone =
    newPhone.trim().isEmpty ? state.phone : newPhone.trim();

    emit(
      ProfileState(
        name: finalName,
        phone: finalPhone,
        avatarIndex: state.avatarIndex,
        tabIndex: state.tabIndex,
        watchList: state.watchList,
        history: state.history,
      ),
    );
  }

  // بنضيف الفيلم للمفضلة أو نشيله لو كان متضاف قبل كده
  void toggleWatchList(Movie movie) {
    List<Movie> updatedList = List.from(state.watchList);
    bool isExists = updatedList.any((item) => item.id == movie.id);

    if (isExists) {
      updatedList.removeWhere((item) => item.id == movie.id);
    } else {
      updatedList.insert(0, movie);
    }

    emit(
      ProfileState(
        name: state.name,
        phone: state.phone,
        avatarIndex: state.avatarIndex,
        tabIndex: state.tabIndex,
        watchList: updatedList,
        history: state.history,
      ),
    );
  }

  // بنسجل الفيلم في الـ History بحيث الأحدث يظهر في الأول
  void addToHistory(Movie movie) {
    List<Movie> updatedHistory = List.from(state.history);
    updatedHistory.removeWhere((item) => item.id == movie.id);
    updatedHistory.insert(0, movie);

    emit(
      ProfileState(
        name: state.name,
        phone: state.phone,
        avatarIndex: state.avatarIndex,
        tabIndex: state.tabIndex,
        watchList: state.watchList,
        history: updatedHistory,
      ),
    );
  }
}