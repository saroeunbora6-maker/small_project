abstract class HomeEvent{}
class LoadHomeDataEvent extends HomeEvent{}
class LoadFeedDetailEvent extends HomeEvent{
  final String ID;

  LoadFeedDetailEvent({required this.ID});
}

