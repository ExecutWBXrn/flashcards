import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/features/game/data/datasource/game_ds.dart';
import 'package:flashcards/shared/data/models/deck_model.dart';
import 'package:flashcards/shared/data/models/flashcard_model.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Implementation of [GameDs].
final class GameDsImpl implements GameDs {
  /// Constructor of [GameDsImpl].
  GameDsImpl({
    required this._firestore,
    required this._talker,
    required this._user,
  });

  final FirebaseFirestore _firestore;
  final User? _user;
  final Talker _talker;

  static const _chunkLimitUpdate = 490;

  @override
  Future<List<CardModel>> fetchFlashcards(DeckModel deck) async {
    try {
      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      _talker.log('fetching flashcards of $deck');

      final snap = await _firestore
          .collection('flashcards')
          .where('userId', isEqualTo: userId)
          .where('parentIds', arrayContains: deck.id)
          .get();

      return snap.docs.map((doc) => CardModel.fromJson(doc.data())).toList();
    } catch (e, st) {
      _talker.error('Error in game ds / GameDsImpl / fetchFlashcards', e, st);
      rethrow;
    }
  }

  @override
  Future<List<CardModel>> fetchFlashcardsLearn(DeckModel deck) async {
    try {
      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      _talker.log('fetching flashcards of $deck');

      final snap = await _firestore
          .collection('flashcards')
          .where('userId', isEqualTo: userId)
          .where('parentIds', arrayContains: deck.id)
          .where('repetitions', isEqualTo: 0)
          .get();

      return snap.docs.map((doc) => CardModel.fromJson(doc.data())).toList();
    } catch (e, st) {
      _talker.error(
        'Error in game ds / GameDsImpl / fetchFlashcardsLearn',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  Future<List<CardModel>> fetchFlashcardsRepeat(DeckModel deck) async {
    try {
      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      _talker.log('fetching flashcards of $deck');

      final snap = await _firestore
          .collection('flashcards')
          .where('userId', isEqualTo: userId)
          .where('parentIds', arrayContains: deck.id)
          .where('nextReviewAt', isLessThanOrEqualTo: Timestamp.now())
          .get();

      return snap.docs.map((doc) => CardModel.fromJson(doc.data())).toList();
    } catch (e, st) {
      _talker.error(
        'Error in game ds / GameDsImpl / fetchFlashcardsRepeat',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  Future<List<CardModel>> fetchFlashcardsStudied(DeckModel deck) async {
    try {
      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      _talker.log('fetching flashcards of $deck');

      final snap = await _firestore
          .collection('flashcards')
          .where('userId', isEqualTo: userId)
          .where('parentIds', arrayContains: deck.id)
          .where('repetitions', isGreaterThanOrEqualTo: 6)
          .get();

      return snap.docs.map((doc) => CardModel.fromJson(doc.data())).toList();
    } catch (e, st) {
      _talker.error(
        'Error in game ds / GameDsImpl / fetchFlashcardsStudied',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  Future<List<CardModel>> fetchFlashcardsProblematic(DeckModel deck) async {
    try {
      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      _talker.log('fetching flashcards of $deck');

      final snap = await _firestore
          .collection('flashcards')
          .where('userId', isEqualTo: userId)
          .where('parentIds', arrayContains: deck.id)
          .where('repetitions', isEqualTo: 1)
          .get();

      return snap.docs.map((doc) => CardModel.fromJson(doc.data())).toList();
    } catch (e, st) {
      _talker.error(
        'Error in game ds / GameDsImpl / fetchFlashcardsProblematic',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  Future<CardModel> updateCard(CardModel newCard) async {
    try {
      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      _talker.log('updating card: $newCard');

      final doc = _firestore.collection('flashcards').doc(newCard.id);

      await doc.update(newCard.toJson());

      return newCard;
    } catch (e, st) {
      _talker.error('Error in game ds / GameDsImpl / updateCard', e, st);
      rethrow;
    }
  }

  @override
  Future<List<CardModel>> updateCards(List<CardModel> newCards) async {
    try {
      final userId = _user?.uid;

      if (userId == null) throw Exception('user-not-logged');

      _talker.log('updating card: $newCards');

      for (var i = 0; i < newCards.length; i += _chunkLimitUpdate) {
        final end = (i + _chunkLimitUpdate < newCards.length)
            ? i + _chunkLimitUpdate
            : newCards.length;

        final chunk = newCards.sublist(i, end);
        final batch = _firestore.batch();

        for (final card in chunk) {
          final doc = _firestore.collection('flashcards').doc(card.id);

          batch.update(doc, card.toJson());
        }

        await batch.commit();
      }

      return newCards;
    } catch (e, st) {
      _talker.error('Error in game ds / GameDsImpl / updateCards', e, st);
      rethrow;
    }
  }
}
