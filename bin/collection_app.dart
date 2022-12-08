import 'package:collection_app/src/extension.dart';
import 'package:collection_app/src/linked_list.dart';

void main(List<String> arguments) {
  LinkedList linkedList = LinkedList.filled(4, 10);
  // print(linkedList.lastElement());
  // LinkedList linkedListAdd = LinkedList.filled(5, 6);
  // linkedList.addAll(linkedListAdd);
  linkedList.clear();
  linkedList.addAfter(2, 5);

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

  for (int i = 0; i < linkedList.length; i++) {
    print(linkedList[i]);
  }

  // print(linkedList.runtimeType);
}
