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
    return cons(m, fromTo(m+1,n));
}

int foldLeft(int mempty, fn<int(int, int)> f, List xs) {
  int go(int acc, List xs) {
    if (xs == null) {
      return acc;
    } else {
      return go(f(acc, xs.elem), xs.next);
    }
  }
  return go(mempty, xs);
}

int main() {
  List xs = fromTo(1,6);

  fn<int(List)> prod = \int(List xs) -> foldLeft(1, \int(int x, int y) -> x * y, xs);

  int v = prod(xs);
  printInt(v);

  return 0;
}
