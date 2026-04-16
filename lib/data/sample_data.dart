import 'models.dart';

/// Static sample data matching the Stitch HTML designs.
class SampleData {
  SampleData._();

  static const String profileImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuCRcbQQTvBTC21-_0-zpAFxg_cpZGlGAtLHxP62TSaf3JF4tm-XSl6AiYsxNwVT_9BZBjajH_ExwPUpKKMQ5fQdQg2F6Euq7A1rq_BbEkzo-YRjTi8IgxN_9sjIf0eCYoFqAuAVRa7LJ4n75-0lsUFpIobkpoxD9OgLL_F1IqCdTJiC2JgeQr0S_FDXZNMVcPm5r46_j8aEWbNu5GkIYsA74JTVAk4k-0QEoDx2nueCKMZfWQuoVRTsrNq4rTwkaZAB11a360i7uXc';

  static const String heroImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuDnYeMsBcTO0qBhviyO4lJTEoHd-v0GB026WD0jjtoRnXSzvyZ5l8EAei8jEhlBxq5bQ4s1tTCqmQZBPQ5ya1fezMd8NcOvCD56RDvcgY5dBQ2IeAioGjILr4Qa43ElUcYZFV3r5Z0kUuc89u0KWLHBNiPWItVtFNLt_hRv4JzJZDlQSl91CLP27nM0cKKiSIV7nZSaIObCIYYrFX0atAKXBuSO9to7nesfwBBmIptCTsL-FWxAIY8quEQm2Y3IyYQWMC6A_eZspIQ';

  static const String nowPlayingAlbumArtUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuDGTx-IcWZtCrxT62_P1nqOBNV0oP_XcJxr7NeP9FislZu-El5Al4dZ_QqHj-8kbEldWdyOxZa4D3I2cUeORdoK3nFqajH5nLaxYEzxOGIkixrxWDY6FKf8EJVoxGDEGmKRqIuSxSK-JnwTjh4-2SSZVMYm3j8hx8UuG5PUPdfFgvEeSpgfnOCxf35PrTwupJZVmbEK76qSOZM-1_I44SU9ZMq0WojOEpj6QHF6WozyVM8WLGrnKV9daDAKwReqS2HzxzbwQDR50QU';

  static const String miniPlayerImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuB5TXUTHacQfiafEoM8LzYCTzQKjivGZn56JT3J8AeBecjtdfruoPfto33T1zjaby3JQ2QFP9HPgUA9lwd_dWR_UHhEdvapnJAxzRMGKuH9PuJgSqwkfhzcvKPRjrj-8_tJVIWER9piH3kKbjKZOi56rOhoKBrDUZaJS-iZ5wvNIFY5Ulyiuo5baxJWupr2PVCsuSedXSl2tm1YitaQh0JnCOUB_ThjAMOnIrO7tdUquf2JAne8jZmWbyOkFKtTSAFJT_cuo-v2xdI';

  static const String nowPlayingProfileUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuAhaIwAz5oy7xzy7yIMAqNNuNxX51UinGWaiotv2vEIsHFpkZcKVfewvk204xKbTadQHCIxckiDoAE8R2r4mckkfXg92iTVM0ZZ7H2c8WzYVPzgRR-a8Zx4hHKuDNI4HdEPQeC1KXfx3sKu0zfNi-AhfQomuff_hslPpnkIyvcylKT1_WYuKEI8rxa7Ygxsd45PN1NSq-MqA5Idj6cijH86Z-YEJIsL67vaoVC3Ncv6BRoJH9S0omjALDRF2k7jul6mTqvN4qbSNOw';

  // Quick access playlists (shown in the grid below "Good morning")
  static const List<Playlist> recentPlaylists = [
    Playlist(
      title: 'After Hours Radio',
      subtitle: '',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDExkI3nSdW7zWs5_k4aNLrStzWYLmXGT9BYbKhQpOcJU6hoQ8tzpH8kafhNyPLfLaazR-OZ6e4nwdXYyG243SdCdOuaad4mso2n7vxZC8PxznlATkOf54LjyNtVRTdQoy39HuYcxNMZhyA-mTsPc483xPaDPjWxRAPUKEjJypLJ6hmu7tJs2wP5SZIpEAjjhS3mwuW8a-aSjX5qBIe9hiTeMM9nZkrzwS4O8QSR91uvXeyZ1f1mPGZ1KLEU6o6PfGXlaecrgtSODY',
    ),
    Playlist(
      title: 'Lofi Beats to Study',
      subtitle: '',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBQ82NOAUBXZh4VuLyz6x0OwTCi9IK6g0IAYCLsN_YsHf6NCOY4oIatdpfgMUHf4VH6kOkPumcz7pCz-W19Izn8n4IjIrc1zbiuSPSi-w1m_TZzOC8Lhlfp046YDPhBe7qnFK4xcR0SWbOMO4mAAjBOhGeyWYaJYfmDBaKrxE1Ol6SiDXPtDPNZAc-DrI9DGdGPhRJDQM1pAKyb5-I5i0DarxsEkRPLevuNZ_HJmSvsxdlbtIa5RkKyQdn5FQjZLyCdUhBm6JBw5vE',
    ),
    Playlist(
      title: 'The Indie Stage',
      subtitle: '',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDwCKLilDVYLBdwSfRdBJaILkIYMNyU3Db7h4sA6N-gX_HajOwM6pOQjQPyPAGKRxHhMxsKaMFDuMaEGTaNIYeLa8wPpgFGRg_rJHrlAivbvSlOpTDmzVd2vf8StLECP2ooW202m3NQqNIuD1EzA2lntVYZoUSQNU1IyaAdXl68qeYJMZyTTvBtj5FRFh1aM3Z3eya5ttGd84nf--mYbMMHELxgpWdPiIg61UV3NId04X5G6mf0opZp-cVF7JWv6U1TA8vjTy5-tmE',
    ),
    Playlist(
      title: 'Dance Pop Hits',
      subtitle: '',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAkiynXCwPuNBBzjYWptcrG2XjxpHSzv00WyxvuvXnCS9IZLc7K-2NjB6d8JEY25vn85XUjMbnVvSh2bUCXIwm1VC-OTGeQxhUMM6RBgrwMDoScJ1gBjHvPtp0CoCV73_jhYUSMCHMshDvsNKKdJXdadosNmvzWKRtriafCnSqLjUJ1WSdUhYvpPor4cxGxECUG-eipTpO7RKeBhIRyz6pJaJqFTquQxVqWs4QNLvBpPlDRyHSWDA8b1L-9_VgpeDlqDFtNiOzDBHs',
    ),
  ];

  // "Made for you" recommendation cards
  static const List<Playlist> recommendations = [
    Playlist(
      title: 'Daily Mix 1',
      subtitle: 'The Weeknd, Daft Punk, Kavinsky and more',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDfM13D2pibyhKKNRCpV527diXkFD84MtRVJwOcl9THBIWtT7D630Pmr_WgSQJw6B97TuPhHZvEXWr7ygVgWk_pewZFOt7T5ESCNLeswZvgmfrFliKy8aMl0aRmiJt38m93Dze3rGJX127iz2kaHPrPoA-AeYjhArxIvMLSivbREAOiLFYChvg5lVIGPyDqxiFmMQbdExHut9IJxV6MNI4D5THhhYozWbzTakg4W2aE5W7XhO3gM_Pq7zoWI46WsC5SznKUZWfOwtw',
    ),
    Playlist(
      title: 'Discover Weekly',
      subtitle: 'Your weekly mixtape of fresh music',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuC_zPxYHXOPtRtDXubMeR4uuCOPc2Zot-Lnr9kdZWIe7kAgwwDSnnMltT0xJXExlcDNOd_SvTNzeMt84KA6LQIOhCiFk8lUiV4rFF4QJ2uer6NUGAz9Js0xXBZafUJT6O_2vuVu9vDPL7afLCRjMDG-55_LF9SWdBg0wn2qhPj9_jbA1rAfJVQzOrmmtWZexbGb6bH5lF8VDpDUEfGAnOdJBSHh7kGZKSxk8aPYquvYxFXFw0Rfd2uVCgwrrb6VGQ5NdlYss5HXJds',
    ),
    Playlist(
      title: 'Release Radar',
      subtitle: 'Catch all the latest music from artists you follow',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCZt6PfFhxfdlu-zY_XDatbgLTO83l3KiV-CNwrfhuBXMoj7UMNcfXCgIJEEKletQgUzrZeGFg184mTKc8VtOVB7SEdt8aK_7ID2x2qCbRZLSmu8h1zkdvRRy-4Fu3YPDGzaqf53l8f3uTS0VqjgLJ6PCuZ4AG3TXb56eCBegFJXE59i6ztg53oWlOZI7wCxPj3FJ_5yyj_ErYbGPOlO-shRdD96GjfUaBnCGTQBCOlfSMrS_0D65UmKUZZnjUyq9X2cPkzVJm8agU',
    ),
    Playlist(
      title: 'Summer Rewind',
      subtitle: 'The songs that defined your previous summers',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuChFxs0njoiOeqop99R654mxV7XtIpSoGhSZBe6FH07NSaw1V9Iv9v0SvQEC0RPxdkok9zqDm0CPVCbh08ZIHuTmZd80xuhx_CIvg2MYj9zyMDOXJjXlk3AnkeXF8vObFEZW1LAaMBHlgajV6viTDv9hfrCBv_lis7CVx6gblbNgx3vJ6uePjNDfd1sOHwBm7hVclvtymHHu9qI6A4xuJAHAey2rFTR5PZYBlVty-ff0QPxrP9Iaa6nS0OrAhirhuPKA4FCg5aPCFE',
    ),
  ];

  // Trending tracks
  static const List<Track> trendingTracks = [
    Track(
      title: 'Midnight Cityscape',
      artist: 'Neon Dreams',
      albumName: 'Solar Impulse',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCS5ZLM77tLIxMjVdxDxrb_YjMg-SHnvfIfNxxuueoCWUdGYREkItMdBLDhWidFfeLYGOg78vdcbdb1zOYydfxxo79G1XBL1s5IR1NP5BOBhnLCng4kJmKWxfgpuLr9AJx7HiGAJAFkfveiYKt0qJmwEfqMB2teD_uUXzhvBPSxGSM5DeVRA_qxxIJbWauyqftV93x-hwZJlbd3Af6t8mI4VOJ6K7ev_LVC79cQ1uCT4q7oF_Y6LB0fpKcyFP-gOib9GDpJN-t-jEE',
      duration: '3:42',
    ),
    Track(
      title: 'Crystal Echoes',
      artist: 'Ambient Flux',
      albumName: 'Prism State',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCZn2S538mFoRh0HCs9fvdMhnk6DdK4w78eXMDcIDlzIYXRMPJXynDYIk2JYFY_cMFG7U1Alt95RhRsGNZHIqgeMcbJKF6UrRuKz5EauXfGBCltetdt4ibrctvR3-evjOhZejXwwXZqTOs1btvbnyG5Uhxp0HeHnPcuC2YrjA_dM_AslNZm6eRBNfGOmDFtMJhqlVXZXunwr6s8jRaiYvwz6ZOZD7iUIfEknJCWUOBFMrQJrr7nwEG_Ut_1VTbVL6BVMOmOc1gKUh8',
      duration: '5:18',
      isFavorite: true,
    ),
    Track(
      title: 'Lost in the Rhythm',
      artist: 'The Nightfall Duo',
      albumName: 'Afterglow',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBmQc4fGkP_Rso_w523Nazrb8JRj5OyBQ2dh2VbojL7gEP8fxcLw7EzV1_86IBdQUF8dDKyQ85zvKgRunvhAQy_Z2mfPCnj_fCK1i-LEXyjyvRsP9iIkCsLSFFVKp_6wsTKGAg8we7iakrrDU3QHMTR8IcO4CdWYcutvMtCPgP7PRQW6V9bcYQ6D9jr51laniqGHNzXM3DBd7x0VlBcxDLazkv0gqoTYu3c3OV4mYP3f8Xn4JtDz9WVQ71tIFCBXuA83MRSavo_d44',
      duration: '2:55',
    ),
  ];
}
