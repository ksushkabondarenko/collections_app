/// EN: Сontains a node with data and links to neighboring nodes [right] and [left].
///
/// Used to create [first.linked_list] and [last.linked_list]. All fields
/// contain null by default.
///
/// RU: Содержит узел со значением и ссылками на соседние узлы [right] and [left].
///
/// Используется для создания [first.linked_list] и [last.linked_list]. Все поля содержат null по умолчанию.

class Node<T> {
  T? data;
  Node? right;
  Node? left;

  Node(this.data) {
    right = null;
    left = null;
  }
}
