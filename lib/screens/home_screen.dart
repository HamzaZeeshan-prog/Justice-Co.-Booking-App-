import 'package:flutter/material.dart';

import '../models/lawyer.dart';
import '../services/lawyer_repository.dart';
import 'lawyer_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.repository = const LawyerRepository()});

  final LawyerRepository repository;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedSpecialty = 'All';

  final List<String> specialties = const [
    'All',
    'Family Law',
    'Corporate Law',
    'Criminal Defense',
    'Property Law',
    'Employment Law',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      body: SafeArea(
        child: FutureBuilder<List<Lawyer>>(
          future: widget.repository.getLawyers(),
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFFB68B3D),
                ),
              );
            }

            if (snapshot.hasError) {
              return const Center(
                child: Text('Unable to load lawyers. Please try again.'),
              );
            }

            final lawyers = snapshot.data ?? [];

            final filteredLawyers = selectedSpecialty == 'All'
                ? lawyers
                : lawyers
                    .where((lawyer) => lawyer.specialty == selectedSpecialty)
                    .toList();

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: _buildHeader(),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
                    child: Text(
                      'Find the right lawyer',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF172B4D),
                          ),
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 48,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      scrollDirection: Axis.horizontal,
                      itemCount: specialties.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final specialty = specialties[index];
                        final isSelected = selectedSpecialty == specialty;

                        return ChoiceChip(
                          label: Text(specialty),
                          selected: isSelected,
                          showCheckmark: false,
                          selectedColor: const Color(0xFF172B4D),
                          backgroundColor: Colors.white,
                          labelStyle: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF526173),
                            fontWeight: FontWeight.w600,
                          ),
                          side: BorderSide(
                            color: isSelected
                                ? const Color(0xFF172B4D)
                                : const Color(0xFFE1E6EF),
                          ),
                          onSelected: (_) {
                            setState(() {
                              selectedSpecialty = specialty;
                            });
                          },
                        );
                      },
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
                    child: Text(
                      '${filteredLawyers.length} trusted lawyers available',
                      style: const TextStyle(
                        color: Color(0xFF6B778C),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  sliver: SliverList.separated(
                    itemCount: filteredLawyers.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      return LawyerCard(lawyer: filteredLawyers[index]);
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF102A43),
            Color(0xFF1F4E79),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Color(0xFFB68B3D),
                child: Icon(
                  Icons.balance_rounded,
                  color: Colors.white,
                  size: 25,
                ),
              ),
              SizedBox(width: 11),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'JUSTICE & CO.',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'Law Associates',
                    style: TextStyle(
                      color: Color(0xFFDCE7F2),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Text(
            'Legal guidance, made simple.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 29,
              height: 1.2,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Book a consultation with an experienced lawyer at a time that\nworks for you.',
            style: TextStyle(
              color: Color(0xFFDCE7F2),
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class LawyerCard extends StatelessWidget {
  const LawyerCard({super.key, required this.lawyer});

  final Lawyer lawyer;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      elevation: 2,
      shadowColor: const Color(0xFF172B4D).withOpacity(0.12),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => LawyerDetailScreen(lawyer: lawyer),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF1F8),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(
                    lawyer.initials,
                    style: const TextStyle(
                      color: Color(0xFF1F4E79),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lawyer.name,
                      style: const TextStyle(
                        color: Color(0xFF172B4D),
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      lawyer.specialty,
                      style: const TextStyle(
                        color: Color(0xFFB68B3D),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        const Icon(
                          Icons.workspace_premium_outlined,
                          size: 16,
                          color: Color(0xFF6B778C),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '${lawyer.experienceYears} years experience',
                          style: const TextStyle(
                            color: Color(0xFF6B778C),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Color(0xFFB68B3D),
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}