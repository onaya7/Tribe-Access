import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';

/// Returns an [EventTransformer] which waits [duration] after each
/// event before forwarding it to `mapper` callback. If a new event comes
/// in during the wait, the prior event is dropped.
///
/// Usage:
///   on<MyEvent>(
///     _handler,
///     transformer: debounce(const Duration(milliseconds: 300)),
///   );
EventTransformer<E> debounce<E>(Duration duration) {
  return (events, mapper) {
    // events is Stream<E>, mapper is E→Stream<Out>
    return events
        .debounceTime(duration) // from rxdart
        .switchMap(mapper); // cancel the prior handler if a new event comes
  };
}
