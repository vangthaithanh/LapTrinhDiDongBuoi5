import 'package:flutter/material.dart';

class bai4 extends StatefulWidget {
  const bai4({super.key});

  @override
  State<bai4> createState() => _Bai4State();
}

class _Bai4State extends State<bai4> {
  final List<Map<String, dynamic>> products = [
    {'name': 'Điện thoại 01', 'price': 1200.0, 'image': 'anh/iPhone-17.jpg',},
    {'name': 'Điện thoại 02', 'price': 1700.0, 'image': 'anh/iPhone-17.jpg',},
    {'name': 'Điện thoại 03', 'price': 2000.0, 'image': 'anh/iPhone-17.jpg',},
    {'name': 'Điện thoại 04', 'price': 662.2, 'image': 'anh/iPhone-17.jpg',},
  ];

  final List<Map<String, dynamic>> cart = [];

  int currentPage = 0; // 0: intro, 1: store, 2: cart

  @override
  Widget build(BuildContext context) {
    if (currentPage == 0) {
      return _buildIntroPage();
    } else if (currentPage == 1) {
      return _buildStorePage();
    } else {
      return _buildCartPage();
    }
  }

  Widget _buildIntroPage() {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF3FF),
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF2F80ED), width: 2,),
                  ),
                  child: const Icon(
                    Icons.storefront_outlined, size: 56, color: Color(0xFF2F80ED),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Cửa hàng điện thoại',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.black87,),
                ),
                const SizedBox(height: 12),
                const Text(
                  '140 Lê Trọng Tấn, Tân Phú, TP.Hồ Chí Minh',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey,),
                ),
                const SizedBox(height: 28),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      currentPage = 1;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade100,
                    foregroundColor: Colors.black87,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(18),
                    elevation: 0,
                  ),
                  child: const Icon(Icons.arrow_forward),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStorePage() {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFC107),
        title: const Text(
          'Cửa hàng điện thoại',
          style: TextStyle(color: Colors.black87),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                currentPage = 2;
              });
            },
            icon: const Icon(Icons.shopping_cart),
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: Column(
        children: [
          const SizedBox(height: 10),
          const Text(
            'Chọn sản phẩm bạn muốn sử dụng',
            style: TextStyle(fontSize: 14, color: Colors.black87,),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) {
                  final item = products[index];
                  return _buildProductCard(item);
                },
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 20),
            child: Text(
              'Sản phẩm được lựa chọn nhiều nhất',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700,),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartPage() {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFC107),
        leading: IconButton(
          onPressed: () {
            setState(() {
              currentPage = 1;
            });
          },
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
        ),
        title: const Text(
          'Giỏ hàng của bạn',
          style: TextStyle(color: Colors.black87),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          const Text(
            'Giỏ hàng của bạn',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: cart.isEmpty ? _buildEmptyCart() : _buildCartList(),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: ElevatedButton(
              onPressed: _handleCheckout,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE0FFFF),
                foregroundColor: Colors.teal,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: const Text('Thanh toán'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xFF42A5F5),
            ),
            accountName: const Text('Võ Văn Vinh'),
            accountEmail: const Text('vinhvv@tdtu.edu.vn'),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.store_mall_directory_outlined, size: 36, color: Color(0xFF42A5F5),),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.store),
            title: const Text('Cửa hàng'),
            onTap: () {
              Navigator.pop(context);
              setState(() {
                currentPage = 1;
              });
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text('Giỏ hàng'),
            onTap: () {
              Navigator.pop(context);
              setState(() {
                currentPage = 2;
              });
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Thoát'),
            onTap: () {
              Navigator.pop(context);
              setState(() {
                currentPage = 0;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.asset(
              item['image'],
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade200,
                  child: const Center(
                    child: Icon(Icons.phone_android, size: 50),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 2),
            child: Text(
              item['name'],
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              'điện thoại mới của hãng Samsung và\ncũng rất đẹp mắt',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${item['price']} \$',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.brown,
                    ),
                  ),
                ),
                FloatingActionButton.small(
                  heroTag: item['name'],
                  backgroundColor: Colors.tealAccent.shade400,
                  elevation: 0,
                  onPressed: () {
                    _confirmAddToCart(item);
                  },
                  child: const Icon(Icons.add, color: Colors.black),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: cart.length,
      itemBuilder: (context, index) {
        final item = cart[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${item['name']}\n${item['price']} \$',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
              IconButton(
                onPressed: () {
                  _confirmDeleteItem(index);
                },
                icon: const Icon(Icons.delete, size: 18),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyCart() {
    return const Center(
      child: Text(
        'Bạn chưa có sản phẩm nào vào giỏ hàng!!!',
        style: TextStyle(
          fontSize: 13,
          color: Colors.black54,
        ),
      ),
    );
  }

  void _confirmAddToCart(Map<String, dynamic> item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Xác nhận'),
          content: Text('Bạn vừa thêm sản phẩm ${item['name']} vào giỏ hàng'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Không'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  cart.add(Map<String, dynamic>.from(item));
                });
                Navigator.pop(context);
              },
              child: const Text('Đồng ý'),
            ),
          ],
        );
      },
    );
  }

  void _confirmDeleteItem(int index) {
    final item = cart[index];
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Xác nhận'),
          content: Text(
            'Bạn muốn loại sản phẩm này ra khỏi giỏ hàng là ${item['name']} ?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Không'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  cart.removeAt(index);
                });
                Navigator.pop(context);
              },
              child: const Text('Đồng ý'),
            ),
          ],
        );
      },
    );
  }

  void _handleCheckout() {
    if (cart.isEmpty) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Thông báo'),
            content: const Text('Bạn chưa có sản phẩm nào vào giỏ hàng!!!'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Đóng'),
              ),
            ],
          );
        },
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Thanh toán'),
          content: const Text('Bạn đã thanh toán xong giỏ hàng'),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  cart.clear();
                });
                Navigator.pop(context);
              },
              child: const Text('Đóng'),
            ),
          ],
        );
      },
    );
  }
}