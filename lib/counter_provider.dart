import 'package:flutter/cupertino.dart';

class CounterProvider extends ChangeNotifier{
  int _count=0;

  getCount()=> _count;
  incriment(){
    _count++;
    notifyListeners();
  }

  decriment(){
    if(_count>0){
      _count--;
    }
    notifyListeners();
  }
}