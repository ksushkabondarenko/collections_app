// ignore_for_file: void_checks

import 'package:collection_app/collection_app.dart';

import 'collection_app.dart';

class Node<T> {
  T data;
  Node? right;
  Node? left;

  Node(this.data) {
    right = null;
    left = null;
  }
}

class LinkedList {
  Node? first;
  Node? last;
  int size = 0;

  LinkedList() {
    first = null;
    last = null;
  }

  // DoublLinkedList call<T>(T ... data){
  //}

  bool isEmpty() {
    if (size == 0) {
      return true;
    } else {
      return false;
    }
  }

  bool isNotEmpty() {
    if (size == 0) {
      return false;
    } else {
      return true;
    }
  }

  static LinkedList filled<T>(int length, T data) {
    LinkedList linkedList = LinkedList();
    for (int i = 0; i < length; i++) {
      linkedList.addLast(data);
    }
    return linkedList;
  }

  LinkedList skip(int count) {
    LinkedList linkedList = LinkedList();
    for (int i = count; i < size; i++) {
      linkedList.addLast(elementAt(i));
    }
    size = size - count;
    return linkedList;
  }

  T firstElement<T>() {
    return first?.data;
  }

  T lastElement<T>() {
    return last?.data;
  }

  void addFirst<T>(T data) {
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

  void clear() {
    first = null;
    last = null;
    size = 0;
  }

  void addLast<T>(T data) {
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

  bool contains(Object? element) {
    for (int i = 0; i < size; i++) {
      if (elementAt(i) == element) return true;
    }
    return false;
  }

  void addAll(List array) {
    for (int i = 0; i < array.length; i++) {
      addLast(array[i]);
    }
    size = size + array.length;
  }

  void removeLast() {
    if (first?.right == null) {
      first = null;
    }
    last = last?.left;
    last?.right = null;
    size--;
  }

  T elementAt<T>(int index) {
    Node? current = first;

    for (int i = 0; i < index;) {
      if (current?.right == null) {
        //throw Exception("Несуществующий элемент");
        break;
      }
      current = current?.right;
      i++;
    }
    return current?.data;
  }

  void addAfter<T>(int index, T data) {
    if (index == size - 1) {
      addLast(data);
    } else {
      Node? current = first;
      for (int i = 0; i < index;) {
        if (current?.right == null) {
          //throw Exception("Несуществующий элемент");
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

  int length() {
    return size;
  }

  void printList() {
    String list = "[";
    //print(list);
    Node? current = first;
    while (current != null) {
      list += '${current.data} ';
      //print(current.data);
      current = current.right;
    }
    list += ']';
    print(list);
  }
}
