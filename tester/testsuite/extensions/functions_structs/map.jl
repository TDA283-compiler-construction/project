struct List {
  int elem;
  List next;
};

int head (List xs) {
  return xs.elem;
}

List cons (int x, List xs) {
  List n;
  n = new List;
  n.elem = x;
  n.next = xs;
  return n;
}

List fromTo (int m, int n) {
  if (m>n)
    return null;
  else 
    return cons(m,fromTo (m+1,n));
}

List map(List xs, fn<int(int)> f) {
  if (xs == null) {
    return null;
  } else {
    return cons(f(xs.elem), map(xs.next, f));
  }
}

void printList(List xs) {
  while (xs != null) {
    printInt(xs.elem);
    xs = xs.next;
  }
}

int main() {
  List xs = fromTo(1,5);
  List ys = map(xs, \int(int x) -> x * 2);
  printList(xs);
  printList(ys);

  return 0;
}
