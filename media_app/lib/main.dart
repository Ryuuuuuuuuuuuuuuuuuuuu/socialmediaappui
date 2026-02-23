import 'package:flutter/material.dart';
import 'user.dart';

void main() {
  runApp(const FacebookClone());
}


/// DARK MODE CONTROLLER
class FacebookClone extends StatefulWidget {
  const FacebookClone({super.key});

  @override
  State<FacebookClone> createState() =>
      _FacebookCloneState();
}

class _FacebookCloneState
    extends State<FacebookClone> {

  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode:
      darkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: HomeScreen(
        toggleTheme: () {
          setState(() {
            darkMode = !darkMode;
          });
        },
      ),
    );
  }
}

///User list and profile

final List<User> users = [
  User(
      name: "Russel poul",
      profileImage:
      "https://randomuser.me/api/portraits/men/11.jpg",
      verified: true),
  User(
      name: "Maria Cruz",
      profileImage:
      "https://randomuser.me/api/portraits/women/65.jpg"),
  User(
      name: "Alex Santos",
      profileImage:
      "https://randomuser.me/api/portraits/men/32.jpg"),
  User(
      name: "Angela Reyes",
      profileImage:
      "https://randomuser.me/api/portraits/women/44.jpg",
      verified: true),
];

///here your home screen you see the dark mode, friend request, Newfeeds
class HomeScreen extends StatelessWidget {
  final VoidCallback toggleTheme;

  const HomeScreen(
      {super.key, required this.toggleTheme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "ConnectHub",
          style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold),
        ),
        actions: [

          IconButton(
              icon: const Icon(Icons.person_add),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                      const FriendRequestPage()),
                );
              }),

          IconButton(
              icon: const Icon(Icons.dark_mode),
              onPressed: toggleTheme),
        ],
      ),

      body: ListView(
        children: [

          const CreatePost(),
          StorySection(users: users),

          PostCard(
            user: users[0],
            caption: "nature",
            image: "https://images.unsplash.com/photo-1501785888041-af3ef285b470",
          ),

          PostCard(
            user: users[1],
            caption: "Beach vacation 🌴",
            image: "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
          ),

          PostCard(
            user: users[2],
            caption: "POV: nong sinabi niya hindi niya nako lab",
            image: "https://images.unsplash.com/photo-1492724441997-5dc865305da7",
          ),
        ],
      ),
    );
  }
}

/// here the part of your post message  didn't totally
/// didn't totally post

class CreatePost extends StatelessWidget {
  const CreatePost({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      margin: EdgeInsets.all(8),
      child: ListTile(
        leading: CircleAvatar(),
        title:
        Text("What's on your mind?"),
      ),
    );
  }
}


/// story and name and under of picture
class StorySection extends StatelessWidget {
  final List<User> users;
  const StorySection(
      {super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: users.length,
        itemBuilder: (context, i) {
          final user = users[i];

          return Container(
            width: 110,
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(15),
              image: DecorationImage(
                image: NetworkImage(
                    user.profileImage),
                fit: BoxFit.cover,
              ),
            ),
            alignment:
            Alignment.bottomLeft,
            padding:
            const EdgeInsets.all(8),
            child: Text(
              user.name,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight:
                  FontWeight.bold),
            ),
          );
        },
      ),
    );
  }
}

///here the user, caption, image for post
class PostCard extends StatelessWidget {
  final User user;
  final String caption;
  final String image;

  const PostCard({
    super.key,
    required this.user,
    required this.caption,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          ListTile(
            leading: CircleAvatar(
              backgroundImage:
              NetworkImage(
                  user.profileImage),
            ),
            title: Row(
              children: [
                Text(user.name),
                if (user.verified)
                  const Icon(
                    Icons.verified,
                    color: Colors.blue,
                    size: 18,
                  )
              ],
            ),
            subtitle:
            const Text("2 hrs ago"),
          ),

          Padding(
            padding:
            const EdgeInsets.all(10),
            child: Text(caption),
          ),

          Image.network(image),

          const Divider(),

          const ReactionBar(),

          const Divider(),

          const CommentSection(),
        ],
      ),
    );
  }
}


/// dito naman po yung mga reaction pero hindi po siya pwede iclick
class ReactionBar extends StatelessWidget {
  const ReactionBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment:
      MainAxisAlignment.spaceAround,
      children: [
        Text("👍"),
        Text("❤️"),
        Text("😂"),
        Text("😮"),
        Icon(Icons.share_outlined),
      ],
    );
  }
}

///here naman po yung part ng mga comment sa picture
class CommentSection extends StatelessWidget {
  const CommentSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      const EdgeInsets.all(8),
      child: Column(
        children: const [

          ListTile(
            leading: CircleAvatar(),
            title: Text("Maria Cruz"),
            subtitle:
            Text("Arayy mo!!"),
          ),

          ListTile(
            leading: CircleAvatar(),
            title: Text("Alex Santos"),
            subtitle:
            Text("pakak sapol"),
          ),

          TextField(
            decoration:
            InputDecoration(
              hintText:
              "Write a comment...",
              border:
              OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }
}

/// dito naman po yung mga friend request sa left side ng app if you click
/// this automatic open another page for friend request page and you see the name that person
class FriendRequestPage
    extends StatelessWidget {
  const FriendRequestPage(
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title:
          const Text("Friend Requests")),
      body: ListView(
        children: const [
          FriendTile(name: "Angela Reyes"),
          FriendTile(name: "Mark Anthony"),
        ],
      ),
    );
  }
}
///here the control for friend_request confirm and delete
class FriendTile extends StatelessWidget {
  final String name;

  const FriendTile(
      {super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading:
      const CircleAvatar(),
      title: Text(name),
      subtitle: const Text(
          "Sent you a request"),
      trailing: Row(
        mainAxisSize:
        MainAxisSize.min,
        children: [
          ElevatedButton(
              onPressed: () {},
              child:
              const Text("Confirm")),
          const SizedBox(width: 5),
          OutlinedButton(
              onPressed: () {},
              child:
              const Text("Delete")),
        ],
      ),
    );
  }
}
