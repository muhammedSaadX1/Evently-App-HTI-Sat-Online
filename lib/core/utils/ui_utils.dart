import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UIUtils{
  static void showLoadingDialog(BuildContext context, {bool isDismissible = false}){
    showDialog(
      barrierDismissible: isDismissible,
        context: context,
        builder: (context)=> PopScope(
          canPop: isDismissible,
          child: CupertinoAlertDialog(content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
          Center(child: CircularProgressIndicator()),
                ],
              ),),
        ));

  }
static void hideDialog(BuildContext context){
   Navigator.pop(context);
}
static void showMessage(BuildContext context, String message){
    showDialog(context: context, builder: (context)=> CupertinoAlertDialog(content: Text(message, style: TextStyle(color: Colors.black, fontSize: 16),),));
}

}