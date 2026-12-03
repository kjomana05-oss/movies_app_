import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app_c20/profile/watchlist_prefs.dart';

import '../../models/movies_model.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance,
        super(const ProfileState()) {
    loadWatchList();
    loadUserProfile();
  }

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  static const int _maxAvatars = 9;

  int _normalizeAvatarIndex(int index) {
    if (index < 0 || index >= _maxAvatars) return 0;
    return index;
  }

  Future<void> loadUserProfile() async {
    final user = _auth.currentUser;
    if (user == null) {
      if (!isClosed) {
        emit(
          state.copyWith(
            name: '',
            phone: '',
            avatarIndex: 0,
            isLoadingProfile: false,
          ),
        );
      }
      return;
    }

    if (!isClosed) {
      emit(state.copyWith(isLoadingProfile: true));
    }

    try {
      final doc = await _firestore.collection('users').doc(user.uid).get();
      final data = doc.data();

      final loadedName = (data?['name'] as String?)?.trim();
      final loadedPhone = (data?['phone'] as String?)?.trim();
      final rawAvatar = data?['avatarIndex'];
      final parsedAvatar = rawAvatar is int
          ? rawAvatar
          : int.tryParse('$rawAvatar') ?? 0;

      final fallbackName = (user.displayName?.trim().isNotEmpty == true)
          ? user.displayName!.trim()
          : (user.email?.split('@').first ?? 'User');

      if (isClosed) return;
      emit(
        state.copyWith(
          name: (loadedName != null && loadedName.isNotEmpty)
              ? loadedName
              : fallbackName,
          phone: loadedPhone ?? '',
          avatarIndex: _normalizeAvatarIndex(parsedAvatar),
          isLoadingProfile: false,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      final fallbackName = (user.displayName?.trim().isNotEmpty == true)
          ? user.displayName!.trim()
          : (user.email?.split('@').first ?? 'User');

      emit(
        state.copyWith(
          name: fallbackName,
          isLoadingProfile: false,
        ),
      );
    }
  }

  Future<void> saveProfileChanges({
    required String newName,
    required String newPhone,
    required int newAvatarIndex,
  }) async {
    final finalName = newName.trim().isEmpty ? state.name : newName.trim();
    final finalPhone = newPhone.trim().isEmpty ? state.phone : newPhone.trim();
    final safeAvatar = _normalizeAvatarIndex(newAvatarIndex);

    emit(
      state.copyWith(
        name: finalName,
        phone: finalPhone,
        avatarIndex: safeAvatar,
      ),
    );

    final uid = _auth.currentUser?.uid;
    if (uid != null) {
      await _firestore.collection('users').doc(uid).set(
        {
          'name': finalName,
          'phone': finalPhone,
          'avatarIndex': safeAvatar,
        },
        SetOptions(merge: true),
      );
    }
  }

  void clearProfile() {
    emit(
      state.copyWith(
        name: '',
        phone: '',
        avatarIndex: 0,
        tabIndex: 0,
        history: const [],
        isLoadingProfile: false,
      ),
    );
  }

  Future<void> loadWatchList() async {
    final saved = await WatchlistPrefs.load();
    if (isClosed) return;
    emit(state.copyWith(watchList: saved));
  }

  void changeTab(int index) {
    emit(state.copyWith(tabIndex: index));
  }

  void selectAvatar(int index) {
    emit(state.copyWith(avatarIndex: _normalizeAvatarIndex(index)));
  }

  void updateProfile(String newName, String newPhone) {
    final String finalName =
    newName.trim().isEmpty ? state.name : newName.trim();
    final String finalPhone =
    newPhone.trim().isEmpty ? state.phone : newPhone.trim();

    emit(
      state.copyWith(
        name: finalName,
        phone: finalPhone,
      ),
    );
  }

  void toggleWatchList(Movie movie) {
    List<Movie> updatedList = List.from(state.watchList);
    bool isExists = updatedList.any((item) => item.id == movie.id);

    if (isExists) {
      updatedList.removeWhere((item) => item.id == movie.id);
    } else {
      updatedList.insert(0, movie);
    }

    WatchlistPrefs.save(updatedList);
    emit(state.copyWith(watchList: updatedList));
  }


  void addToHistory(Movie movie) {
    List<Movie> updatedHistory = List.from(state.history);
    updatedHistory.removeWhere((item) => item.id == movie.id);
    updatedHistory.insert(0, movie);

    emit(state.copyWith(history: updatedHistory));
  }
}