import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/freatures/home/data/datasource/remote/deck_ds.dart';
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
  static const chunkSize = 500;

  /// Firebase limit of deleting array.
  static const arrayContainsAnyLimit = 30;

  @override
  Future<void> createDeck(DeckModel model) async {
    try {
      _talker.log('Creating model: $model');
      await _firestore.collection('decks').doc(model.id).set(model.toJson());
    } catch (e, st) {
      _talker.error(e, st);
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
      _talker.error(e, st);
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
      _talker.error(e, st);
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
      _talker.error(e, st);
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
      _talker.error(e, st);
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

      for (var i = 0; i < ids.length; i += chunkSize) {
        final end = (i + chunkSize < ids.length) ? i + chunkSize : ids.length;
        final chunk = ids.sublist(i, end);

        final batch = _firestore.batch();

        for (final id in chunk) {
          final ref = _firestore.collection('decks').doc(id);
          batch.delete(ref);
        }

        await batch.commit();
      }
    } catch (e, st) {
      _talker.error(e, st);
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

        if(docs.isEmpty) continue;

        for (var i = 0; i < docs.length; i += chunkSize) {
          final end = (i + chunkSize < docs.length) ? i + chunkSize : docs.length;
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
      _talker.error(e, st);
      rethrow;
    }
  }
}
