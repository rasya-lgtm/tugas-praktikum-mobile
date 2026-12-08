import 'package:flutter/material.dart';
import 'package:tugas6_detail_grid/detail_homePage.dart';
import 'package:tugas6_detail_grid/main.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          foregroundColor: Colors.black,
          leading: Icon(Icons.explore),
          title: Text("Explore Wisata", style: TextStyle(fontWeight: .bold)),
          bottom: TabBar(
            labelColor: Colors.black,
            unselectedLabelColor: Colors.black38,
            indicatorColor: Colors.black,
            tabs: [
              Tab(icon: Icon(Icons.grid_on), text: 'Grid View'),
              Tab(icon: Icon(Icons.list), text: 'List View'),
            ],
          ),
        ),
        body: TabBarView(children: [gridView(), listView()]),
      ),
    );
  }
}

// Tampilan Grid
Widget gridView() {
  return GridView.builder(
    padding: EdgeInsets.all(20),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 20,
      crossAxisSpacing: 10,
    ),
    itemCount: dataWisata.length,
    itemBuilder: (context, index) {
      final item = dataWisata[index];
      return Card(
        elevation: 2,
        clipBehavior: .antiAlias,
        shape: RoundedRectangleBorder(borderRadius: .circular(10)),
        child: InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailHomepage(wisata: item),
            ),
          ),
          child: Stack(
            fit: .expand,
            children: [
              Image.network(item['gambar']!, fit: .cover),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        item['nama']!,
                        style: TextStyle(color: Colors.white, fontWeight: .bold),
                      ),
                      Text(
                        item['lokasi']!,
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

// tampilan listView
Widget listView() {
  return ListView.builder(
    padding: EdgeInsets.all(20),
    itemCount: dataWisata.length,
    itemBuilder: (context, index) {
      final item = dataWisata[index];
      return Card(
        margin: EdgeInsets.only(bottom: 20),
        elevation: 2,
        clipBehavior: .antiAlias,
        shape: RoundedRectangleBorder(borderRadius: .circular(10)),
        child: InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailHomepage(wisata: item),
            ),
          ),
          child: Stack(
            children: [
              Image.network(
                item['gambar']!,
                fit: .cover,
                height: 200,
                width: double.infinity,
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        item['nama']!,
                        style: TextStyle(color: Colors.white, fontWeight: .bold),
                      ),
                      Text(
                        item['lokasi']!,
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
