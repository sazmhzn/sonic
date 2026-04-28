import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sonic_editorial/data/sample_data.dart';

import '../../../core/theme/app_colors.dart';
import '../../../presentation/widgets/shared_widgets.dart';
import '../album_details/album_details_screen.dart';
import '../browse/browse_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _ctrl = TextEditingController();
  late final SearchController _searchController;

  int _activeFilter = 0;

  @override
  void initState() {
    super.initState();
    _searchController = SearchController();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AppBackground(
        glowAlpha: 0.10,
        child: Stack(
          children: [
            SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  0,
                  AppSpacing.screenPadding,
                  120,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    _TopBar(controller: _ctrl, onAvatarTap: () {}),
                    const SizedBox(height: 18),
                    SearchAnchor(
                      searchController: _searchController,
                      builder:
                          (BuildContext context, SearchController controller) {
                            return SearchBar(
                              controller: controller,
                              padding: const WidgetStatePropertyAll<EdgeInsets>(
                                EdgeInsets.fromLTRB(24, 0, 12, 0),
                              ),
                              leading: const Icon(Icons.search),
                              hintText: 'Search...',
                              onTap: () {
                                controller.openView();
                              },
                              onChanged: (_) {
                                controller.openView();
                              },
                            );
                          },
                      suggestionsBuilder:
                          (BuildContext context, SearchController controller) {
                            final query = controller.text.toLowerCase();

                            final tracks = SampleData.trendingTracks.where((
                              track,
                            ) {
                              return track.title.toLowerCase().contains(
                                    query,
                                  ) ||
                                  track.artist.toLowerCase().contains(query);
                            }).toList();

                            return List.generate(tracks.length, (index) {
                              final track = tracks[index];

                              return _SuggestionRow(
                                title: track.title,
                                subtitle: track.artist,
                                duration: track.duration,
                                imageUrl: track.imageUrl,
                                onTap: () {
                                  controller.closeView(track.title);
                                  _navReplace(
                                    context,
                                    const AlbumDetailsScreen(),
                                  );
                                },
                              );
                            });
                          },
                    ),
                    const SizedBox(height: 18),
                    _FilterRow(
                      activeIndex: _activeFilter,
                      items: const ['All', 'Genre', 'Mood', 'Language'],
                      onChanged: (i) => setState(() => _activeFilter = i),
                    ),
                    const SizedBox(height: 26),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recent Searches',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                            color: AppColors.onSurface,
                          ),
                        ),
                        ResponsiveScale(
                          onTap: () {
                            setState(() {
                              _activeFilter = 0;
                            });
                            _searchController.clear();
                          },
                          child: Text(
                            'CLEAR ALL',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _RecentGrid(
                      items: [
                        _RecentItem(
                          title: 'Neon Pulse',
                          imageUrl:
                              'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=800&q=60',
                        ),
                        _RecentItem(
                          title: 'After Hours',
                          imageUrl:
                              'https://images.unsplash.com/photo-1523475472560-d2df97ec485c?auto=format&fit=crop&w=800&q=60',
                        ),
                        _RecentItem(
                          title: 'Midnight Jazz',
                          imageUrl:
                              'https://images.unsplash.com/photo-1725830071503-d705ef4a0975?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                        ),
                        _RecentItem(
                          title: 'Deep Echoes',
                          imageUrl:
                              'https://images.unsplash.com/photo-1557683304-673a23048d34?auto=format&fit=crop&w=800&q=60',
                        ),
                      ],
                      onTap: () =>
                          _navReplace(context, const AlbumDetailsScreen()),
                    ),
                    const SizedBox(height: 26),
                    Text(
                      'Suggestions for You',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ...[
                      _SuggestionRow(
                        title: 'Electric Dreams',
                        subtitle: 'The Synthwave Collection',
                        duration: '3:45',
                        imageUrl:
                            'https://images.unsplash.com/photo-1542204165-65bf26472b9b?auto=format&fit=crop&w=800&q=60',
                        onTap: () =>
                            _navReplace(context, const AlbumDetailsScreen()),
                      ),
                      _SuggestionRow(
                        title: 'Velvet Night',
                        subtitle: 'Lana Del Mar · Artist',
                        duration: '4:12',
                        imageUrl:
                            'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=800&q=60',
                        onTap: () =>
                            _navReplace(context, const AlbumDetailsScreen()),
                      ),
                      _SuggestionRow(
                        title: 'Frequency Shift',
                        subtitle: 'Audio Architects',
                        duration: '2:58',
                        imageUrl:
                            'https://images.unsplash.com/photo-1524502397800-2eeaad7c3fe5?auto=format&fit=crop&w=800&q=60',
                        onTap: () =>
                            _navReplace(context, const AlbumDetailsScreen()),
                      ),
                      _SuggestionRow(
                        title: 'Raw Vocals',
                        subtitle: 'Studio Sessions Vol. 1 · Playlist',
                        duration: 'Playlist',
                        imageUrl:
                            'https://images.unsplash.com/photo-1520975958221-3f61b4765b25?auto=format&fit=crop&w=800&q=60',
                        onTap: () =>
                            _navReplace(context, const AlbumDetailsScreen()),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AppBottomNav(
                activeIndex: 1,
                onTap: (i) {
                  if (i == 1) return;
                  if (i == 2) _navReplace(context, const BrowseScreen());
                  if (i == 3) _navReplace(context, const AlbumDetailsScreen());
                  if (i == 0) Navigator.of(context).pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _navReplace(BuildContext context, Widget screen) {
  Navigator.of(context).pushReplacement(
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => screen,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(begin: const Offset(0.1, 0), end: Offset.zero)
              .animate(
                CurvedAnimation(
                  parent: animation,
                  curve: const Cubic(0.23, 1, 0.32, 1),
                ),
              ),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    ),
  );
}

class _TopBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback? onAvatarTap;
  const _TopBar({required this.controller, this.onAvatarTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSpacing.topBarHeight,
      child: Row(
        children: [
          const Icon(Icons.menu_rounded, color: AppColors.primary, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'SONIC EDITORIAL',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
                color: AppColors.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 10),
          ResponsiveScale(
            onTap: onAvatarTap,
            child: const CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.surfaceContainerHigh,
              child: Icon(Icons.person, color: AppColors.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  final List<String> items;
  final int activeIndex;
  final ValueChanged<int> onChanged;
  const _FilterRow({
    required this.items,
    required this.activeIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(items.length, (i) {
        final isActive = i == activeIndex;
        return Padding(
          padding: EdgeInsets.only(right: i == items.length - 1 ? 0 : 10),
          child: ResponsiveScale(
            onTap: () => onChanged(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                color: isActive
                    ? AppColors.primary
                    : AppColors.surfaceContainerLow,
              ),
              child: Text(
                items[i],
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: isActive ? AppColors.onPrimary : AppColors.onSurface,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _RecentItem {
  final String title;
  final String imageUrl;
  _RecentItem({required this.title, required this.imageUrl});
}

class _RecentGrid extends StatelessWidget {
  final List<_RecentItem> items;
  final VoidCallback? onTap;
  const _RecentGrid({required this.items, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 130,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final item = items[i];
        return ResponsiveScale(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: AppColors.surfaceContainerLow,
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                Expanded(
                  child: CachedNetworkImage(
                    imageUrl: item.imageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    item.title,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SuggestionRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final String duration;
  final String imageUrl;
  final VoidCallback? onTap;
  const _SuggestionRow({
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveScale(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                width: 46,
                height: 46,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(
              duration,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: AppColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.more_vert_rounded,
              color: AppColors.onSurfaceVariant,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
