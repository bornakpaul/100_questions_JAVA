import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../logic/bloc/home/home_bloc.dart';
import '../../logic/bloc/home/home_event.dart';
import '../../logic/bloc/home/home_state.dart';
import '../widgets/cycle_progress_widget.dart';
import '../widgets/insight_card.dart';
import '../widgets/feeling_selector.dart';
import '../widgets/symptom_selector.dart';
import '../widgets/recommendation_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131415),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HomeLoaded) {
            final data = state.cycleData;
            return SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Good morning, ${data.userName}',
                                style: GoogleFonts.poppins(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Today is ${data.dateString}',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Color(0xFF2C2C2E),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.notifications, color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // Cycle Progress
                      CycleProgressWidget(
                        day: data.cycleDay,
                        phase: data.phaseName,
                        fertility: data.fertilityStatus,
                        periodIn: data.periodInDays,
                      ),

                      const SizedBox(height: 32),

                      // Insight
                      InsightCard(
                        title: data.insight.title,
                        description: data.insight.description,
                      ),

                      const SizedBox(height: 32),

                      // Feeling
                      _sectionHeader('How are you feeling?', 'CHOOSE ONE'),
                      const SizedBox(height: 16),
                      FeelingSelector(
                        options: data.feelingOptions,
                        selectedFeeling: state.selectedFeeling,
                        onSelected: (feeling) {
                          context.read<HomeBloc>().add(UpdateFeeling(feeling));
                        },
                      ),

                      const SizedBox(height: 32),

                      // Symptoms
                      _sectionHeader('Physical Symptoms', 'SELECT MULTIPLE'),
                      const SizedBox(height: 16),
                      SymptomSelector(
                        options: data.symptomOptions,
                        selectedSymptoms: state.selectedSymptoms,
                        onToggle: (symptom) {
                          context.read<HomeBloc>().add(ToggleSymptom(symptom));
                        },
                      ),

                      const SizedBox(height: 32),

                      // Recommendation
                      RecommendationCard(
                        title: data.recommendation.title,
                        subtitle: data.recommendation.subtitle,
                      ),

                      const SizedBox(height: 100), // Bottom padding
                    ],
                  ),
                ),
              ),
            );
          } else if (state is HomeError) {
            return Center(child: Text('Error: ${state.message}', style: const TextStyle(color: Colors.white)));
          }
          return Container();
        },
      ),
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF4CAF50),
        child: const Icon(Icons.add, color: Colors.black),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _sectionHeader(String title, String subtitle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          subtitle,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.white54,
            letterSpacing: 1.0,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return BottomAppBar(
      color: const Color(0xFF1C1C1E),
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: Container(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.grid_view, 'TODAY', true),
            _navItem(Icons.calendar_today, 'CYCLE', false),
            const SizedBox(width: 48), // Space for FAB
            _navItem(Icons.insights, 'INSIGHTS', false),
            _navItem(Icons.person, 'PROFILE', false),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool isSelected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isSelected ? const Color(0xFF4CAF50) : Colors.white54,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: isSelected ? const Color(0xFF4CAF50) : Colors.white54,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
