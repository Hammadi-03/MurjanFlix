import 'package:flutter/material.dart';

/// Central access point: `AppLocalizations.of(context).someKey`
class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
    Locale('id'),
  ];

  static const Map<String, Map<String, String>> _translations = {
    'ar': {
      // Nav
      'nav_home': 'الرئيسية',
      'nav_discover': 'اكتشف',
      'nav_search': 'بحث',
      'nav_watchlist': 'قائمة المشاهدة',

      // Home
      'app_title': 'MurjanFlix',
      'section_now_playing': '🎬 يُعرض الآن',
      'section_popular': '🔥 الأكثر شعبيةً',
      'section_trending': '📈 الأكثر رواجًا هذا الأسبوع',
      'section_top_rated': '⭐ الأعلى تقييمًا',
      'section_upcoming': '🎟️ قادمًا قريبًا',
      'retry': 'إعادة المحاولة',

      // Discover
      'discover_title': 'اكتشف',
      'discover_search_hint': 'ابحث عن أفلام...',
      'genre_all': 'الكل',

      // Search
      'search_title': 'البحث عن أفلام',
      'search_hint': 'ابحث بالعنوان...',
      'search_placeholder': 'ابحث عن أي فيلم في TMDB',
      'search_no_results': 'لم يُعثر على نتائج لـ',
      'search_clear': 'مسح',

      // Watchlist
      'watchlist_title': 'قائمتي',
      'watchlist_empty': 'قائمة المشاهدة فارغة',
      'watchlist_empty_hint':
          'أضف أفلامًا بالنقر على أيقونة الإشارة المرجعية\nفي أي صفحة تفاصيل فيلم.',
      'watchlist_discover': 'اكتشف أفلامًا',

      // Detail
      'detail_watch_trailer': 'مشاهدة الإعلان',
      'detail_no_trailer': 'لا يوجد إعلان',
      'detail_overview': 'نظرة عامة',
      'detail_director': 'المخرج',
      'detail_budget': 'الميزانية',
      'detail_revenue': 'الإيرادات',
      'detail_cast': 'طاقم التمثيل',
      'detail_similar': 'أفلام مشابهة',
      'detail_votes': 'تصويت',

      // Language picker
      'language': 'اللغة',
    },

    'en': {
      'nav_home': 'Home',
      'nav_discover': 'Discover',
      'nav_search': 'Search',
      'nav_watchlist': 'Watchlist',

      'app_title': 'MurjanFlix',
      'section_now_playing': '🎬 Now Playing',
      'section_popular': '🔥 Popular',
      'section_trending': '📈 Trending This Week',
      'section_top_rated': '⭐ Top Rated',
      'section_upcoming': '🎟️ Upcoming',
      'retry': 'Retry',

      'discover_title': 'Discover',
      'discover_search_hint': 'Search movies...',
      'genre_all': 'All',

      'search_title': 'Search Movies',
      'search_hint': 'Search by title...',
      'search_placeholder': 'Search for any movie on TMDB',
      'search_no_results': 'No movies found for',
      'search_clear': 'Clear',

      'watchlist_title': 'My Watchlist',
      'watchlist_empty': 'Your watchlist is empty',
      'watchlist_empty_hint':
          'Add movies by tapping the bookmark icon\non any movie detail page.',
      'watchlist_discover': 'Discover Movies',

      'detail_watch_trailer': 'Watch Trailer',
      'detail_no_trailer': 'No trailer available',
      'detail_overview': 'Overview',
      'detail_director': 'Director',
      'detail_budget': 'Budget',
      'detail_revenue': 'Revenue',
      'detail_cast': 'Cast',
      'detail_similar': 'Similar Movies',
      'detail_votes': 'votes',

      'language': 'Language',
    },

    'fr': {
      'nav_home': 'Accueil',
      'nav_discover': 'Découvrir',
      'nav_search': 'Recherche',
      'nav_watchlist': 'Ma liste',

      'app_title': 'MurjanFlix',
      'section_now_playing': '🎬 À l\'affiche',
      'section_popular': '🔥 Populaires',
      'section_trending': '📈 Tendances cette semaine',
      'section_top_rated': '⭐ Mieux notés',
      'section_upcoming': '🎟️ Prochainement',
      'retry': 'Réessayer',

      'discover_title': 'Découvrir',
      'discover_search_hint': 'Rechercher des films...',
      'genre_all': 'Tous',

      'search_title': 'Rechercher des films',
      'search_hint': 'Rechercher par titre...',
      'search_placeholder': 'Recherchez n\'importe quel film sur TMDB',
      'search_no_results': 'Aucun film trouvé pour',
      'search_clear': 'Effacer',

      'watchlist_title': 'Ma liste',
      'watchlist_empty': 'Votre liste est vide',
      'watchlist_empty_hint':
          'Ajoutez des films en appuyant sur l\'icône signet\nsur n\'importe quelle page de détail.',
      'watchlist_discover': 'Découvrir des films',

      'detail_watch_trailer': 'Voir la bande-annonce',
      'detail_no_trailer': 'Aucune bande-annonce disponible',
      'detail_overview': 'Synopsis',
      'detail_director': 'Réalisateur',
      'detail_budget': 'Budget',
      'detail_revenue': 'Recettes',
      'detail_cast': 'Distribution',
      'detail_similar': 'Films similaires',
      'detail_votes': 'votes',

      'language': 'Langue',
    },

    'id': {
      'nav_home': 'Beranda',
      'nav_discover': 'Jelajahi',
      'nav_search': 'Cari',
      'nav_watchlist': 'Daftar Tonton',

      'app_title': 'MurjanFlix',
      'section_now_playing': '🎬 Sedang Tayang',
      'section_popular': '🔥 Populer',
      'section_trending': '📈 Trending Minggu Ini',
      'section_top_rated': '⭐ Penilaian Terbaik',
      'section_upcoming': '🎟️ Segera Hadir',
      'retry': 'Coba Lagi',

      'discover_title': 'Jelajahi',
      'discover_search_hint': 'Cari film...',
      'genre_all': 'Semua',

      'search_title': 'Cari Film',
      'search_hint': 'Cari berdasarkan judul...',
      'search_placeholder': 'Cari film apa saja di TMDB',
      'search_no_results': 'Tidak ada film ditemukan untuk',
      'search_clear': 'Hapus',

      'watchlist_title': 'Daftar Saya',
      'watchlist_empty': 'Daftar tonton Anda kosong',
      'watchlist_empty_hint':
          'Tambahkan film dengan mengetuk ikon penanda\ndi halaman detail film mana saja.',
      'watchlist_discover': 'Jelajahi Film',

      'detail_watch_trailer': 'Tonton Trailer',
      'detail_no_trailer': 'Trailer tidak tersedia',
      'detail_overview': 'Ringkasan',
      'detail_director': 'Sutradara',
      'detail_budget': 'Anggaran',
      'detail_revenue': 'Pendapatan',
      'detail_cast': 'Pemeran',
      'detail_similar': 'Film Serupa',
      'detail_votes': 'suara',

      'language': 'Bahasa',
    },
  };

  String _t(String key) {
    final langCode = locale.languageCode;
    return _translations[langCode]?[key] ??
        _translations['en']![key] ??
        key;
  }

  // Nav
  String get navHome => _t('nav_home');
  String get navDiscover => _t('nav_discover');
  String get navSearch => _t('nav_search');
  String get navWatchlist => _t('nav_watchlist');

  // Home
  String get appTitle => _t('app_title');
  String get sectionNowPlaying => _t('section_now_playing');
  String get sectionPopular => _t('section_popular');
  String get sectionTrending => _t('section_trending');
  String get sectionTopRated => _t('section_top_rated');
  String get sectionUpcoming => _t('section_upcoming');
  String get retry => _t('retry');

  // Discover
  String get discoverTitle => _t('discover_title');
  String get discoverSearchHint => _t('discover_search_hint');
  String get genreAll => _t('genre_all');

  // Search
  String get searchTitle => _t('search_title');
  String get searchHint => _t('search_hint');
  String get searchPlaceholder => _t('search_placeholder');
  String get searchNoResults => _t('search_no_results');
  String get searchClear => _t('search_clear');

  // Watchlist
  String get watchlistTitle => _t('watchlist_title');
  String get watchlistEmpty => _t('watchlist_empty');
  String get watchlistEmptyHint => _t('watchlist_empty_hint');
  String get watchlistDiscover => _t('watchlist_discover');

  // Detail
  String get detailWatchTrailer => _t('detail_watch_trailer');
  String get detailNoTrailer => _t('detail_no_trailer');
  String get detailOverview => _t('detail_overview');
  String get detailDirector => _t('detail_director');
  String get detailBudget => _t('detail_budget');
  String get detailRevenue => _t('detail_revenue');
  String get detailCast => _t('detail_cast');
  String get detailSimilar => _t('detail_similar');
  String get detailVotes => _t('detail_votes');

  // Language picker
  String get language => _t('language');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supportedLocales
          .any((l) => l.languageCode == locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
