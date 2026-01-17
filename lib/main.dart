import 'package:flutter/material.dart';

void main() {
  runApp(const FacebookCloneApp());
}

class FacebookCloneApp extends StatelessWidget {
  const FacebookCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Facebook Clone',
      theme: ThemeData(
        primaryColor: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF0F2F5),
      ),
      home: const MainTabs(),
    );
  }
}

// ===================== TABS =====================
class MainTabs extends StatefulWidget {
  const MainTabs({super.key});

  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeFeed(),
    Center(child: Text('Friends Page')),
    Center(child: Text('Watch Page')),
    Center(child: Text('Notifications Page')),
    Center(child: Text('Menu Page')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Friends'),
          BottomNavigationBarItem(icon: Icon(Icons.video_library), label: 'Watch'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
      ),
    );
  }
}

// ===================== HOME FEED =====================
class HomeFeed extends StatelessWidget {
  const HomeFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          'facebook',
          style: TextStyle(color: Colors.blue, fontSize: 26, fontWeight: FontWeight.bold),
        ),
        actions: const [
          _CircleIcon(icon: Icons.search),
          _CircleIcon(icon: Icons.message),
        ],
      ),
      body: ListView(
        children: const [
          CreatePostCard(),
          StorySection(),
          PostCard(
            userName: 'Ali Mohamed',
            time: '1h',
            content: 'Flutter makes UI development fast 🚀',
            imageUrl: 'https://picsum.photos/500/300',
          ),
          PostCard(
            userName: 'Ayaan Yusuf',
            time: '3h',
            content: 'Building apps with Dart ❤️',
            imageUrl: 'https://picsum.photos/500/301',
          ),
        ],
      ),
    );
  }
}

class _CircleIcon extends StatelessWidget {
  final IconData icon;
  const _CircleIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: CircleAvatar(
        backgroundColor: const Color(0xFFE4E6EB),
        child: Icon(icon, color: Colors.black),
      ),
    );
  }
}

// ===================== CREATE POST =====================
class CreatePostCard extends StatelessWidget {
  const CreatePostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                const CircleAvatar(backgroundImage: NetworkImage('https://picsum.photos/50')),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "What's on your mind?",
                      filled: true,
                      fillColor: const Color(0xFFF0F2F5),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _PostAction(icon: Icons.videocam, label: 'Live', color: Colors.red),
                _PostAction(icon: Icons.photo, label: 'Photo', color: Colors.green),
                _PostAction(icon: Icons.emoji_emotions, label: 'Feeling', color: Colors.orange),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PostAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _PostAction({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [Icon(icon, color: color), const SizedBox(width: 5), Text(label)],
    );
  }
}

// ===================== STORIES =====================
class StorySection extends StatelessWidget {
  const StorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        itemBuilder: (_, i) => Container(
          width: 90,
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage('https://picsum.photos/200/30$i'),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

// ===================== POST (STATEFUL) =====================
class PostCard extends StatefulWidget {
  final String userName;
  final String time;
  final String content;
  final String imageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.time,
    required this.content,
    required this.imageUrl,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool liked = false;
  int likeCount = 0;

  void toggleLike() {
    setState(() {
      liked = !liked;
      likeCount += liked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: const CircleAvatar(backgroundImage: NetworkImage('https://picsum.photos/40')),
            title: Text(widget.userName),
            subtitle: Text(widget.time),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(widget.content),
          ),
          const SizedBox(height: 8),
          Image.network(widget.imageUrl),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              TextButton.icon(
                onPressed: toggleLike,
                icon: Icon(Icons.thumb_up, color: liked ? Colors.blue : Colors.grey),
                label: Text('Like ($likeCount)'),
              ),
              TextButton.icon(
                onPressed: null,
                icon: Icon(Icons.comment_outlined),
                label: Text('Comment'),
              ),
              TextButton.icon(
                onPressed: null,
                icon: Icon(Icons.share_outlined),
                label: Text('Share'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}