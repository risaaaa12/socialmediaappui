import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:video_player/video_player.dart';
import '../models/post_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // 🌿 COTTAGECORE AESTHETIC CONTENT
  final List<Post> pinterestData = [
    // 🌸 FASHION & OOTD
    Post(
      id: "1",
      url: "https://images.pexels.com/photos/3621234/pexels-photo-3621234.jpeg?auto=compress&cs=tinysrgb&w=400",
      title: "Flowy Cottagecore Dress",
      description: "Fashion & OOTD",
      isVideo: false,
    ),
    // 🌿 NATURE VIDEO
    Post(
      id: "2",
      url: "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
      title: "Soft Spring Meadow",
      description: "Floral Aesthetic",
      isVideo: true,
    ),
    // 🏡 ROOM DECOR
    Post(
      id: "3",
      url: "https://images.pexels.com/photos/1080721/pexels-photo-1080721.jpeg?auto=compress&cs=tinysrgb&w=400",
      title: "Cozy Cottage Room",
      description: "Room Decor",
      isVideo: false,
    ),
    // 💄 BEAUTY VIDEO
    Post(
      id: "4",
      url: "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
      title: "Natural Dewy Makeup",
      description: "Beauty & Makeup",
      isVideo: true,
    ),
    // ☕ FOOD & COFFEE
    Post(
      id: "5",
      url: "https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg?auto=compress&cs=tinysrgb&w=400",
      title: "Morning Tea & Flowers",
      description: "Food & Coffee",
      isVideo: false,
    ),
    // 🌸 FASHION
    Post(
      id: "6",
      url: "https://images.pexels.com/photos/2065195/pexels-photo-2065195.jpeg?auto=compress&cs=tinysrgb&w=400",
      title: "Linen & Lace OOTD",
      description: "Fashion & OOTD",
      isVideo: false,
    ),
    // 🌿 NATURE VIDEO
    Post(
      id: "7",
      url: "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
      title: "Garden Golden Hour",
      description: "Room Decor",
      isVideo: true,
    ),
    // 🍰 FOOD & COFFEE
    Post(
      id: "8",
      url: "https://images.pexels.com/photos/1126359/pexels-photo-1126359.jpeg?auto=compress&cs=tinysrgb&w=400",
      title: "Rustic Baked Treats",
      description: "Food & Coffee",
      isVideo: false,
    ),
    // 💐 ROOM DECOR
    Post(
      id: "9",
      url: "https://images.pexels.com/photos/931177/pexels-photo-931177.jpeg?auto=compress&cs=tinysrgb&w=400",
      title: "Wildflower Bedroom",
      description: "Room Decor",
      isVideo: false,
    ),
    // 🧴 BEAUTY
    Post(
      id: "10",
      url: "https://images.pexels.com/photos/3762875/pexels-photo-3762875.jpeg?auto=compress&cs=tinysrgb&w=400",
      title: "Natural Skincare Ritual",
      description: "Beauty & Makeup",
      isVideo: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFFFF5F7),

      drawer: Drawer(
        backgroundColor: const Color(0xFFFFF5F7),
        child: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFF48FB1), Color(0xFFF8BBD0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.auto_awesome, size: 35, color: Color(0xFFF06292)),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "WhimsApp 🌸",
                      style: TextStyle(
                        fontSize: 22,
                        fontFamily: 'Serif',
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Your Whimsical World",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              _drawerItem(Icons.home_rounded, "Feed", () => Navigator.pop(context)),
              _drawerItem(Icons.favorite_rounded, "Favorites", () => Navigator.pop(context)),
              _drawerItem(Icons.collections, "Whimsical Boards", () => Navigator.pop(context)),
              _drawerItem(Icons.settings_rounded, "Settings", () => Navigator.pop(context)),
              const Spacer(),
              const Divider(color: Color(0xFFF8BBD0), thickness: 1),
              _drawerItem(Icons.logout_rounded, "Logout", () => Navigator.pop(context),
                  color: const Color(0xFFF06292)),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),

      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF5F7),
        elevation: 0,
        toolbarHeight: 90,
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded, color: Color(0xFFF06292), size: 28),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        title: Row(
          children: [
            const Text(
              "WhimsApp",
              style: TextStyle(
                fontFamily: 'Serif',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFFF06292),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFC8E6C9), width: 1.2),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Search ideas...",
                    hintStyle: TextStyle(color: Colors.green, fontSize: 12),
                    prefixIcon: Icon(Icons.search, color: Color(0xFF81C784), size: 18),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFFF06292),
          labelColor: const Color(0xFF2E7D32),
          unselectedLabelColor: Colors.grey,
          tabs: const [Tab(text: "For you"), Tab(text: "Today")],
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: [
          _buildGrid(),
          const Center(
            child: Text(
              "Whimsical Updates ✨",
              style: TextStyle(color: Color(0xFFF06292), fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String label, VoidCallback onTap, {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? const Color(0xFF81C784), size: 24),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: color ?? const Color(0xFF455A64),
        ),
      ),
      onTap: onTap,
      horizontalTitleGap: 8,
    );
  }

  Widget _buildGrid() {
    return MasonryGridView.count(
      padding: const EdgeInsets.all(12),
      crossAxisCount: 2,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      itemCount: pinterestData.length,
      itemBuilder: (context, index) => PinCard(post: pinterestData[index]),
    );
  }
}

class PinCard extends StatefulWidget {
  final Post post;
  const PinCard({super.key, required this.post});

  @override
  State<PinCard> createState() => _PinCardState();
}

class _PinCardState extends State<PinCard> {
  bool isLiked = false;
  bool isReposted = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Container(
            color: const Color(0xFFF1F8E9),
            child: widget.post.isVideo
                ? VideoCard(url: widget.post.url)
                : Image.network(
              widget.post.url,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: 180,
                  color: const Color(0xFFFCE4EC),
                  child: const Center(
                    child: CircularProgressIndicator(color: Color(0xFFF06292)),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) => Container(
                height: 180,
                color: const Color(0xFFFCE4EC),
                child: const Center(
                  child: Icon(Icons.broken_image, color: Color(0xFFF06292)),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10, left: 4, right: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.post.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF455A64),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.post.description,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF81C784),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => setState(() => isLiked = !isLiked),
                        child: Icon(
                          isLiked ? Icons.favorite : Icons.favorite_border,
                          size: 20,
                          color: isLiked ? const Color(0xFFF06292) : Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 14),
                      GestureDetector(
                        onTap: () => setState(() => isReposted = !isReposted),
                        child: Icon(
                          Icons.repeat,
                          size: 20,
                          color: isReposted ? const Color(0xFF81C784) : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Saved to WhimsCollection! 🎀"),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: Color(0xFFF06292),
                        ),
                      );
                    },
                    child: const Icon(
                      Icons.download_rounded,
                      size: 20,
                      color: Color(0xFFF06292),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class VideoCard extends StatefulWidget {
  final String url;
  const VideoCard({super.key, required this.url});

  @override
  State<VideoCard> createState() => _VideoCardState();
}

class _VideoCardState extends State<VideoCard> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.url))
      ..initialize().then((_) {
        if (mounted) setState(() {});
      })
      ..setLooping(true)
      ..setVolume(0)
      ..play();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _controller.value.isInitialized
        ? AspectRatio(
      aspectRatio: _controller.value.aspectRatio,
      child: VideoPlayer(_controller),
    )
        : Container(
      height: 200,
      color: const Color(0xFFF1F8E9),
      child: const Center(
        child: CircularProgressIndicator(color: Color(0xFFF06292)),
      ),
    );
  }
}