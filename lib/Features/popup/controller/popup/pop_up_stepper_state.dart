
class PopUpStepperState 
{
  final int index;
  final int maxCount;

  const PopUpStepperState({
    required this.index,
    required this.maxCount,
  });

  factory PopUpStepperState.init() {
    return const PopUpStepperState(
      index: 0,
      maxCount: 3,
    );
  }

  PopUpStepperState copyWith({
    int? index,
    int? maxCount,
  }) {
    return PopUpStepperState(
      index: index ?? this.index,
      maxCount: maxCount ?? this.maxCount,
    );
  }
}
