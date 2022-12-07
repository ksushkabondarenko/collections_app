/// An abstract collection of objects with a length.

abstract class IList<T> {
  T? operator [](int i);

  ///Returns true if there are no elements in this collection.
  bool isEmpty();

  ///Returns true if there is at least one element in this collection.
  bool isNotEmpty();

  ///Returns the first element.
  T firstElement();

  ///Returns the last element.
  T lastElement();

  ///Adds value to the begining of this list, extending the length by one.
  void addFirst(T data);

  ///Removes all objects from this list; the length of the list becomes zero.
  void clear();

  ///Adds value to the end of this list, extending the length by one.
  void addLast(T data);

  ///Returns true if the collection contains an element equal to element.
  bool contains(Object? element);

  ///Returns list that provides all but the first count elements.
  IList skip(int count);

  //Appends object of this class to the end of this list.
  void addAll(IList array);

  ///Removes and returns the last object in this list.
  void removeLast();

  ///Returns the element with this index.
  T? elementAt(int index);

  //////Adds value to the list after elenent with index, extending the length by one.
  void addAfter(int index, T data);
  int get length;
}
