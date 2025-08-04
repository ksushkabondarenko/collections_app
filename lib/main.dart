import 'package:collection_app/collection_app.dart';

void main(List<String> arguments) {
  LinkedList linkedList = LinkedList.filled(4, 10);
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
}

int get newMethod => 4;
