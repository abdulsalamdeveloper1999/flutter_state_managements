// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_riverpod/legacy.dart';

final stateNotifierProvider =
    StateNotifierProvider<StateNotifierExample, SearchState>((ref) {
      return StateNotifierExample();
    });

class StateNotifierExample extends StateNotifier<SearchState> {
  StateNotifierExample() : super(SearchState(search: '', switchValue: false));

  search(String query) {
    state = state.copyWith(search: query);
  }

  updateSwitch(bool value) {
    state = state.copyWith(switchValue: value);
  }
}

class SearchState {
  final String search;
  final bool switchValue;

  SearchState({required this.search, required this.switchValue});

  SearchState copyWith({String? search, bool? switchValue}) {
    return SearchState(
      search: search ?? this.search,
      switchValue: switchValue ?? this.switchValue,
    );
  }
}
