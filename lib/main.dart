import 'package:flutter/material.dart';


// จุดเริ่มต้นของโปรแกรม Flutter
void main() {
  runApp(const MyApp());
}


// คลาสหลักของแอปพลิเคชัน
class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,


      // กำหนดชื่อแอป
      title: 'My Social Profile',


      // กำหนดธีมสีของแอป
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),


      // กำหนดหน้าแรกของแอป
      home: const HomePage(),
    );
  }
}


// หน้าหลักของแอปพลิเคชัน
class HomePage extends StatelessWidget {
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(


      // -------------------------------
      // 1. ส่วน AppBar ด้านบน
      // -------------------------------
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,


        // ชื่อบัญชีผู้ใช้
        title: const Text(
          '1wnrxv._',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),


        // ไอคอนเมนูด้านขวาบน
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.menu,
              color: Colors.black,
            ),
          ),
        ],
      ),


      // ใช้ SingleChildScrollView เพื่อให้เลื่อนหน้าจอได้
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            // -------------------------------
            // 2. ส่วนรูปโปรไฟล์และสถิติ
            // -------------------------------
            Padding(
              padding: const EdgeInsets.all(12),


              child: Row(
                children: [


                  // รูปโปรไฟล์จากอินเทอร์เน็ต
                  const CircleAvatar(
                    radius: 38,
                    backgroundImage:
                    NetworkImage('http://e-sis.e-tech.ac.th/etech/Moduls/studentPhotos/photo/2569/6931823190078.jpg'),
                  ),


                  const SizedBox(width: 25),


                  // แสดงจำนวนโพสต์ ผู้ติดตาม และกำลังติดตาม
                  Expanded(
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceAround,
                      children: [


                        // จำนวนโพสต์
                        const Column(
                          children: [
                            Text(
                              '3',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text('โพสต์'),
                          ],
                        ),


                        // จำนวนผู้ติดตาม
                        const Column(
                          children: [
                            Text(
                              '∞',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text('ผู้ติดตาม'),
                          ],
                        ),


                        // จำนวนกำลังติดตาม
                        const Column(
                          children: [
                            Text(
                              '1',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text('กำลังติดตาม'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),


            // -------------------------------
            // 3. ส่วนชื่อและคำอธิบายโปรไฟล์
            // -------------------------------
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 5,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [


                  // ชื่อนักศึกษา
                  Text(
                    'w1nn3r',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),


                  SizedBox(height: 5),


                  // คำอธิบายหรือแคปชัน
                  Text(
                    'U know my name',
                    style: TextStyle(fontSize: 13),
                  ),


                  Text(
                    '⚡️',
                    style: TextStyle(fontSize: 13),
                  ),


                  Text(
                    '2008',
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),


            const SizedBox(height: 12),


            // -------------------------------
            // 4. ส่วนปุ่มติดตามและปุ่มข้อความ
            // -------------------------------
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
              ),
              child: Row(
                children: [


                  // ปุ่มติดตามแบบทึบ
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // ทำงานเมื่อกดปุ่มติดตาม
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text('ติดตาม'),
                    ),
                  ),


                  const SizedBox(width: 8),


                  // ปุ่มข้อความแบบมีเส้นขอบ
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        // ทำงานเมื่อกดปุ่มข้อความ
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        side: const BorderSide(
                          color: Colors.grey,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text('ข้อความ'),
                    ),
                  ),
                ],
              ),
            ),


            const SizedBox(height: 12),


            // -------------------------------
            // 5. ส่วน Tab Bar ไอคอนด้านบนรูปภาพ
            // -------------------------------
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [


                // ไอคอนรูปตาราง
                Icon(
                  Icons.grid_on,
                  size: 25,
                  color: Colors.black,
                ),


                // ไอคอนรูปโปรไฟล์
                Icon(
                  Icons.person_outline,
                  size: 25,
                  color: Colors.grey,
                ),
              ],
            ),


            const SizedBox(height: 10),


            // -------------------------------
            // 6. ส่วนแสดงรูปภาพ 3 ภาพ
            // ใช้รูปภาพจากอินเทอร์เน็ต
            // -------------------------------
            Row(
              children: [


                // รูปภาพที่ 1
                Expanded(
                  child: Image.network(
                    'https://th-images.th-hellomagazine.com/wp-content/uploads/2021/10/28114948/4183289-1024x683.jpg',
                    height: 150,
                    fit: BoxFit.cover,


                    // แสดงไอคอนเมื่อโหลดรูปไม่สำเร็จ
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 150,
                        child: Icon(Icons.broken_image),
                      );
                    },
                  ),
                ),


                // รูปภาพที่ 2
                Expanded(
                  child: Image.network(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRa5XFiANIjPuUVvPFoEv6k7bF3E-Qdtu-w-lJjTQNZxQ&s=10',
                    height: 150,
                    fit: BoxFit.cover,


                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 150,
                        child: Icon(Icons.broken_image),
                      );
                    },
                  ),
                ),


                // รูปภาพที่ 3
                Expanded(
                  child: Image.network(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSXY0O1qDRt3k5PFeJWiZkN4Sx8TQXuaShx3tGv-J_qyA&s=10',
                    height: 150,
                    fit: BoxFit.cover,


                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 150,
                        child: Icon(Icons.broken_image),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}