import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Placeholder until branches come from the backend (slice 2+).
const branchOptions = ['All branches', 'Nakuru', 'Eldoret'];

final branchFilterProvider = StateProvider<String>((ref) => branchOptions.first);
