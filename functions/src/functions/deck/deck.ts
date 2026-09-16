import { onDocumentDeleted } from "firebase-functions/v2/firestore";
import { getFirestore } from "firebase-admin/firestore";

export const onDeckDeleted = onDocumentDeleted(
  {
    document: "decks/{deckId}",
  },
  async (event) => {
    const deckId = event.params.deckId;
    const db = getFirestore();

    const flashcardsQuery = db.collection("flashcards").where("deckId", "==", deckId);
    const snapshot = await flashcardsQuery.get();

    if (snapshot.empty) {
      console.log(`Flashcards for ${deckId} not found.`);
      return;
    }

    const batch = db.batch();
    snapshot.docs.forEach((doc) => {
      batch.delete(doc.ref);
    });

    await batch.commit();
    console.log(`Successfully deleted ${snapshot.size} flashcards for deckId: ${deckId}`);
  }
);