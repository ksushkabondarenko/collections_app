/// Сontains a node with data and links to neighboring nodes [right] and [left].
///
/// Used to create [first.linked_list] and [last.linked_list]. All fields
/// contain null by default.

class Node<T> {
  T? data;
  Node? right;
  Node? left;

  Node(this.data) {
    right = null;
    left = null;
  }
}
