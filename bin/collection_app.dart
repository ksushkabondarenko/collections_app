import 'package:collection_app/collection_app.dart' as collection_app;
import 'package:collection_app/collection_app.dart';

void main(List<String> arguments) {
  DoublLinkedList linkedList = DoublLinkedList.filled(4, 10);
  print(linkedList.lastElement());
  print(linkedList.hashCode);
  linkedList.addAll([1, 2, 3, 5, 7, 8]);
  //linkedList.clear();

  linkedList.printList();
  print(linkedList.contains("j"));
  linkedList.skip(3);
  linkedList.printList();

  // linkedList.addLast("r");
  // linkedList.addLast(8);
  // linkedList.isEmpty();
  // print(linkedList.isNotEmpty());
  // linkedList.addFirst(10);
  // linkedList.addFirst(45.889);
  // linkedList.printList();
  // linkedList.addAfter(3, 99);
  // //linkedList.deleteLast();
  // linkedList.printList();
  // //linkedList.addAfter(4, 9);
  // linkedList.addAfter(2, 5);
  // linkedList.addAfter(0, 20);
  // linkedList.printList();
  print(linkedList.elementAt(2));
  // linkedList.get(0);
  // print(linkedList.length());
  // //linkedList.get(7);

  // for (int i = 0; i < linkedList.length(); i++) {
  //   print(linkedList.get(i));
  // }

  // print(linkedList.runtimeType);
}
