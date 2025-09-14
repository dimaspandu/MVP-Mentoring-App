import 'package:mvp_mentoring_app/src/res/models/model_mentor.dart';

class ProviderBook {
  ModelMentor _mentor = ModelMentor(
      category: '',
      exp: 0,
      name: '',
      headline: '',
      jobs: '',
      score: 0.0,
      avatar: '');

  ModelMentor get mentor => _mentor;

  void setMentor(ModelMentor value) {
    _mentor = value;
  }
}

final providerBook = ProviderBook();
