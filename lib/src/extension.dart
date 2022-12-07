import 'linked_list.dart';
import 'node.dart';

extension ListExtension on LinkedList {
  /// EN: Prints each element of the list
  ///
  /// RU: Печатает каждый элемент списка.
  void printList() {
    String list = "[";
    //print(list);
    Node? current = first;
    while (current != null) {
      list += '${current.data} ';
      current = current.right;
    }
    list += ']';
    print(list);
  }
}
