import '../../models/movies_model.dart';

class ProfileState {
  final String name;
  final String phone;
  final int avatarIndex;
  final int tabIndex;
  final List<Movie> watchList;
  final List<Movie> history;
  final bool isLoadingProfile;

  const ProfileState({
    this.name = '',
    this.phone = '',
    this.avatarIndex = 0,
    this.tabIndex = 0,
    this.watchList = const [],
    this.history = const [],
    this.isLoadingProfile = false,
  });

  ProfileState copyWith({
    String? name,
    String? phone,
    int? avatarIndex,
    int? tabIndex,
    List<Movie>? watchList,
    List<Movie>? history,
    bool? isLoadingProfile,
  }) {
    return ProfileState(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      avatarIndex: avatarIndex ?? this.avatarIndex,
      tabIndex: tabIndex ?? this.tabIndex,
      watchList: watchList ?? this.watchList,
      history: history ?? this.history,
      isLoadingProfile: isLoadingProfile ?? this.isLoadingProfile,
    );
  }
}