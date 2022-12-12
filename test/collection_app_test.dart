import 'package:collection_app/src/linked_list.dart';
import 'package:test/test.dart';

void main() {
  group('linkedList', () {
    test('filled', () {
      LinkedList testList = LinkedList.filled(3, 5);
      final resultEmpty = testList.isNotEmpty();
      expect(resultEmpty, equals(true));

      final resultLength = testList.length;
      expect(resultLength, equals(3));

      final resultFirst = testList.firstElement();
      expect(resultFirst, equals(5));

      final resultLast = testList.lastElement();
      expect(resultLast, equals(5));
    });

    test('isNotEmpty', () {
      LinkedList testList = LinkedList();
      testList.addLast(5);
      final result = testList.isNotEmpty();
      expect(result, equals(true));

      LinkedList testListNull = LinkedList();
      final resultNull = testListNull.isNotEmpty();
      expect(resultNull, equals(false));
    });

    test('isEmpty', () {
      LinkedList testList = LinkedList();
      testList.addLast(5);
      final result = testList.isEmpty();
      expect(result, equals(false));
      LinkedList testListNull = LinkedList();
      final resultNull = testListNull.isEmpty();
      expect(resultNull, equals(true));
    });

    test('lastElement', () {
      LinkedList testList = LinkedList();
      final resultNull = testList.lastElement();
      expect(resultNull, equals(null));

      testList.addLast(6);
      testList.addLast(5);
      final result = testList.lastElement();
      expect(result, equals(5));
    });

    test('firstElement', () {
      LinkedList testList = LinkedList();
      final resultNull = testList.firstElement();
      expect(resultNull, equals(null));

      testList.addLast(6);
      testList.addLast(5);
      final result = testList.firstElement();
      expect(result, equals(6));
    });

    test('clear', () {
      LinkedList testList = LinkedList.filled(4, 9);
      testList.clear();
      final resultLength = testList.length;
      expect(resultLength, equals(0));

      final resultFirst = testList.firstElement();
      expect(resultFirst, equals(null));

      final resultLast = testList.lastElement();
      expect(resultLast, equals(null));

      final resultEmpty = testList.isEmpty();
      expect(resultEmpty, equals(true));
    });

    test('adFirst', () {
      LinkedList testList = LinkedList.filled(2, 1);
      testList.addFirst(5);
      final resultLength = testList.length;
      expect(resultLength, equals(3));

      final resultFirst = testList.firstElement();
      expect(resultFirst, equals(5));

      testList.clear();
      testList.addFirst(3);
      final resultEmpty = testList.isEmpty();
      expect(resultEmpty, equals(false));
    });

    test('adLast', () {
      LinkedList testList = LinkedList.filled(2, 1);
      testList.addLast(5);
      final resultLength = testList.length;
      expect(resultLength, equals(3));

      final resultLast = testList.lastElement();
      expect(resultLast, equals(5));

      testList.clear();
      testList.addLast(3);
      final resultEmpty = testList.isEmpty();
      expect(resultEmpty, equals(false));
    });

    test('removeLast', () {
      LinkedList testList = LinkedList();
      testList.addLast(5);
      testList.addLast(6);
      testList.removeLast();
      final resultLength = testList.length;
      expect(resultLength, equals(1));

      final resultLast = testList.lastElement();
      expect(resultLast, equals(5));

      testList.removeLast();
      final resultEmpty = testList.isEmpty();
      expect(resultEmpty, equals(true));
    });

    test('addAfter', () {
      LinkedList testList = LinkedList.filled(6, 1);
      testList.addAfter(5, 7);
      final resultLength = testList.length;
      expect(resultLength, equals(7));

      final resultElement = testList.elementAt(6);
      expect(resultElement, equals(7));

      testList.clear();
      testList.addAfter(2, 5);
      final resultEmpty = testList.isEmpty();
      expect(resultEmpty, equals(false));
    });

    test('contains', () {
      LinkedList testList = LinkedList();
      testList.addLast(4);
      testList.addLast(6);
      final result = testList.contains(4);
      expect(result, equals(true));

      final resultFalse = testList.contains(5);
      expect(resultFalse, equals(false));

      final resultNull = testList.contains(null);
      expect(resultNull, equals(false));

      testList.isEmpty();
      final resultNullEmpty = testList.contains(null);
      expect(resultNullEmpty, equals(false));
    });

    test('adAll', () {
      LinkedList testList = LinkedList.filled(2, 1);
      LinkedList addTestList = LinkedList.filled(3, 2);
      testList.addAll(addTestList);
      final resultLength = testList.length;
      expect(resultLength, equals(5));

      final resultFirst = testList.lastElement();
      expect(resultFirst, equals(2));

      testList.clear();
      testList.addAll(addTestList);
      final resultEmpty = testList.isEmpty();
      expect(resultEmpty, equals(false));
    });

    test('skip', () {
      LinkedList testList = LinkedList.filled(10, 1);
      testList.addLast(7);
      testList.addLast(5);
      testList.skip(10);

      final resultLength = testList.length;
      expect(resultLength, equals(2));

      final resultLast = testList.lastElement();
      expect(resultLast, equals(5));

      final resultFirst = testList.firstElement();
      expect(resultFirst, equals(1));
    });

    test('elementAt', () {
      LinkedList testList = LinkedList();
      testList.addLast(7);
      testList.addLast(5);
      testList.addLast(3);

      final result0 = testList.elementAt(0);
      expect(result0, equals(7));

      final result1 = testList.elementAt(1);
      expect(result1, equals(5));

      final result2 = testList.elementAt(2);
      expect(result2, equals(3));
    });

    test('removeAt', () {
      LinkedList testList = LinkedList();
      testList.addLast(5);
      testList.addLast(6);
      testList.addLast(7);
      testList.removeAt(1);
      final resultLength = testList.length;
      expect(resultLength, equals(2));

      final resultAt = testList.elementAt(1);
      expect(resultAt, equals(7));
    });
  });
}
