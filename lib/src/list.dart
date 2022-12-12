/// EN: An abstract collection of objects with a [length].
/// RU: Абстрактная коллекция объектов длиной [length].

abstract class IList<T> {
  T? operator [](int i);

  /// Returns true if there are no elements in this list.
  ///
  /// RU: Возвращает true, если список не содержит элементов.
  bool isEmpty();

  /// EN: Returns true if there is at least one element in this list.
  ///
  /// RU: Возвращает true, если список содержит хотя бы один элемент.
  bool isNotEmpty();

  /// EN: Returns the first element.
  ///
  /// RU: Возвращает первый элемент.
  T firstElement();

  /// EN: Returns the last element.
  ///
  /// RU: Возвращает последний элемент.
  T lastElement();

  /// EN: Adds value to the begining of this list, extending the length by one.
  ///
  /// RU: Добавляет значение в начале списка, увеличивает длину на один.
  void addFirst(T data);

  /// EN: Removes all objects from this list; the length of the list becomes zero.
  ///
  /// RU: Удаляет все объекты списка; длина списка становится нулевой.
  void clear();

  /// EN: Adds value to the end of this list, extending the length by one.
  ///
  /// RU: Добавляет значение в конец списка, увеличивает длину на один.
  void addLast(T data);

  /// EN: Returns true if the list contains an element equal to element.
  ///
  /// RU: Возвращает true, если список содержит элемент, эквивалентный входящему элементу.
  bool contains(Object? element);

  /// EN: Returns list that provides all but the first count elements.
  ///
  /// RU: Возвращает список, который содержит все элементы кроме первых count.
  IList skip(int count);

  /// EN: Appends object of this class to the end of this list.
  ///
  /// RU: Добавляет объект этого класса в конец списка.
  void addAll(IList array);

  /// EN: Removes the last object in this list.
  ///
  /// RU: Удаляет последний объект списка.
  void removeLast();

  /// EN: Removes the object at position index from this list.
  ///
  /// RU: Удаляет элемент с индексом index.
  void removeAt(int index);

  /// EN: Returns the element with this index.
  ///
  /// RU: Возвращает элемент с индексом index.
  T? elementAt(int index);

  /// EN: Adds value to the list after element with index, extending the length by one.
  ///
  /// RU: Добавляет значение в список после элемента с заданным индексом, увеличивает длину списка на один.
  void addAfter(int index, T data);

  int get length;

  void changeAt(int index, T data);
}
