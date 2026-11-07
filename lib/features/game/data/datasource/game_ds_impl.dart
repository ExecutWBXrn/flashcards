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
      _talker.error('Error in home ds / DeckDsImpl / createDeck', e, st);
      rethrow;
    }
  }
}
