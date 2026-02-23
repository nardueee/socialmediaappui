import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ✅ List of users for stories
  final List<Map<String, String>> users = [
    {"name": "Your Story", "image": "assets/4.jpg"},
    {"name": "Chris", "image": "assets/1.jpg"},
    {"name": "Carlo", "image": "assets/2.jpg"},
    {"name": "Maritoni", "image": "assets/3.jpg"},
  ];

  // ✅ List of data for posts
  final List<Map<String, String>> posts = [
    {
      "username": "Chris",
      "userImage": "assets/1.jpg",
      "postImage": "assets/1.jpg",
      "caption": "Exploring the beautiful mountains. What a view! #adventure #nature"
    },
    {
      "username": "Maritoni",
      "userImage": "assets/3.jpg",
      "postImage": "assets/3.jpg",
      "caption": "A perfect day at the beach. ☀️ #summer #ocean"
    },
    {
      "username": "Carlo",
      "userImage": "assets/2.jpg",
      "postImage": "assets/2.jpg",
      "caption": "City lights and late night vibes. #citylife"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.add_box_outlined),
          onPressed: () {},
        ),
        title: const Text(
          '𝗦𝗼𝗿𝗰𝗲𝗿𝗲𝗿𝗕𝗼𝗼𝗸',
          style: TextStyle(fontSize: 28.0),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // 🔥 STORIES SECTION
          Container(
            height: 130,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.black12, width: 1),
              ),
            ),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    children: [
                      Container(
                        width: 75,
                        height: 75,
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              Colors.purple,
                              Colors.red,
                              Colors.orange,
                            ],
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 35,
                          backgroundImage: AssetImage(user["image"]!),
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: 75,
                        child: Text(
                          user["name"]!,
                          style: const TextStyle(fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // 📰 POSTS SECTION - REPLACED WITH A LISTVIEW
          Expanded(
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- Post Header ---
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundImage: AssetImage(post["userImage"]!),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            post["username"]!,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const Spacer(),
                          const Icon(Icons.more_horiz),
                        ],
                      ),
                    ),

                    // --- Post Image ---
                    Image.asset(
                      post["postImage"]!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),

                    // --- Action Buttons ---
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                      child: Row(
                        children: [
                          IconButton(
                              icon: Icon(Icons.favorite_border),
                              onPressed: null),
                          IconButton(
                              icon: Icon(Icons.chat_bubble_outline),
                              onPressed: null),
                          IconButton(
                              icon: Icon(Icons.send_outlined),
                              onPressed: null),
                          Spacer(),
                          IconButton(
                              icon: Icon(Icons.bookmark_border),
                              onPressed: null),
                        ],
                      ),
                    ),

                    // --- Likes and Caption ---
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '1,234 likes',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          RichText(
                            text: TextSpan(
                              style: DefaultTextStyle.of(context).style,
                              children: [
                                TextSpan(
                                  text: '${post["username"]} ',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                TextSpan(text: post["caption"]),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20), // Space after each post
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
