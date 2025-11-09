import 'package:card_application/resources/colors.dart';
import 'package:flutter/material.dart';

class homepageCardWidget extends StatefulWidget {
  final String shortname;
  final String title;
  final String subtitle1;
  final String subtitle2;
  final VoidCallback ontap;

  homepageCardWidget({
    required this.shortname,
    required this.title,
    required this.subtitle1,
    required this.subtitle2,
    required this.ontap,
  });

  @override
  State<homepageCardWidget> createState() => _homepageCardWidgetState();
}

class _homepageCardWidgetState extends State<homepageCardWidget> {
  bool checkboxvalue = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 10, right: 10, top: 10),
      child: Card(
        child: ListTile(
          onTap: widget.ontap,
          contentPadding: EdgeInsets.only(left: 10),
          leading: CircleAvatar(
            radius: 30,
            child: Text(
              widget.shortname,
              style: TextStyle(color: CustomColors.white),
            ),
            backgroundColor: CustomColors.primaryColor,
          ),
          title: Text(
            widget.title,
            style: TextStyle(
                color: CustomColors.primaryColor,
                fontSize: 18,
                fontWeight: FontWeight.w700),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.subtitle1,
                style: TextStyle(
                    fontWeight: FontWeight.w500, color: CustomColors.grey),
              ),
              Text(widget.subtitle2,
                  style: TextStyle(
                      fontWeight: FontWeight.w500, color: CustomColors.grey))
            ],
          ),
          trailing: PopupMenuButton(
            iconColor: CustomColors.grey,
            padding: EdgeInsets.only(bottom: 60, left: 50),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            position: PopupMenuPosition.under,
            elevation: 30,
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  child: Row(
                    children: [
                      Checkbox(value: checkboxvalue, onChanged: (value) {}),
                      Text("Business")
                    ],
                  ),
                  value: 1,
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Checkbox(value: checkboxvalue, onChanged: (value) {}),
                      Text("Family")
                    ],
                  ),
                  value: 2,
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Checkbox(value: checkboxvalue, onChanged: (value) {}),
                      Text("Office")
                    ],
                  ),
                  value: 3,
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Checkbox(value: checkboxvalue, onChanged: (value) {}),
                      Text("VIP")
                    ],
                  ),
                  value: 4,
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Checkbox(value: checkboxvalue, onChanged: (value) {}),
                      Text("Colleagues")
                    ],
                  ),
                  value: 5,
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Checkbox(value: checkboxvalue, onChanged: (value) {}),
                      Text("Customers")
                    ],
                  ),
                  value: 6,
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Checkbox(value: checkboxvalue, onChanged: (value) {}),
                      Text("My Card")
                    ],
                  ),
                  value: 7,
                ),
              ];
            },
            onSelected: (value) {},
          ),
        ),
      ),
    );
  }
}

class CustomDrawerIcon extends StatelessWidget {
  const CustomDrawerIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 2,
          width: 17,
          color: Colors.white,
        ),
        SizedBox(
          height: 3,
        ),
        Container(
          height: 2,
          width: 22,
          color: Colors.white,
        ),
        SizedBox(
          height: 3,
        ),
        Container(
          height: 2,
          width: 12,
          color: Colors.white,
        ),
      ],
    );
  }
}

// bool checkbovalue=false;
// List <String> alertboxtitlelist=[
//   Strings.home_page_business,
//   Strings.family,
//   Strings.office,
//   Strings.vip,
//   Strings.colleagues,
//   Strings.customers,
//   Strings.my_card,
//   Strings.asad_ke_card,

// ];

// class BottomsheetListTileWidget extends StatelessWidget {

//   final Icon leading;
//   final String title;
//   final GestureTapCallback ontap;

//   BottomsheetListTileWidget({required this.leading, required this.title,required this.ontap});

//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     return InkWell(
//       child: Container(
//         width: width,
//         margin: EdgeInsets.only(left: 10,right: 10,bottom: 10),
//         padding: EdgeInsets.all(5),
//         decoration: BoxDecoration(
//           borderRadius:BorderRadius.circular(10),
//           boxShadow: [
//             BoxShadow(color: Colors.grey,blurRadius: 5)
//           ],
//           color: Colors.white
//           ),
//         child: Row(
//           children: [
//             SizedBox(width: 5,),
//             leading,
//             SizedBox(width: 10,),
//             Text(title,style: TextStyle(color: Colors.grey,fontSize: 20,fontWeight: FontWeight.w500),)
//           ],
//         )
//       ),
//       onTap: ontap,
//     );
//   }
// }

// bottomsheet_add_group_listile(BuildContext context){
//   double width = MediaQuery.of(context).size.width;
//   double height = MediaQuery.of(context).size.height;
//    showDialog(context: context, builder: (context){
//             return AlertDialog(
//               insetPadding: EdgeInsets.only(left: 15,right: 15),
//               title: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Text(Strings.add_groups,style: TextStyle(color: CustomColors.primaryColor,fontSize: 25,fontWeight: FontWeight.w700,shadows: [
//                           Shadow(color: const Color.fromARGB(255, 90, 88, 88),blurRadius: 5)
//                         ]),),
//                   IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.cancel_outlined))
//                   ]
//                 ),
//                 actions: [
//                   SizedBox(
//                     width: width*0.38,
//                     child: CustomButtonWidget(text: Strings.save, btn_color: CustomColors.primaryColor, onPressed: () {  },)
//                   )
//                 ],
//                 actionsAlignment: MainAxisAlignment.center,
//               content: Container(
//                 width: double.maxFinite,
//                 height: height*0.51,
//                 child: ListView.builder(
//                   itemCount: 8,
//                   itemBuilder: (context,int){
//                   return Container(
//                     margin: EdgeInsets.only(bottom: 10),
//                     decoration: BoxDecoration(border: Border.all(color: Colors.blue),borderRadius: BorderRadius.circular(10)),
//                     child: ListTile(
//                       contentPadding: EdgeInsets.zero,
//                       leading: Icon(Icons.person,color: CustomColors.primaryColor,size: 25,),
//                       title: Text(alertboxtitlelist[int],style: TextStyle(
//                         color: const Color.fromARGB(255, 122, 122, 122),fontSize: 22,fontWeight: FontWeight.w700,),
//                         ),
//                       trailing: Checkbox(value: checkbovalue, onChanged: (value){
//                           // checkbovalue!=value;
//                         }),
//                     ),
//                   );
//                 }),
//               ),
//             );});}

