sealed class ResultState<T> {}

class InitialState<T> extends ResultState<T> {}

class LoadingState<T> extends ResultState<T> {}

class LoadedState<T> extends ResultState<T> {
  final T data;
  LoadedState(this.data);
}

class ErrorState<T> extends ResultState<T> {
  final String message;
  ErrorState(this.message);
}
