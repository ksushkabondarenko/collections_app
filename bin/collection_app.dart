import 'package:collection_app/src/extension.dart';
import 'package:collection_app/src/linked_list.dart';

void main(List<String> arguments) {
  LinkedList linkedList = LinkedList.filled(4, 10);
  // print(linkedList.lastElement());
  // LinkedList linkedListAdd = LinkedList.filled(5, 6);
  // linkedList.addAll(linkedListAdd);
  linkedList.addAfter(2, 5);
  linkedList.addFirst(6);
  linkedList.addFirst(7);
  linkedList.addFirst(8);
  linkedList.printList();
  linkedList.removeAt(2);
  linkedList.printList();
  linkedList.removeAt(0);
  linkedList.printList();
  linkedList.removeAt(5);
  linkedList.printList();
  linkedList.changeAt(2, 3);
  linkedList.printList();
  // linkedList.clear();
  // print(linkedList.contains("j"));
  // linkedList.skip(3);
  // linkedList.addLast("r");
  // linkedList.isEmpty();
  // print(linkedList.isNotEmpty());
  // linkedList.addFirst(45.889);

  // linkedList.removeLast();
  // linkedList.addAfter(0, 20);
  // linkedList.printList();
  // print(linkedList.length());
  // //linkedList.get(7);

  // for (int i = 0; i < linkedList.length; i++) {
  //   print(linkedList[i]);
  // }

  // print(linkedList.runtimeType);
}

int get newMethod => 4;
