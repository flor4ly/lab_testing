class UserProfile {
  String? name;
  String? email;
  UserProfile({this.name, this.email});
}

class UserManager {
  UserProfile? profile;
  String getDisplayName() {
    return (profile?.name ?? 'Unknown').toUpperCase();
  }
}