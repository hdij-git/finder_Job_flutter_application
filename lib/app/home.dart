// import 'package:finder_job/app/pages/profile/profile.dart';
// import 'package:finder_job/app/pages/profile/profile.dart';
// import 'package:finder_job/app/settings.dart';
import 'package:flutter/material.dart';
import 'package:finder_job/constant/constant.dart';
import 'package:url_launcher/url_launcher.dart';

// ignore: must_be_immutable
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
    ScrollController _scrollController = new ScrollController(
    initialScrollOffset: 0.0,
    keepScrollOffset: true,
  );
  

  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Builder(builder: (context) {
      return Scaffold(
          appBar: AppBar(
              backgroundColor: Color.fromARGB(255, 255, 251, 249),
              title: Image.asset("assets/images/myicon.jpg"),
              centerTitle: true,
              titleTextStyle: TextStyle(color: Colors.white, fontSize: 25),
              leading: IconButton(
                onPressed: () {
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil("profile", (route) => false);
                },
                icon: Icon(Icons.person_pin_outlined),
                color: Colors.white,
              )),
          backgroundColor: Color(0xfff5f7fa),
          body:SingleChildScrollView(
            controller: _scrollController,
            child: Column(children: [
            Stack(
              children: [
                Container(
                  height: size.height * .4,
                  width: size.width,
                ),
                GradientContainer(size),
                Positioned(
                    top: size.height * .15,
                    left: 30,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 26),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(top: 10, bottom: 5),
                            child: Text(
                              "",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 17),
                            ),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          
                        ]))
                        
              ],
            ),
            Row(children: [
              SizedBox(width: 30,),
              Container(child: Image.asset("assets/images/h4.jpg",),height: 200,width: 210,)
             , SizedBox(width: 20,)
              ,Container(child: Image.asset("assets/images/h2.jpg",),height: 180,width: 210,)
              
                            // CustomCard(size, context),
                            // CustomCardtwo(
                            //   size,
                            //   context,
                            // ),
                            // CustomCard(size, context),
                          ]),
            DevicesGridDashboard(size: size),
            ScenesDashboard()
          ])
          ), 
           );
    });
  }

  // Padding CustomCard(Size size, context) {
  //   return Padding(
  //     padding: const EdgeInsets.only(right: 15),
  //     child: GestureDetector(
  //       onTap: () {},
  //       child: Container(
  //         height: 200,
  //         width: size.width * .5,
  //         decoration: BoxDecoration(
  //             color: Colors.black,
  //             borderRadius: BorderRadius.circular(8),
  //             image: const DecorationImage(
  //               image: AssetImage(
  //                 "assets/images/h2.jpg",
  //               ),
  //               fit: BoxFit.cover,
  //             )),
  //         child: Container(
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.circular(8),
  //             color: Colors.black.withOpacity(0.3),
  //           ),
  //           child: Padding(
  //             padding: EdgeInsets.only(left: 15, top: size.height * .12),
  //             child: const Text(
  //               'Room',
  //               style: TextStyle(
  //                   color: Colors.white,
  //                   fontSize: 15,
  //                   fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // Padding CustomCardtwo(Size size, context) {
  //   return Padding(
  //     padding: const EdgeInsets.only(right: 15),
  //     child: GestureDetector(
  //       onTap: () {},
  //       child: Container(
  //         height: 200,
  //         width: size.width * .5,
  //         decoration: BoxDecoration(
  //             color: Colors.black,
  //             borderRadius: BorderRadius.circular(8),
  //             image: const DecorationImage(
  //               image: AssetImage(
  //                 "assets/images/h4.jpg",
  //               ),
  //               fit: BoxFit.cover,
  //             )),
  //         child: Container(
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.circular(8),
  //             color: Colors.black.withOpacity(0.3),
  //           ),
  //           child: Padding(
  //             padding: EdgeInsets.only(left: 15, top: size.height * .12),
  //             child: const Text(
  //               'Room',
  //               style: TextStyle(
  //                   color: Colors.white,
  //                   fontSize: 15,
  //                   fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Container GradientContainer(Size size) {
    return Container(
      height: size.height * .3,
      width: size.width,
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30)),
          image: DecorationImage(
              image: AssetImage('assets/images/h3.jpg'), fit: BoxFit.cover)),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30)),
            gradient: LinearGradient(colors: [
              secondaryColor.withOpacity(0.9),
              primaryColor.withOpacity(0.9)
            ])),
      ),
    );
  }
}


class ScenesDashboard extends StatelessWidget {
  const ScenesDashboard({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 15),
            child: Text(
              "Scenes",
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 17),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                MaterialButton(onPressed: (){},child:CardWidget(
                    icon: Icon(
                      Icons.settings_applications_sharp,
                      color: secondaryColor,
                    ),
                    title: 'Settings') ,)
                ,
                     MaterialButton(onPressed: (){
                       Navigator.of(context)
                      .pushNamedAndRemoveUntil("Profile", (route) => false);
                     },child:CardWidget(
                    icon: Icon(
                      Icons.person_pin_outlined,
                      color: secondaryColor,
                    ),
                    title: 'Profile'),)
                
              ],
            ),
          )
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class CardWidget extends StatelessWidget {
  Icon icon;
  String title;
  CardWidget({Key? key, required this.icon, required this.title})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SizedBox(
        height: 40,
        width: 200,
        child: Center(
          child: ListTile(
            leading: icon,
            title: Text(
              title,
              style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14),
            ),
          ),
        ),
      ),
    );
  }
}


class DevicesGridDashboard extends StatelessWidget {
  const DevicesGridDashboard({
    Key? key,
    required this.size,
  }) : super(key: key);

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MaterialButton(
                
                onPressed: () {
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil("freelancer", (route) => false);
                },
                child: CardField(
                  
                    size,
                    Colors.purple,
                    Icon(Icons.person_3_rounded, color: Colors.white),
                    'FreeLancer',
                    ' Outstanding '),
              ),
              MaterialButton(
                onPressed: () {
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil("project", (route) => false);
                },
                child: CardField(
                    size,
                    Colors.green,
                    Icon(Icons.paste_sharp, color: Colors.white),
                    'Find A Job',
                    'Good Luck'),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MaterialButton(
                onPressed: () {
                  launch('https://www.google.com/');
                },
                child: CardField(
                    size,
                    Colors.orange,
                    Icon(Icons.web_asset,
                        color: const Color.fromARGB(255, 255, 255, 255)),
                    'Website',
                    '2 Devices'),
              ),
               MaterialButton(
                onPressed: () {
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil("contact", (route) => false);
                },
                child:  CardField(
                  size,
                  Colors.teal,
                  Icon(Icons.contact_emergency, color: Colors.white),
                  'Contact Us',
                  'Send'),
              ),
             
            ],
          ),
        ],
      ),
    );
  }
}

CardField(
  Size size,
  Color color,
  Icon icon,
  String title,
  String subtitle,
) {
  return Padding(
    padding: const EdgeInsets.all(2),
    child: Card(
        child: SizedBox(
            width: size.width * .35,
            child: Center(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: color,
                  child: icon,
                ),
                title: Text(
                  title,
                  style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 14),
                ),
                subtitle: Text(
                  subtitle,
                  style: const TextStyle(
                      color: Color.fromARGB(255, 228, 100, 15),
                      fontWeight: FontWeight.bold,
                      fontSize: 13),
                ),
              ),
            ))),
  );
}
