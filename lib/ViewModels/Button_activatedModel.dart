import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ButtonNotifier extends Notifier<bool>{
  @override
  bool build() {
    return false;

  }
  setActived(bool status){
    state=status;
  }

}
final ButtonNotifierProvider=NotifierProvider<ButtonNotifier,bool>(()=>ButtonNotifier());