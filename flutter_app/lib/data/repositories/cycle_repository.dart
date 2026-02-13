import '../models/cycle_model.dart';

class CycleRepository {
  Future<CycleData> fetchCycleData() async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock data based on "Sarah" screenshot
    return const CycleData(
      userName: 'Sarah',
      dateString: 'Monday, Oct 24',
      cycleDay: 12,
      phaseName: 'Follicular Phase',
      fertilityStatus: 'High',
      periodInDays: 16,
      insight: Insight(
        title: "Today's Insight",
        description:
            "Energy levels are peaking. It's a great day for high-intensity training or starting new projects!",
      ),
      recommendation: Recommendation(
        title: 'Flow Yoga for Follicular',
        subtitle: '15 min\nGentle movement to support rising estrogen levels.',
      ),
      feelingOptions: ['Happy', 'Tired', 'Calm', 'Stressed', 'Irritated'],
      symptomOptions: ['Bloating', 'Cramps', 'Skin Breakout', 'Headache'],
    );
  }
}
