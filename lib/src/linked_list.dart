/// EN: A specialized double-linked list of elements that extends IList.
///
/// Uses class [node] to create [first] and [last] list nodes.
///
/// RU: Двусвязный список элементов, который наследуется от IList.
///
/// Использует класс [node] для создания узлов списка [first] и [last].

import 'node.dart';
import 'list.dart';

class LinkedList<T> extends IList {
  Node? first;
  Node? last;
  int size = 0;

  LinkedList() {
    first = null;
    last = null;
  }

  @override
  T? operator [](int i) {
    return elementAt(i);
  }

  // @override
  // T? operator [] =(int i) {
  //   return elementAt(i);
  // }

  // T? operator [] =() otherCounter){

  //       return Counter(this.value + otherCounter.value);
  //   }

  @override
  bool isEmpty() {
    if (size == 0) {
      return true;
    } else {
      return false;
    }
  }

  @override
  bool isNotEmpty() {
    if (size == 0) {
      return false;
    } else {
      return true;
    }
  }

  /// EN: Creates a list of the given length with fill at each position.
  ///
  /// RU: Создает список заданной длины с заполнением каждой позиции.
  static LinkedList filled<T>(int length, T data) {
    LinkedList linkedList = LinkedList();
    for (int i = 0; i < length; i++) {
      linkedList.addLast(data);
    }
    return linkedList;
  }

  @override
  IList skip(int count) {
    LinkedList linkedList = LinkedList();
    for (int i = count; i < size; i++) {
      linkedList.addLast(elementAt(i));
    }
    size = size - count;
    return linkedList;
  }

  @override
  T? firstElement() {
    return first?.data;
  }

  @override
  T? lastElement() {
    return last?.data;
  }

  @override
  void clear() {
    first = null;
    last = null;
    size = 0;
  }

  @override
  bool contains(Object? element) {
    for (int i = 0; i < size; i++) {
      if (elementAt(i) == element) return true;
    }
    return false;
  }

  @override
  void addAll(IList array) {
    for (int i = 0; i < array.length; i++) {
      addLast(array[i]);
    }
  }

  @override
  void removeLast() {
    if (first?.right == null) {
      first = null;
    }
    last = last?.left;
    last?.right = null;
    size--;
  }

  @override
  T? elementAt(int index) {
    Node? current = first;

    for (int i = 0; i < index; i++) {
      if (current?.right == null) {
        break;
      }
      current = current?.right;
    }
    return current?.data;
  }

  @override
  int get length => size;

  @override
  void addFirst(data) {
    Node newLink = Node(data);
    if (isEmpty()) {
      last = newLink;
    } else {
      first?.left = newLink;
    }
    newLink.right = first;
    first = newLink;
    size++;
  }

  @override
  void addLast(data) {
    Node newLink = Node(data);
    if (isEmpty()) {
      first = newLink;
    } else {
      last?.right = newLink;
      newLink.left = last;
    }
    last = newLink;
    size++;
  }

  @override
  void addAfter(int index, data) {
    if (index == size - 1) {
      addLast(data);
    } else if (isEmpty() == true) {
      addFirst(data);
    } else {
      Node? current = first;
      for (int i = 0; i < index;) {
        if (current?.right == null) {
          break;
        }
        current = current?.right;
        i++;
      }
      Node newLink = Node(data);
      Node? nextLink = current?.right;
      newLink.right = nextLink;
      newLink.left = current;
      nextLink?.left = newLink;
      current?.right = newLink;
      size++;
    }
  }

  @override
  void removeAt(int index) {
    Node? current = first;
    if (index == 0) {
      first = current?.right;
      current?.left = null;
    }
    for (int i = 0; i < index; i++) {
      if (current?.right == null) {
        break;
      }
      current = current?.right;
    }
    Node? previous = current?.left;
    Node? next = current?.right;
    previous?.right = current?.right;
    next?.left = current?.left;
    current = null;
    size--;
  }

  @override
  void changeAt(int index, data) {
    Node? current = first;
    for (int i = 0; i < index; i++) {
      if (current?.right == null) {
        break;
      }
      current = current?.right;
    }
    current?.data = data;
  }
}
