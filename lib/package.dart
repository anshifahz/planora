import 'package:flutter/material.dart';
import 'package:planora/api/loginapi.dart';
import 'package:planora/api/package.dart';
import 'package:planora/packagestore.dart'; 

class TouristPackageDetail extends StatefulWidget {
  @override
  _TouristPackageDetailState createState() => _TouristPackageDetailState();
}

class _TouristPackageDetailState extends State<TouristPackageDetail> {

  
  List<dynamic> packages=[];
  Future<void>getPackages() async {
    final data= await fetchPackages();
    setState(() {
      packages=data;
    });

}

@override
  void initState() {
    getPackages();
    // TODO: implement initState
    super.initState();
  }

 Future<DateTime?> _pickDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color.fromARGB(255, 169, 203, 219),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    return picked;
  }

  // List<TouristPackage> packages = [
    
  //   TouristPackage(
      
  //     title1: 'Paris ',
  //     image1: 'https://tse4.mm.bing.net/th/id/OIP.nhZhYH4m_DiXeJDm-oCoIwHaEK?cb=12&rs=1&pid=ImgDetMain&o=7&rm=3',
  //     description1: 'Explore the city of love',
  //     price1: 16299,
  //     accommodation1: '3-5 nights\' stay in Paris, often with breakfast included',
  //     sightseeing1: 'Eiffel Tower, Louvre Museum, Notre-Dame Cathedral, and Montmartre',
  //     transportation1: 'Airport transfers, metro passes, or private transportation',
  //   ),
   
    
  //   TouristPackage(
  //     title1: 'Taj Mahal Tour ',
  //     image1: 'https://i0.wp.com/landlopers.com/wp-content/uploads/2018/04/Taj-Mahal-India.jpg?fit=1854%2C1512&ssl=1',
  //     description1: 'Explore the eternal city',
  //     price1: 18299,
  //     accommodation1: '3 nights stay in Agra, often with breakfast included',
  //     sightseeing1: 'aj Mahal ,Red Fort ,Fatehpur Sikri ,Akbars Mausoleum ,Itmad-ud-Daulahs Tomb',
  //     transportation1: 'Airport transfers,Private car with driver for sightseeing,Optional: Train or bus tickets can be arranged,upon request',
  //   ),
  //      TouristPackage(
  //     title1: 'goa ',
  //     image1: 'https://tse1.mm.bing.net/th/id/OIP.4TQVKBd2XNTCScPADYbxcQHaEK?cb=12&rs=1&pid=ImgDetMain&o=7&rm=3',
  //     description1: 'Explore the eternal city',
  //     price1: 18299,
  //     accommodation1: ' 4 nights stay in a 3-star hotel or resort in North Goa or South Goa Options for beachfront or pool-side rooms Breakfast and dinner included',

  //     sightseeing1: 'Palolem Beach ,Baga Beach, Calangute Beach ,Dudhsagar Waterfalls, Fort Aguada,Basilica of Bom Jesus',

  //     transportation1: 'Airport transfers,Private car with driver for sightseeing,Optional: Train or bus tickets can be arranged,upon request',
  //      ),
  //      TouristPackage(
  //     title1: 'Lakshadweep ',
  //     image1: 'https://tse1.mm.bing.net/th/id/OIP.IiN-SX-ViYBjTUgOfzvKQAHaE-?cb=12&rs=1&pid=ImgDetMain&o=7&rm=3',
  //     description1: 'Explore the eternal city',
  //     price1: 35000,
  //     accommodation1: ' 4 nights stay in a resort or guesthouse on Agatti Island or Kavaratti Island, Options for beachfront or pool-side rooms,Meals included (breakfast, lunch, and dinner',


  //     sightseeing1: ' Agatti Island Beach,Kavaratti Island Beach, Bangaram Island Tour,Snorkeling and diving in the coral reefs,Water sports like kayaking, paddleboarding, and parasailing,Visit to the Lakshadweep Museum',


  //     transportation1: 'Flight from Kochi to Agatti Island,Inter-island transportation by boat or speedboat,Private transfers for sightseeing and activities',
  //      ),
  //      TouristPackage(
  //     title1: 'Switzerland',
  //     image1: 'https://s1.it.atcdn.net/wp-content/uploads/2015/11/shutterstock_279572969.jpg',
  //     description1: 'Explore the eternal city',
  //     price1: 150000,
  //     accommodation1: ' 7 nights stay in 4-star hotels in Zurich, Interlaken, and Geneva,Options for lakefront or mountain-view rooms, Breakfast included',



  //     sightseeing1: ' Lake Geneva (Lac Léman),Jungfraujoch (Top of Europe), Interlaken,Zurich Old Town,Geneva Old Town, Chillon Castle, Bern Old Town',



  //     transportation1: 'Airport transfers,Private car with driver for sightseeing, Swiss Travel Pass for public transportation (optional)',

  //      ),
  // ];

 
 @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(backgroundColor: const Color.fromARGB(255, 203, 222, 231),
      title: const Text('Tourist Package Detail',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
    ),
    body: Container(decoration:BoxDecoration(image: DecorationImage(image: NetworkImage('https://images.rawpixel.com/image_800/cHJpdmF0ZS9sci9pbWFnZXMvd2Vic2l0ZS8yMDIyLTA2L3YxMTY2LWJhY2tncm91bmQtMTFkLXguanBn.jpg'),fit: BoxFit.cover),),
      child: SingleChildScrollView(
        child: Column(
          children: packages.map((package) {
            return Card(color:const Color.fromARGB(255, 241, 234, 234) ,
              margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    '$baseUrl${package['image']}',
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(
                      package['place'],
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Text(package['food']),
                  ),
                  ListTile(
                    title: const Text('Price'),
                    subtitle: Text('₹${package['Price']}'),
                  ),
                  ListTile(
                    title: const Text('Accommodation'),
                    subtitle: Text(package['accomadation']),
                  ),
                  // ListTile(
                  //   title: const Text('Sightseeing'),
                  //   subtitle: Text(package.sightseeing1),
                  // ),
                  // ListTile(
                  //   title: const Text('Transportation'),
                  //   subtitle: Text(package.transportation1),
                  // ),
                   const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.center,
                        child: ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color.fromARGB(255, 178, 204, 226),
  ),
  onPressed: () {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Booking Confirmation'),
          content: Text('Are you sure you want to book ${TouristPackage}?'),
          actions: [TextButton(
  onPressed: () async {
    // 1️⃣ Pick the date
    final pickedDate = await _pickDate(context);
    if (pickedDate == null) return; 

 
    final dateString = pickedDate.toIso8601String().split('T')[0];


    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            'Confirm Booking',
            textAlign: TextAlign.center,
          ),
          content: Text(
            'Do you want to book for $dateString?',
            textAlign: TextAlign.center,
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); 
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                
                postconfirm(context, package['id'], dateString);
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );
  },
  child: const Text('Book Now'),
),

          ],
        );
      },
    );
  },
  child: const Text('Book Now'),
),

                        ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    ),
  );
}
}