import 'package:flutter_riverpod/legacy.dart';

import '../models/place.dart';

class UserPlacesNotifier extends StateNotifier<List<Place>>{
  UserPlacesNotifier() : super(const []);

  void addPlace(String title){
    final newPlace = Place(title : title);
    state = [newPlace, ...state];
  }
}

final userPlacesProvider = StateNotifierProvider<UserPlacesNotifier, List<Place>>(
    (ref) => UserPlacesNotifier(),
);