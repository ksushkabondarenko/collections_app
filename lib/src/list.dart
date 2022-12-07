abstract class IList<T> {
  T? operator [](int i) {}

  bool isEmpty();
  bool isNotEmpty();
  T firstElement();
  T lastElement();
  void addFirst(T data);
  void clear();
  void addLast(T data);
  bool contains(Object? element);
  void addAll(IList array);
  void removeLast();
  T? elementAt(int index);
  void addAfter(int index, T data);
  int get length;
}
