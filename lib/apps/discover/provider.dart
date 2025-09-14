import 'package:mvp_mentoring_app/src/res/models/model_mentor.dart';

class ProviderDiscover {
  final List<ModelMentor> _mentors = [
    const ModelMentor(
      category: 'SEO',
      exp: 303,
      name: 'Rashla Odeita',
      headline: 'Lead Member of SEOI What is That?',
      jobs: 'SEO Expert',
      score: 5.0,
      avatar: 'https://iili.io/RD1EkF.png',
    ),
    const ModelMentor(
      category: 'Frontend',
      exp: 278,
      name: 'Diaz Overture',
      headline: 'Founder of KubuzID',
      jobs: 'Frontend Engineer',
      score: 5.0,
      avatar: 'https://iili.io/RD1w1p.png',
    ),
    const ModelMentor(
      category: 'Mobile Development',
      exp: 172,
      name: 'Bryan Court',
      headline: 'Senior Mobile Developer at Coocle',
      jobs: 'Mobile Developer',
      score: 4.9,
      avatar: '',
    ),
    const ModelMentor(
      category: 'UI/UX',
      exp: 154,
      name: 'Hanna Namespace',
      headline: 'UX Profesional Trainer',
      jobs: 'UI/UX Expert',
      score: 5.0,
      avatar: 'https://iili.io/RD1Gmg.png',
    ),
    const ModelMentor(
      category: 'Blogger',
      exp: 211,
      name: 'Jerry Ian',
      headline: 'Experienced Blogger',
      jobs: 'Blogger Expert',
      score: 5.0,
      avatar: '',
    ),
    const ModelMentor(
      category: 'Content Creator',
      exp: 108,
      name: 'Williams Megure',
      headline: 'Head Editor at Shonen Media',
      jobs: 'Content Creator',
      score: 4.75,
      avatar: 'https://iili.io/RD1171.png',
    ),
    const ModelMentor(
      category: 'Quran',
      exp: 342,
      name: 'Arrive Hidayyat',
      headline: 'Curriculum Designer',
      jobs: 'Quran Guru',
      score: 4.8,
      avatar: '',
    ),
  ];

  List<ModelMentor> get mentors => _mentors;
}

final providerDiscover = ProviderDiscover();
