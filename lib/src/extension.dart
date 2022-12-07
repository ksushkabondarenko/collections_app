import 'linked_list.dart';
import 'node.dart';

extension ListExtension on LinkedList {
  ///Prints each element of the list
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
