import 'package:flutter/material.dart';


void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(
    home: SplashScreen(),
    debugShowCheckedModeBanner: false,
  );
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;


    if (mounted) {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) =>   const LaylahonDishApp()
          ));
    }
      }

  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: CircularProgressIndicator()));
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  String _errorMessage = '';

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    if (username.isEmpty) {
      setState(() => _errorMessage = '⚠️ Foydalanuvchi nomi kerak!');
      return;
    }
    if (password.length < 4) {
      setState(() => _errorMessage = '⚠️ Parol 4+ belgidan iborat bo‘lsin!');
      return;
    }



    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LaylahonDishApp()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ro'yxatdan o'tish")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(
                labelText: "Foydalanuvchi nomi",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Parol",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _register, child: const Text("Ro'yxatdan o'tish")),
            if (_errorMessage.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(_errorMessage, style: const TextStyle(color: Colors.red, fontSize: 14)),
              ),
          ],
        ),
      ),
    );
  }
}

class Dish {
  final String imageUrl;
  final String name;
  final String price;

  Dish({required this.imageUrl, required this.name, required this.price});
}

class LaylahonDishApp extends StatefulWidget {
  const LaylahonDishApp({super.key});

  @override
  State<LaylahonDishApp> createState() => _LaylahonDishAppState();
}

class _LaylahonDishAppState extends State<LaylahonDishApp> {
  final _dishes = [
    Dish(
      imageUrl:
      'https://www.prom.uz/_ipx/f_webp/https://devel.prom.uz/upload/reduced/product_logos/ff/dc/ffdcf9ec8702fccf5bce8c1e598f5902.jpg',
      name: 'Taroq eshik',
      price: 'Donasi 150000 so\'m\nKami 130000 so\'m',
    ),
    Dish(
      imageUrl:
      'https://i.pinimg.com/originals/ce/bd/56/cebd5650371bb5cd7699af32253f7e2f.png',
      name: 'Rasulov',
      price: 'Kvadrati 80000 so\'m\nKami 77000 so\'m',
    ),


    Dish(
      imageUrl:
      'https://yurkas.by/upload/resize_cache/iblock/c4e/866_866_0/mez6092x7evk9ga4a2zdlp3n6pj9b9sh.jpg',
      name: 'Rasulov qosh',
      price: 'Kvadrati 80000 so\'m\nKami 77000 so\'m',
    ),



    Dish(
      imageUrl:
      'https://avatars.mds.yandex.net/i?id=cd08e242831212f75b6c23bf8ea4a0308a63f852-16499754-images-thumbs&n=13',
      name: 'Korshapalak',
      price: 'Kvadrati 80000 so\'m\nKami 77000 so\'m',
    ),



    Dish(
      imageUrl:
      'https://avatars.mds.yandex.net/i?id=71f5c0f27be905c8fedbb467638c7100ce58fd6f-6824648-images-thumbs&n=13',
      name: 'Oq shatlanka',
      price: 'Kvadrati 180000 so\'m\nKami 177000 so\'m',
    ),


    Dish(
      imageUrl:
      'https://avatars.mds.yandex.net/i?id=0217fa95bad7f526d497e1f5b105f9b678f4a17a-10877308-images-thumbs&n=13',
      name: 'Hayteklar ',
      price: 'Kvadrati 80000 so\'m\nKami 77000 so\'m',
    ),


    Dish(
      imageUrl:
      'https://frankfurt.apollo.olxcdn.com/v1/files/2xjdhsibyw2r1-UZ/image',
      name: 'Shatlanka onnakli ',
      price: 'Kvadrati 180000 so\'m\nKami 177000 so\'m',
    ),



    Dish(
      imageUrl:
      'https://frankfurt.apollo.olxcdn.com/v1/files/qyqdf2fn0vuh2-UZ/image',
      name: 'Shatlanka jigarang',
      price: 'Kvadrati 180000 so\'m\nKami 177000 so\'m',
    ),



    Dish(
      imageUrl:
      'https://frankfurt.apollo.olxcdn.com/v1/files/81t5mik489ql2-UZ/image',
      name: 'Zamonaviy haytek',
      price: 'Kvadrati 80000 so\'m\nKami 77000 so\'m',
    ),
  ];

  String _searchText = '';

  @override
  Widget build(BuildContext context) {
    final filteredDishes = _dishes
        .where((dish) => dish.name.toLowerCase().contains(_searchText.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Elyorjon Eshiklari'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {

              if (mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const RegisterScreen()),
                );
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Eshik nomini yozing...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onChanged: (value) => setState(() => _searchText = value),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredDishes.length,
              itemBuilder: (context, index) {
                final dish = filteredDishes[index];
                return DishCard(
                  key: ValueKey(dish.name),
                  imageUrl: dish.imageUrl,
                  name: dish.name,
                  price: dish.price,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DishCard extends StatefulWidget {
  final String imageUrl;
  final String name;
  final String price;

  const DishCard({super.key, required this.imageUrl, required this.name, required this.price});

  @override
  State<DishCard> createState() => _DishCardState();
}

class _DishCardState extends State<DishCard> {
  bool _isLiked = false;
  final List<String> _comments = [];
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _addComment() {
    final comment = _commentController.text.trim();
    if (comment.isNotEmpty) {
      setState(() {
        _comments.add(comment);
        _commentController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(15),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const SizedBox(height: 200, child: Center(child: CircularProgressIndicator()));
              },
              errorBuilder: (context, error, stackTrace) => Container(
                height: 200,
                color: Colors.grey[300],
                child: const Center(child: Text('Rasm yuklanmadi')),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(
                  icon: Icon(_isLiked ? Icons.favorite : Icons.favorite_border, color: _isLiked ? Colors.red : Colors.grey),
                  onPressed: () => setState(() => _isLiked = !_isLiked),
                ),
              ],
            ),
            Text(widget.price, style: TextStyle(fontSize: 16, color: Colors.grey[700])),
            const SizedBox(height: 10),
            TextField(
              controller: _commentController,
              decoration: InputDecoration(
                hintText: 'Komment yozing...',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(icon: const Icon(Icons.send), onPressed: _addComment),
              ),
            ),
            if (_comments.isNotEmpty) ...[
              const SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _comments.map((comment) => Text('• $comment')).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}