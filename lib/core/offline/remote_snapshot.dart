/// Donnée reçue du serveur, avec son origine.
///
/// Sans réseau, Firestore répond quand même, depuis son propre cache
/// (`isFromCache`), et ce cache peut être vide ou incomplet. Seule une
/// réponse du serveur permet de conclure qu'une donnée a été supprimée.
typedef RemoteSnapshot<T> = ({T value, bool isFromCache});
