/// Tags `Hero` partagés entre la liste, la fiche et la galerie plein écran.
/// Une même photo doit avoir le même tag sur les deux écrans pour que
/// Flutter anime la transition entre eux.
abstract final class SpotHeroTags {
  static String photo(String spotId, int index) => 'spot-$spotId-photo-$index';
}
