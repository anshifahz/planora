import 'package:flutter/material.dart';
import 'package:planora/cslogin.dart';
import 'package:planora/csregister.dart';
import 'package:planora/hotelview.dart';

class Pages extends StatefulWidget {
  const Pages({super.key});

  @override
  State<Pages> createState() => _PagesState();
}

class _PagesState extends State<Pages> {
  final List<String> imageUrls = [
  'https://tse3.mm.bing.net/th/id/OIP._XuZby4A43FdQhGGOy_avwHaEK?cb=12&rs=1&pid=ImgDetMain&o=7&rm=3',
  'https://cache.marriott.com/content/dam/marriott-renditions/STFCT/stfct-guestroom-0043-hor-clsc.jpg?output-quality=70&interpolation=progressive-bilinear&downsize=1215px:*',
  'https://www.bing.com/th/id/OIP.FtudhIBH-HYhxMpS4TU-sAHaE8?w=272&h=211&c=8&rs=1&qlt=90&o=6&cb=12&pid=3.1&rm=2',
  'https://www.bing.com/th/id/OIP.3qF--5cs4zqKvAkD2qZc_AHaE8?w=289&h=211&c=8&rs=1&qlt=90&o=6&cb=12&pid=3.1&rm=2',
];
final List<String>title=[
  'asa Ransom House Clarence',
  'CenterWay Hotel Tonawanda ',
   'Boluevard In ',
    
    'Blue Fall Motel ',


];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color.fromARGB(255, 20, 20, 20),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              SizedBox(height: 15),
              Card(
                color: const Color.fromARGB(255, 8, 19, 68),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 4,
                clipBehavior: Clip.antiAlias,
                child: SizedBox(
                  height: 250,
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 7),
                        const Text(
                          'Unlocked your Member Discounts',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'You could save even more on thousands of select hotels and package right now.',
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(height: 50),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                fixedSize: Size(98, 30),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Login(),
                                  ),
                                );
                              },
                              child: const Text(
                                'sign in',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 242, 242, 243),
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const RegisterScreen(),
                                  ),
                                );
                              },
                              child: const Text(
                                'create account',
                                style: TextStyle(color: Colors.blueAccent),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 4,
                clipBehavior: Clip.antiAlias,
                child: SizedBox(
                  height: 400, // Total height of the card
                  width: double.infinity,
                  child: Column(
                    children: [
                      
                      Expanded(
                        flex: 1,
                        child: Container(
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(
                                'https://th.bing.com/th/id/OIP.XxNvOoet6Lmh8RNy2NrdfAHaEo?w=214&h=150&c=6&o=7&cb=12&pid=1.7&rm=3',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),

                
                      Expanded(
                        flex: 1,
                        child: Container(
                          color: const Color.fromARGB(255, 240, 240, 240),
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal:12,
                            vertical: 10,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Title(
                                color: Colors.black,
                                child: Text(
                                  'Holiday travel sale',
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const Text(
                                'Exclusive Offer',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(height: 5),
                              const Text(
                                'Enjoy special moment with your loved ones and save 20% or more on select hpytel and packages',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 10),
                              Align(
                                alignment: Alignment.bottomLeft,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue,
                                  ),
                                  onPressed: () {},
                                  child: const Text(
                                    'explore details',
                                    style: TextStyle(
                                      color: Color.fromARGB(255, 230, 232, 235),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              






SizedBox(height: 20,),

Text('Recommended stay for you in clarence',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 16),),
Text('Based on your most recently viewed property',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,)),




Column(
  children: [
    SizedBox(
      height: 420,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: List.generate(4, (index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              color: const Color.fromARGB(255, 8, 19, 68),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 4,
              clipBehavior: Clip.antiAlias,
              child: SizedBox(
                width: 270,
                child: Column(
                  children: [
                    Container(
                      height: 230,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(imageUrls[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      color: const Color.fromARGB(255, 240, 240, 240),
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title[index], // ✅ fixed here
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Exclusive Offer',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'Enjoy special moments and save 20% or more on select hotel packages.',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                            ),
                            onPressed: () { Navigator.push(context,MaterialPageRoute(builder: (context)=>Login(),));},
                            child: const Text(
                              'Explore details',
                              style: TextStyle(
                                color: Color.fromARGB(255, 230, 232, 235),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    ),
  ],
)
            ]
          )
          )
          )
          );
  }
}