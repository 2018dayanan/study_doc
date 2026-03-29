import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<_FeedPost> _posts = [
    _FeedPost(
      userName: 'Dr. Alan Turing',
      userAvatar: null,
      timeAgo: '2 min ago',
      description:
          'Quantum computing is no longer a distant dream. Here\'s a quick breakdown of how qubits differ from classical bits and why it matters for the future. 🧠⚛️',
      imageUrl: 'https://picsum.photos/seed/quantum/600/400',
      likes: 128,
      comments: 34,
      isLiked: false,
    ),
    _FeedPost(
      userName: 'Prof. Marie Curie',
      userAvatar: null,
      timeAgo: '15 min ago',
      description:
          'Organic chemistry might seem overwhelming at first, but once you understand the functional groups, everything clicks. Study tip: draw every reaction by hand. ✍️',
      imageUrl: 'https://picsum.photos/seed/chemistry/600/400',
      likes: 89,
      comments: 21,
      isLiked: true,
    ),
    _FeedPost(
      userName: 'Howard Zinn',
      userAvatar: null,
      timeAgo: '1 hr ago',
      description:
          'History is written by the victors — but what about the rest? Sharing a new perspective on World War II from a civilian standpoint. Worth the read. 📖',
      imageUrl: 'https://picsum.photos/seed/history/600/400',
      likes: 212,
      comments: 57,
      isLiked: false,
    ),
    _FeedPost(
      userName: 'Ada Lovelace',
      userAvatar: null,
      timeAgo: '3 hr ago',
      description:
          'The first algorithm was written long before computers existed. A reminder that ideas precede technology — always. Keep building, keep imagining. 💡',
      imageUrl: 'https://picsum.photos/seed/computer/600/400',
      likes: 305,
      comments: 88,
      isLiked: true,
    ),
  ];

  void _toggleLike(int index) {
    setState(() {
      final post = _posts[index];
      _posts[index] = _FeedPost(
        userName: post.userName,
        userAvatar: post.userAvatar,
        timeAgo: post.timeAgo,
        description: post.description,
        imageUrl: post.imageUrl,
        likes: post.isLiked ? post.likes - 1 : post.likes + 1,
        comments: post.comments,
        isLiked: !post.isLiked,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: CustomScrollView(
        slivers: [
          // ── Story / Quick Post bar ──────────────────────────────
          SliverToBoxAdapter(child: _StoryBar()),

          // ── Feed Posts ─────────────────────────────────────────
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _PostCard(
                post: _posts[index],
                onLike: () => _toggleLike(index),
              ),
              childCount: _posts.length,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Story Bar (top quick-action strip)
// ─────────────────────────────────────────────
class _StoryBar extends StatelessWidget {
  final List<Map<String, dynamic>> _stories = [
    {'label': 'Your Story', 'isAdd': true},
    {'label': 'Alan', 'isAdd': false},
    {'label': 'Marie', 'isAdd': false},
    {'label': 'Howard', 'isAdd': false},
    {'label': 'Ada', 'isAdd': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SizedBox(
        height: 80,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: _stories.length,
          itemBuilder: (context, i) {
            final s = _stories[i];
            return Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: s['isAdd']
                              ? null
                              : LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.primary.withOpacity(0.5),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                          color: s['isAdd'] ? const Color(0xFFEEF0F4) : null,
                        ),
                        child: Icon(
                          s['isAdd'] ? Icons.add : Icons.person_rounded,
                          color: s['isAdd'] ? AppColors.primary : Colors.white,
                          size: 24,
                        ),
                      ),
                      if (s['isAdd'])
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 10,
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    s['label'],
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Post Card
// ─────────────────────────────────────────────
class _PostCard extends StatelessWidget {
  final _FeedPost post;
  final VoidCallback onLike;

  const _PostCard({required this.post, required this.onLike});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ─────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 8, 10),
            child: Row(
              children: [
                // Avatar
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.primary.withOpacity(0.15),
                  child: Text(
                    post.userName[0],
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                // Name + time
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                      const SizedBox(height: 1),
                      Row(
                        children: [
                          Text(
                            post.timeAgo,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF9AA0B0),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.public_rounded,
                            size: 12,
                            color: Color(0xFF9AA0B0),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.more_horiz_rounded,
                    color: Color(0xFF9AA0B0),
                  ),
                ),
              ],
            ),
          ),

          // ── Description ────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Text(
              post.description,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF2D2D3A),
                height: 1.55,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ── Post Image ─────────────────────────
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(
              post.imageUrl,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  color: const Color(0xFFEEF0F4),
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFFEEF0F4),
                child: const Icon(
                  Icons.image_rounded,
                  size: 40,
                  color: Colors.grey,
                ),
              ),
            ),
          ),

          // ── Reactions summary ──────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                _ReactionBubble(emoji: '❤️', color: const Color(0xFFFF4D6D)),
                _ReactionBubble(emoji: '👍', color: const Color(0xFF4361EE)),
                const SizedBox(width: 6),
                Text(
                  '${post.likes} reactions',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF9AA0B0),
                  ),
                ),
                const Spacer(),
                Text(
                  '${post.comments} comments',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF9AA0B0),
                  ),
                ),
              ],
            ),
          ),

          // ── Divider ────────────────────────────
          const Divider(height: 1, color: Color(0xFFF0F2F5)),

          // ── Action Buttons ─────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                _ActionButton(
                  icon: post.isLiked
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  label: 'Like',
                  color: post.isLiked
                      ? const Color(0xFFFF4D6D)
                      : const Color(0xFF9AA0B0),
                  onTap: onLike,
                ),
                _ActionButton(
                  icon: Icons.mode_comment_outlined,
                  label: 'Comment',
                  color: const Color(0xFF9AA0B0),
                  onTap: () {},
                ),
                _ActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  color: const Color(0xFF9AA0B0),
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Reaction Bubble
// ─────────────────────────────────────────────
class _ReactionBubble extends StatelessWidget {
  final String emoji;
  final Color color;

  const _ReactionBubble({required this.emoji, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      margin: const EdgeInsets.only(right: 2),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      child: Center(child: Text(emoji, style: const TextStyle(fontSize: 10))),
    );
  }
}

// ─────────────────────────────────────────────
// Action Button
// ─────────────────────────────────────────────
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Data Model
// ─────────────────────────────────────────────
class _FeedPost {
  final String userName;
  final String? userAvatar;
  final String timeAgo;
  final String description;
  final String imageUrl;
  final int likes;
  final int comments;
  final bool isLiked;

  const _FeedPost({
    required this.userName,
    this.userAvatar,
    required this.timeAgo,
    required this.description,
    required this.imageUrl,
    required this.likes,
    required this.comments,
    required this.isLiked,
  });
}
