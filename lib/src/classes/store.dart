import 'package:mvp_mentoring_app/src/res/constants/main.dart';

class Store {
  final Map<dynamic, dynamic> _data = <dynamic, dynamic>{};

  static Store instance = Store._();
  Store._();

  void set(dynamic key, dynamic value, {Function? callback = onGimmickEvent}) {
    _data[key] = value;
    callback?.call();
  }

  dynamic get(dynamic key) => _data[key];
}

final Store store = Store.instance;
