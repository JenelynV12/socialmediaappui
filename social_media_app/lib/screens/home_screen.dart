import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/post.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const user = User(
      name: 'Ericka Villa',
      handle: 'ekang@',
      imageUrl: 'https://ci3.googleusercontent.com/mail-img-att/AGAZnRoM2eP7ye_KiA6ou1VZSwybf8n6OKabz6FpV-wUzrjbAmcqcP_pWVK-1ODEUuXk2RWEk-NvZJTPv0VYxYtnw47MwFvtZCo_btVCpUPdZCU_hfMT016IW7s-EDpD672g0SLElmnbJTkZ471OlDS4xqm4zbWU6x6qwAQ3hrhwH8oG13V8n3qEWcKOejpv_vOh8sYHQyrJzaZ9FQF5F9Vkur7KRLSgQyTI9I5LbUa1xqdFKhp5x_qJY0tX9oBQaF9W8AvLGJ-jzhCi4Q2yvfxTDw7j-41IJ-JRk-cD4YL_CBxCu54qJtQzKCAmENrvea9KyENBfvWdBwt0AwnquFnBvINA2gBz5WtaZMZEReCAMsAcJFJvMA9c1ALJ4FeqheiIHpxBQhVW-KztjX4qtuVM8u5VU1s0UIX4fT8NZSduOIfWtxqGK3RtFVqZO6iedYUwnvGQ8E3oF1R5nYaZwGc1eFvrSnEpjxx5Kvvq61gZjs2bMAqITZDqmrOklljYmmOSYFMe119Y4Tog3waFkZo_K4Ns5d6zBPlzwcZZF90o-G-P9_KR0178qEEgNxFPlU-2cJXXGbYUSZcVbm7hfRuq3Q2seehRj2ZMePcEgAtAZbD19XduKZv65e-mnwfVLs4cMNsv34_Hnyiue1iOOSI5TSLgI1ouiwH9yP4Etuqyq7Dodhp06jv4r6C97okHXxS_PpKXqgOyq0vtyM_XNYMrmxjIqtnuFv-LN0iFZu4mL5rjb18Pt7RgQZJIusia40Uncb3uM3DM5PyrnOs4HkNJWZ7DTqcGXx-7J_I3yfQJeI3aV9hwGTNe00z4lZAYnbjirZ2THwhHRL4-l6PaoDtzDJTxh_k_EckNjQpCWBrOXydeQBEDCSW56VufSQJelIc_Ldq0fOQGKTcZJk9p02BbdjMX5cf8cR6N_ikoMtcqs6nJFlE-kXoy_nkD9EaBuBv2xqpqGAaj8NS0QPi6QWtFlhz0ZF32htz_hqYckeWKEOyhjASgRFCP0-oYy9P0pUUT9V9K4sRM93lr4HEkoX_RdciTSxSPtxTSd4jD9a0vA-n9drk=s0-l75-ft',
    );

    const post = Post(
      user: user,
      imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80',
      caption: 'Was a one of woman who building the biggest finnce company in southeast africa',
      likes: 299,
      comments: 17,
    );

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            _buildStories(),
            _PostWidget(post: post),
            _buildTrendSection(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildHeaderIcon(Icons.notifications_none),
          const Row(
            children: [
              Icon(Icons.auto_awesome, size: 18, color: Colors.black54),
              SizedBox(width: 5),
              Text(
                'SOCIALITE',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2.0,
                ),
              ),
            ],
          ),
          _buildHeaderIcon(Icons.person_outline),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 22, color: Colors.black87),
    );
  }

  Widget _buildStories() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: 6,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: CircleAvatar(
                    radius: 32,
                    backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=story$index'),
                  ),
                ),
                if (index == 1 || index == 5)
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: const Icon(Icons.local_fire_department, color: Colors.orange, size: 16),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTrendSection() {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 25, 20, 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Trend', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('View All', style: TextStyle(color: Color(0xFFFE4D67), fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            itemCount: 3,
            itemBuilder: (context, index) {
              return Container(
                width: 140,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: NetworkImage('https://picsum.photos/400/200?random=trend$index'),
                    fit: BoxFit.cover,
                  ),
                ),
                alignment: Alignment.bottomLeft,
                padding: const EdgeInsets.all(10),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.3), shape: BoxShape.circle),
                  child: const Icon(Icons.local_fire_department, color: Colors.white, size: 16),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _PostWidget extends StatelessWidget {
  final Post post;
  const _PostWidget({required this.post});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundImage: NetworkImage(post.user.imageUrl),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(post.user.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  Text(post.user.handle, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                ],
              ),
              const Spacer(),
              const Icon(Icons.more_horiz, color: Colors.grey),
            ],
          ),
        ),
        Container(
          height: 250,
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            image: DecorationImage(
              image: NetworkImage(post.imageUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          child: Row(
            children: [
              const Icon(Icons.favorite, color: Color(0xFFFE4D67), size: 24),
              const SizedBox(width: 15),
              const Icon(Icons.chat_bubble_outline, color: Colors.grey, size: 22),
              const SizedBox(width: 15),
              const Icon(Icons.send_outlined, color: Colors.grey, size: 22),
              const Spacer(),
              Text('${post.likes} ', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              const Text('Likes', style: TextStyle(color: Colors.grey, fontSize: 12)),
              const Text('  •  ', style: TextStyle(color: Colors.grey)),
              Text('${post.comments} ', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              const Text('Comments', style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: '${post.user.handle} ', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                TextSpan(
                  text: post.caption,
                  style: const TextStyle(color: Colors.black87, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
