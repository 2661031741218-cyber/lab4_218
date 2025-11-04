// lib/screens/friend_screen.dart
import 'package:flutter/material.dart';
import '../models/friend.dart';

class FriendScreen extends StatelessWidget {
  FriendScreen({super.key});

  // สร้างข้อมูลเพื่อน 4 คน
  final List<Friend> friends = [
    Friend(
      fullName: "Phisitphong Khansamree",
      nickname: "Phisit",
      age: 20,
      birthplace: "Bangkok",
      favoriteFood: "Sushi",
      imageUrl: "https://i.pravatar.cc/150?img=1",
    ),
    Friend(
      fullName: "Nattapong Wongsa",
      nickname: "Natt",
      age: 21,
      birthplace: "Chiang Mai",
      favoriteFood: "Pad Thai",
      imageUrl: "https://i.pravatar.cc/150?img=2",
    ),
    Friend(
      fullName: "Kanya Srisuk",
      nickname: "Kanya",
      age: 19,
      birthplace: "Khon Kaen",
      favoriteFood: "Green Curry",
      imageUrl: "https://i.pravatar.cc/150?img=3",
    ),
    Friend(
      fullName: "Somchai Jaiyen",
      nickname: "Som",
      age: 22,
      birthplace: "Phuket",
      favoriteFood: "Tom Yum",
      imageUrl: "https://i.pravatar.cc/150?img=4",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Friends List'),
      ),
      body: ListView.builder(
        itemCount: friends.length,
        itemBuilder: (context, index) {
          final friend = friends[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                  vertical: 10, horizontal: 16),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Full Name: ${friend.fullName}"),
                  Text("Nickname: ${friend.nickname}"),
                  Text("Age: ${friend.age}"),
                  Text("Birthplace: ${friend.birthplace}"),
                  Text("Favorite Food: ${friend.favoriteFood}"),
                ],
              ),
              trailing: CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(friend.imageUrl),
              ),
            ),
          );
        },
      ),
    );
  }
}
