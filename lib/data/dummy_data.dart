import 'package:material_ui/material_ui.dart';
import 'package:ghar_sewa/models/dashboard_models.dart';

abstract final class DummyData {
  static const String greetingName = 'Sita';
  static const String defaultAddress = 'Gyaneshwor, Kathmandu';
  static const String city = 'Kathmandu, Nepal';

  static const List<String> serviceLocations = [
    'Gyaneshwor, Kathmandu',
    'New Baneshwor, Kathmandu',
    'Jawalakhel, Lalitpur',
    'Suryabinayak, Bhaktapur',
  ];

  static const List<ServiceCategory> categories = [
    ServiceCategory(
      id: 'plumbing',
      title: 'Plumbing',
      subtitle: 'Tap, leak, pipe',
      icon: Icons.plumbing_rounded,
    ),
    ServiceCategory(
      id: 'electrical',
      title: 'Electrical',
      subtitle: 'Wiring, fuse',
      icon: Icons.bolt_rounded,
    ),
    ServiceCategory(
      id: 'cleaning',
      title: 'Cleaning',
      subtitle: 'Deep home, sofa',
      icon: Icons.cleaning_services_rounded,
    ),
    ServiceCategory(
      id: 'carpentry',
      title: 'Carpentry',
      subtitle: 'Doors, fixtures',
      icon: Icons.handyman_outlined,
    ),
    ServiceCategory(
      id: 'ac-repair',
      title: 'AC Repair',
      subtitle: 'Service & gas',
      icon: Icons.ac_unit_rounded,
    ),
    ServiceCategory(
      id: 'appliances',
      title: 'Appliances',
      subtitle: 'Fridge, washer',
      icon: Icons.kitchen_rounded,
    ),
  ];

  static const List<ServiceProvider> providers = [
    ServiceProvider(
      id: 'bikash-shrestha',
      name: 'Bikash Shrestha',
      role: 'Plumbing Specialist',
      categoryId: 'plumbing',
      rating: 4.9,
      reviewCount: 124,
      location: 'Kathmandu',
      serviceAreas: 'New Baneshwor, Koteshwor, Thamel',
      startingPrice: 500,
      badgeLabel: 'Approved',
      experienceYears: 7,
      phone: '+977 9841234501',
      about:
          'Master plumber specializing in concealed pipe repairs, bathroom fittings, and solar water heater connections.',
    ),
    ServiceProvider(
      id: 'ramesh-thapa',
      name: 'Ramesh Thapa',
      role: 'Electrical Repair',
      categoryId: 'electrical',
      rating: 4.8,
      reviewCount: 98,
      location: 'Lalitpur',
      serviceAreas: 'Patan, Jawalakhel, Kupondole',
      startingPrice: 600,
      badgeLabel: 'Approved',
      experienceYears: 6,
      phone: '+977 9851122334',
      about:
          'Licensed electrician handling MCB panel upgrades, inverter setups, short-circuit diagnostics, and home rewiring.',
    ),
    ServiceProvider(
      id: 'anjali-maharjan',
      name: 'Anjali Maharjan',
      role: 'Deep Home Cleaning',
      categoryId: 'cleaning',
      rating: 4.9,
      reviewCount: 86,
      location: 'Bhaktapur',
      serviceAreas: 'Suryabinayak, Thimi, Baneshwor',
      startingPrice: 800,
      badgeLabel: 'Approved',
      experienceYears: 5,
      phone: '+977 9813445566',
      about:
          'Eco-friendly deep cleaning for kitchens, bathrooms, sofas, and full apartments with trained teams.',
    ),
    ServiceProvider(
      id: 'sunil-maharjan',
      name: 'Sunil Maharjan',
      role: 'General Plumber & Pipe Fitter',
      categoryId: 'plumbing',
      rating: 4.7,
      reviewCount: 88,
      location: 'Lalitpur',
      serviceAreas: 'Patan, Jawalakhel, Kupondole',
      startingPrice: 450,
      badgeLabel: 'Approved',
      experienceYears: 5,
      phone: '+977 9849001122',
      about:
          'Fast response for leaking taps, tank float valves, kitchen sinks, and routine pipeline maintenance.',
    ),
    ServiceProvider(
      id: 'prakash-adhikari',
      name: 'Prakash Adhikari',
      role: 'Sanitary & Drainage Specialist',
      categoryId: 'plumbing',
      rating: 4.8,
      reviewCount: 105,
      location: 'Kathmandu',
      serviceAreas: 'Kathmandu & Bhaktapur',
      startingPrice: 550,
      badgeLabel: 'Top Rated',
      experienceYears: 9,
      phone: '+977 9851009988',
      about:
          'Over 9 years resolving complex drainage blockages, waterproofing joints, and complete sanitary installations.',
    ),
    ServiceProvider(
      id: 'kiran-tamang',
      name: 'Kiran Tamang',
      role: 'AC & Cooling Technician',
      categoryId: 'ac-repair',
      rating: 4.8,
      reviewCount: 72,
      location: 'Kathmandu',
      serviceAreas: 'Lazimpat, Maharajgunj, Gyaneshwor',
      startingPrice: 750,
      badgeLabel: 'Approved',
      experienceYears: 6,
      phone: '+977 9803334455',
      about:
          'Split and inverter AC installation, seasonal foam wash, gas top-up, and compressor troubleshooting.',
    ),
    ServiceProvider(
      id: 'deepa-rai',
      name: 'Deepa Rai',
      role: 'Carpentry & Door Fixtures',
      categoryId: 'carpentry',
      rating: 4.7,
      reviewCount: 54,
      location: 'Lalitpur',
      serviceAreas: 'Sanepa, Jhamsikhel, Pulchowk',
      startingPrice: 650,
      badgeLabel: 'Approved',
      experienceYears: 4,
      phone: '+977 9841778899',
      about:
          'Precision repairs for wooden doors, locks, modular kitchen hinges, wardrobes, and custom shelving.',
    ),
    ServiceProvider(
      id: 'suresh-gurung',
      name: 'Suresh Gurung',
      role: 'Appliance Repair Expert',
      categoryId: 'appliances',
      rating: 4.9,
      reviewCount: 63,
      location: 'Bhaktapur',
      serviceAreas: 'Thimi, Koteshwor, Bhaktapur',
      startingPrice: 700,
      badgeLabel: 'Top Rated',
      experienceYears: 8,
      phone: '+977 9851223311',
      about:
          'Trusted diagnostics and genuine spare parts for washing machines, refrigerators, microwaves, and geysers.',
    ),
  ];
}
