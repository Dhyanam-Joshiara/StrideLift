import 'dart:collection';

class WatchedList<E> extends ListBase<E> {
  final List<E> _items = [];
  int changes = 0;

  @override
  int get length => _items.length;

  @override
  set length(int n) {
    changes++;
    _items.length = n;
  }

  @override
  E operator [](int i) => _items[i];

  @override
  void operator []=(int i, E value) {
    changes++;
    _items[i] = value;
  }

  @override
  void add(E element) {
    changes++;
    _items.add(element);
  }

  @override
  void addAll(Iterable<E> iterable) {
    changes++;
    _items.addAll(iterable);
  }
}
