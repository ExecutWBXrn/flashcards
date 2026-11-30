import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/features/home/data/datasource/remote/deck_ds.dart';
import 'package:flashcards/shared/data/models/deck_model.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// [DeckDs] implementation.
final class DeckDsImpl implements DeckDs {
  /// Constructor of [DeckDs]
  DeckDsImpl(this._firestore, this._user, {required this._talker});

  final FirebaseFirestore _firestore;
  final User? _user;
  final Talker _talker;

  /// Batch chunk size limit.
  static const batchLimit = 500;

  /// Firebase limit of deleting array.
  static const arrayContainsAnyLimit = 30;

  @override
  Future<void> createDeck(DeckModel model) async {
    try {
      _talker.log('Creating deck: $model');
      await _firestore.collection('decks').doc(model.id).set(model.toJson());
    } catch (e, st) {
      _talker.error('Error in home ds / DeckDsImpl / createDeck', e, st);
      rethrow;
    }
  }

  @override
  String generateId() {
    _talker.log('start creating deck id');
    return _firestore.collection('decks').doc().id;
  }

  @override
  Future<List<DeckModel>> fetchDeckModelsById(String? parentId) async {
    try {
      _talker.log('Fetching models of user with parentId: $parentId');

      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      var query = _firestore
          .collection('decks')
          .where('userId', isEqualTo: userId);

      if (parentId == null) {
        query = query.where('parentId', isNull: true);
      } else {
        query = query.where('parentId', isEqualTo: parentId);
      }

      final snap = await query.get();

      final decks = snap.docs
          .map((doc) => DeckModel.fromJson(doc.data()))
          .toList();

      _talker.log('Fetched models from firebase');

      return decks;
    } catch (e, st) {
      _talker.error(
        'Error in home ds / DeckDsImpl / fetchDeckModelsById',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  Stream<List<DeckModel>> fetchDeckModelsByIdStream(String? parentId) {
    try {
      _talker.log('Fetching models of user with parentId: $parentId');

      final userId = _user?.uid;
      if (userId == null) {
        throw Exception('user-not-logged');
      }

      var query = _firestore
          .collection('decks')
          .where('userId', isEqualTo: userId);

      if (parentId == null) {
        query = query.where('parentId', isNull: true);
      } else {
        query = query.where('parentId', isEqualTo: parentId);
      }

      return query.snapshots().asyncMap((snap) async {
        final decks = snap.docs.map((doc) {
          final data = doc.data();
          return DeckModel.fromJson(<String, dynamic>{
            ...data,
            'id': (data['id'] as String?)?.isNotEmpty == true
                ? data['id']
                : doc.id,
          });
        }).toList();

        return await Future.wait(
          decks.map((deck) async {
            try {
              final countSnap = await _firestore
                  .collection('flashcards')
                  .where('userId', isEqualTo: userId)
                  .where('parentIds', arrayContains: deck.id)
                  .count()
                  .get();

              return deck.copyWith(cardsCount: countSnap.count ?? 0);
            } on Exception catch (e, st) {
              _talker.warning(
                'Failed to count flashcards for deck ${deck.id}: $e',
                e,
                st,
              );
              return deck;
            }
          }),
        );
      }).handleError((Object error, StackTrace stackTrace) {
        _talker.error(
          'Error in home ds / DeckDsImpl / fetchDeckModelsByIdStream',
          error,
          stackTrace,
        );
        throw Exception('Error in Firestore deck stream: $error');
      });
    } catch (e, st) {
      _talker.error(
        'Error in home ds / DeckDsImpl / fetchDeckModelsByIdStream',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  Future<DeckModel> updateDeck(DeckModel model) async {
    try {
      _talker.log('Updating deck: $model');

      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      final now = DateTime.now();

      final newModel = model.copyWith(updatedAt: now);

      await _firestore.collection('decks').doc(model.id).set(newModel.toJson());
      _talker.log('Updated deck: $model');

      return newModel;
    } catch (e, st) {
      _talker.error('Error in home ds / DeckDsImpl / updateDeck', e, st);
      rethrow;
    }
  }

  @override
  Future<void> deleteDeck(DeckModel model) async {
    try {
      _talker.log('Delete deck: $model');

      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      await _firestore.collection('decks').doc(model.id).delete();

      _talker.log('Deleted deck: $model');
    } catch (e, st) {
      _talker.error('Error in home ds / DeckDsImpl / deleteDeck', e, st);
      rethrow;
    }
  }

  @override
  Future<DeckModel> fetchDeckModelById(String id) async {
    try {
      _talker.log('Try to fetch deck');

      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      final snap = await _firestore.collection('decks').doc(id).get();

      final modelJson = snap.data();

      if (modelJson == null) throw Exception('deck-not-found');

      return DeckModel.fromJson(modelJson);
    } catch (e, st) {
      _talker.error(
        'Error in home ds / DeckDsImpl / fetchDeckModelById',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  Future<void> deleteDecks(List<String> ids) async {
    _talker.log('try to delete decks: $ids');
    if (ids.isEmpty) return;
    try {
      final userId = _user?.uid;
      if (userId == null) throw Exception('user-not-logged');

      await _deleteChildDecks(ids);

      for (var i = 0; i < ids.length; i += batchLimit) {
        final end = (i + batchLimit < ids.length) ? i + batchLimit : ids.length;
        final chunk = ids.sublist(i, end);

        final batch = _firestore.batch();

        for (final id in chunk) {
          final ref = _firestore.collection('decks').doc(id);
          batch.delete(ref);
        }

        await batch.commit();
      }
    } catch (e, st) {
      _talker.error('Error in home ds / DeckDsImpl / deleteDecks', e, st);
      rethrow;
    }
  }

  Future<void> _deleteChildDecks(List<String> parentIds) async {
    try {
      final userId = _user?.uid;
      if (userId == null) throw Exception('user-not-logged');

      for (var i = 0; i < parentIds.length; i += arrayContainsAnyLimit) {
        final end = i + arrayContainsAnyLimit < parentIds.length
            ? i + arrayContainsAnyLimit
            : parentIds.length;
        final queryChunk = parentIds.sublist(i, end);

        final snap = await _firestore
            .collection('decks')
            .where('userId', isEqualTo: userId)
            .where('parentIds', arrayContainsAny: queryChunk)
            .get();

        final docs = snap.docs;

        if (docs.isEmpty) continue;

        for (var i = 0; i < docs.length; i += batchLimit) {
          final end = (i + batchLimit < docs.length)
              ? i + batchLimit
              : docs.length;
          final chunk = docs.sublist(i, end);

          final batch = _firestore.batch();

          for (final doc in chunk) {
            final ref = _firestore.collection('decks').doc(doc.id);
            batch.delete(ref);
          }

          await batch.commit();
        }
      }
    } catch (e, st) {
      _talker.error('Error in home ds / DeckDsImpl / _deleteChildDecks', e, st);
      rethrow;
    }
  }

  @override
  Future<void> moveDeck(DeckModel mover, DeckModel toMove) async {
    final userId = _user?.uid;
    if (userId == null) throw Exception('user-not-logged');
    if (toMove.parentIds.contains(mover.id)) {
      throw Exception('cant-move-to-child');
    }
    if (mover.id == toMove.id) throw Exception('cant-move-to-itself');
    try {
      final leftParentIds = [...toMove.parentIds, toMove.id];
      final oldParents = mover.parentIds;
      final oldParentsLength = oldParents.length;

      final now = DateTime.now();

      final newMoverData = mover.copyWith(
        updatedAt: now,
        parentId: toMove.id,
        parentIds: leftParentIds,
      );

      final childSnap = await _firestore
          .collection('decks')
          .where('userId', isEqualTo: userId)
          .where('parentIds', arrayContains: mover.id)
          .get();

      final childDoc = childSnap.docs;
      final newChildDecks = childDoc.map((snap) {
        final data = snap.data();
        final deck = DeckModel.fromJson(data);
        return deck.copyWith(
          updatedAt: now,
          parentIds: [
            ...leftParentIds,
            ...deck.parentIds.sublist(oldParentsLength),
          ],
        );
      }).toList();

      final newDecks = [newMoverData, ...newChildDecks];

      for (var i = 0; i < newDecks.length; i += batchLimit) {
        final end = (i + batchLimit < newDecks.length)
            ? i + batchLimit
            : newDecks.length;
        final chunk = newDecks.sublist(i, end);

        final batch = _firestore.batch();

        for (final deck in chunk) {
          batch.set(_firestore.collection('decks').doc(deck.id), deck.toJson());
        }

        await batch.commit();
      }
    } catch (e, st) {
      _talker.error('Error in home ds / DeckDsImpl / moveDecks', e, st);
      rethrow;
    }
  }
}
