import 'package:card_application/resources/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BuildTextFeild extends StatelessWidget {
  final TextEditingController controller;
  final String lable;
  final IconData prefixicon;
  final TextInputType? keyboardtype;
  final FormFieldValidator<String>? validator;
  final String? error_text;
  final String? page;
  final String? fullname_feild;
  

  BuildTextFeild({required this.controller,required this.lable,required this.prefixicon,this.keyboardtype,this.error_text,this.validator,this.page,this.fullname_feild});

  @override
  Widget build(BuildContext context) {
    // double height = MediaQuery.of(context).size.height;
     return Container(
      margin: EdgeInsets.only(left: 10,right: 10,bottom: 10),
      // height: controller.text==""?height*0.057:null,
      child: TextFormField(
        controller: controller,
        maxLines: null,
        minLines: 1,
        cursorColor: CustomColors.primaryColor,
        decoration: InputDecoration(
          prefixIcon: Icon(prefixicon,color: CustomColors.primaryColor,),
          suffixIcon: 
          fullname_feild!=null?null:page!=null?Row(
            mainAxisSize: MainAxisSize.min,
            children: fullname_feild!=null?[
              IconButton(onPressed: (){}, icon: Icon(Icons.edit,color: Colors.grey,)),
            ]:[
              IconButton(onPressed: (){}, icon: Icon(Icons.edit,color: Colors.grey,)),
              IconButton(onPressed: (){}, icon: Icon(Icons.cancel,color: Colors.grey,)),
            ],
          )
          :IconButton(onPressed: (){}, icon: Icon(Icons.cancel,color: Colors.grey,),),
          label: Text(lable),
          labelStyle: TextStyle(color: CustomColors.primaryColor,),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5),borderSide: BorderSide(color: CustomColors.primaryColor)),
          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: CustomColors.primaryColor,width: 2,),borderRadius: BorderRadius.circular(5)),
          
          ),
          keyboardType: keyboardtype,
          inputFormatters: keyboardtype==TextInputType.phone?[
           new LengthLimitingTextInputFormatter(10)
          ]:[
            // new LengthLimitingTextInputFormatter(50)
          ]
      
      ),
    );
  }
}

class RegistrationTextFeild extends StatelessWidget {
  final TextEditingController controller;
  final String lable;
  final String hinttext;
  final bool? ispassshowing;
  final String textfeildtype;
  final VoidCallback? ontap;
  

  RegistrationTextFeild({required this.controller,required this.lable, required this.hinttext,this.ontap, this.ispassshowing, required this.textfeildtype,});

  @override
  Widget build(BuildContext context) {
     return TextFormField(
       controller: controller,
       cursorColor: CustomColors.primaryColor,
       decoration: InputDecoration(
         label: Text(lable),
         labelStyle: TextStyle(color: CustomColors.primaryColor,fontWeight: FontWeight.w600),
         border: OutlineInputBorder(borderRadius: BorderRadius.circular(5),borderSide: BorderSide(color: CustomColors.primaryColor)),
         focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: CustomColors.primaryColor,width: 2,),borderRadius: BorderRadius.circular(5)),
         hintText: hinttext,
         hintStyle: TextStyle(color: CustomColors.grey),
         suffixIcon: textfeildtype=="password"?IconButton(onPressed: ontap, icon: ispassshowing!?Icon(Icons.visibility_rounded):Icon(Icons.visibility_off_rounded)):null,
       ),
       keyboardType: textfeildtype=="mobile"?TextInputType.phone:null,
       obscureText: textfeildtype=="password"?!ispassshowing!:false,
       inputFormatters: textfeildtype=="mobile"?[new LengthLimitingTextInputFormatter(10)]:[new LengthLimitingTextInputFormatter(30)]

       
     );
  }
}


class AddMorefeildContainer extends StatelessWidget {
  final IconData leading;
  final String title;
  AddMorefeildContainer({required this.leading,required this.title});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        border: Border.all(color: CustomColors.primaryColor,width: 2,),
        borderRadius: BorderRadius.circular(10)
      ),
      height: height*0.05,
      child: Row(
        children: [
          SizedBox(width: 5,),
          Icon(leading,color: CustomColors.primaryColor,size: 30,),
          SizedBox(width: 10,),
          Expanded(child: Text(title,style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w600,fontSize: 20),)),
          IconButton(onPressed: (){}, icon: Icon(Icons.add,color: CustomColors.primaryColor,size: 30)),
        ],
      ),
    );
  }
}