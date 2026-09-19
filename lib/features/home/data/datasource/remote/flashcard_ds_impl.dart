import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/features/home/data/datasource/remote/flashcard_ds.dart';
import 'package:flashcards/shared/data/models/deck_model.dart';
import 'package:flashcards/shared/data/models/flashcard_model.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Implementation of [FlashcardDs].
final class FlashcardDsImpl implements FlashcardDs {
  /// Constructor of [FlashcardDsImpl].
  FlashcardDsImpl(this._firestore, this._user, {required this._talker});

  final FirebaseFirestore _firestore;
  final User? _user;
  final Talker _talker;

  /// Batch chunk size limit.
  static const batchLimit = 500;

  @override
  Future<void> createFlashcard(CardModel model) async {
    try {
      _talker.log('Creating card: $model');
      await _firestore
          .collection('flashcards')
          .doc(model.id)
          .set(model.toJson());
    } catch (e, st) {
      _talker.error(
        'Error in home ds / FlashcardDsImpl / createFlashcard',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  String generateId() {
    return _firestore.collection('flashcards').doc().id;
  }

  @override
  Future<void> updateFlashcard(CardModel model) async {
    try {
      _talker.log('Updating card: $model');

      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      final now = DateTime.now();

      final newModel = model.copyWith(updatedAt: now);

      await _firestore
          .collection('flashcards')
          .doc(model.id)
          .set(newModel.toJson());

      _talker.log('updated flashcard: $model -> $newModel');
    } catch (e, st) {
      _talker.error(
        'Error in home ds / FlashcardDsImpl / updateFlashcard',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  Stream<List<CardModel>> fetchFlashcardsByParentId(String id) {
    try {
      _talker.log('fetching flashcard of deck with id: $id');

      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      return _firestore
          .collection('flashcards')
          .where('userId', isEqualTo: userId)
          .where('deckId', isEqualTo: id)
          .snapshots()
          .map(
            (query) => query.docs
                .map((doc) => CardModel.fromJson(doc.data()))
                .toList(),
          )
          .handleError(
            (e) => throw Exception('Error in Firestore deck stream'),
          );
    } catch (e, st) {
      _talker.error(
        'Error in home / FlashcardDsImpl / fetchFlashcardsByParentId',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  Future<void> moveFlashcard(List<CardModel> models, DeckModel deck) async {
    try {
      _talker.log('Moving flashcards to deck $deck');

      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      final now = DateTime.now();

      final newModels = models
          .map(
            (model) => model.copyWith(
              deckId: deck.id,
              updatedAt: now,
              parentIds: [...deck.parentIds, deck.id],
            ),
          )
          .toList();

      for (var i = 0; i < newModels.length; i += batchLimit) {
        final end = newModels.length > i + batchLimit
            ? i + batchLimit
            : newModels.length;
        final chunk = newModels.sublist(i, end);

        final batch = _firestore.batch();

        for (final model in chunk) {
          batch.set(
            _firestore.collection('flashcards').doc(model.id),
            model.toJson(),
          );
        }

        await batch.commit();
      }
    } catch (e, st) {
      _talker.error('Error in home / FlashcardDsImpl / moveFlashcard', e, st);
      rethrow;
    }
  }

  @override
  Future<void> deleteFlashcards(List<CardModel> models) async {
    try {
      final ids = models.map((model) => model.id).toList();

      for (var i = 0; i < ids.length; i += batchLimit) {
        final end = i + batchLimit > ids.length ? ids.length : i + batchLimit;
        final chunk = ids.sublist(i, end);

        final batch = _firestore.batch();

        for (final id in chunk) {
          batch.delete(_firestore.collection('flashcards').doc(id));
        }

        await batch.commit();
      }
    } catch (e, st) {
      _talker.error(
        'Error in home / FlashcardDsImpl / deleteFlashcards',
        e,
        st,
      );
      rethrow;
    }
  }
}
