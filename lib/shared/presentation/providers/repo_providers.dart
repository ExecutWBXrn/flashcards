import 'package:flashcards/shared/data/repo_impl/auth_repository_impl.dart';
import 'package:flashcards/shared/domain/repo/auth_repository.dart';
import 'package:flashcards/shared/presentation/providers/data_source_providers.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'repo_providers.g.dart';

/// [AuthRepository] provider.
@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) =>
    AuthRepositoryImpl(firebaseAuthDs: ref.read(firebaseAuthDsProvider));

