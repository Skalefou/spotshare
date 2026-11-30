import 'package:cloud_firestore/cloud_firestore.dart';

/// Outil de développement : insère quelques spots de démonstration.
///
/// Utilisé uniquement en mode debug (bouton sur le feed vide), en attendant
/// le formulaire de création (axe 4). Les données sont écrites au nom de
/// l'utilisateur connecté, donc les règles Firestore s'appliquent normalement.
class DemoSpotSeeder {
  DemoSpotSeeder(this._firestore);

  final FirebaseFirestore _firestore;

  Future<void> seed({
    required String uid,
    required String authorName,
    String? avatarUrl,
  }) async {
    final batch = _firestore.batch();
    for (final demo in _demoSpots) {
      final spotRef = _firestore.collection('spots').doc();
      batch
        ..set(spotRef, {
          'title': demo.title,
          'description': demo.description,
          'category': demo.category,
          'address': demo.address,
          'location': GeoPoint(demo.lat, demo.lng),
          'photoUrls': [
            for (final id in demo.pictureIds)
              'https://picsum.photos/id/$id/1200/800',
          ],
          'tags': demo.tags,
          'authorId': uid,
          'authorName': authorName,
          // La note est calculée par la Cloud Function à partir des avis.
          'ratingSum': 0,
          'ratingCount': 0,
          'favoriteCount': 0,
          'commentCount': 0,
          'createdAt': FieldValue.serverTimestamp(),
        })
        ..set(spotRef.collection('reviews').doc(uid), {
          'authorName': authorName,
          'authorAvatarUrl': avatarUrl,
          'rating': demo.rating,
          'comment': demo.review,
          'createdAt': FieldValue.serverTimestamp(),
        });
    }
    await batch.commit();
  }
}

typedef _DemoSpot = ({
  String title,
  String description,
  String category,
  String address,
  double lat,
  double lng,
  List<int> pictureIds,
  List<String> tags,
  int rating,
  String review,
});

const List<_DemoSpot> _demoSpots = [
  (
    title: 'Café des Volcans',
    description: 'Torréfaction maison et cafés filtres de producteurs '
        'éthiopiens. Grande table commune, idéal pour travailler le matin.\n\n'
        'Le flat white au lait d\'avoine est une référence.',
    category: 'cafe',
    address: '12 rue des Martyrs, 75009 Paris',
    lat: 48.8790,
    lng: 2.3400,
    pictureIds: [1060, 425, 30],
    tags: ['wifi', 'torréfaction', 'brunch'],
    rating: 5,
    review: 'Meilleur filtre du quartier, équipe adorable.',
  ),
  (
    title: 'Belvédère de Belleville',
    description: 'Vue panoramique sur tout Paris, de la tour Eiffel à '
        'Montparnasse. Magnifique au coucher du soleil.',
    category: 'viewpoint',
    address: 'Parc de Belleville, 47 rue des Couronnes, 75020 Paris',
    lat: 48.8716,
    lng: 2.3849,
    pictureIds: [1018, 1036, 1043],
    tags: ['coucher de soleil', 'gratuit'],
    rating: 4,
    review: 'Venez tôt, il y a du monde en été.',
  ),
  (
    title: 'Fresques de la rue Dénoyez',
    description: 'Une petite rue entièrement recouverte de graffitis, '
        'renouvelés en permanence par les artistes du quartier.',
    category: 'streetArt',
    address: 'Rue Dénoyez, 75020 Paris',
    lat: 48.8722,
    lng: 2.3780,
    pictureIds: [1031, 1067],
    tags: ['graffiti', 'photo'],
    rating: 4,
    review: '',
  ),
  (
    title: 'Le Train Bleu des Halles',
    description: 'Restaurant installé dans un ancien wagon-restaurant. '
        'Cuisine de bistrot revisitée, service à l\'ancienne.',
    category: 'restaurant',
    address: '3 rue Montorgueil, 75001 Paris',
    lat: 48.8635,
    lng: 2.3470,
    pictureIds: [292, 1080],
    tags: ['insolite', 'réservation conseillée'],
    rating: 3,
    review: 'Cadre génial, plats un peu chers.',
  ),
  (
    title: 'Jardin Nelson Mandela',
    description: 'Grand jardin au cœur des Halles, avec aires de jeux, '
        'pelouses ouvertes et vue sur Saint-Eustache.',
    category: 'park',
    address: 'Place René Cassin, 75001 Paris',
    lat: 48.8622,
    lng: 2.3446,
    pictureIds: [1047, 1040],
    tags: ['famille', 'pique-nique'],
    rating: 4,
    review: 'Parfait pour une pause déjeuner.',
  ),
];
