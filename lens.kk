module lens

pub infixr 5 (.:)

// Define the core Lens type.
pub struct lens<s, a>
  getter : (s) -> a
  setter : (s, a) -> s

// Get the value focused by the lens.
pub inline fun view(s : s, l : lens<s, a>) : a
  (l.getter)(s)

// Set the value focused by the lens.
pub inline fun set(s : s, l : lens<s, a>, value : a) : s
  (l.setter)(s, value)

// Modify the value focused by the lens using a function.
pub inline fun over(s : s, l : lens<s, a>, f : (a) -> e a) : e s
  val current = (l.getter)(s)
  val updated = f(current)
  (l.setter)(s, updated)

// Compose two lenses.
pub inline fun compose(l1 : lens<a, b>, l2 : lens<b, c>) : lens<a, c>
  fun get(a) (l2.getter)((l1.getter)(a))
  fun set(a, c)
    val b = (l1.getter)(a)
    val new-b = (l2.setter)(b, c)
    (l1.setter)(a, new-b)
  Lens(get, set)

// Right-associative composition operator.
pub inline fun (.:)(l1 : lens<a, b>, l2 : lens<b, c>) : lens<a, c>
  compose(l1, l2)

// Identity lens.
pub inline fun id() : lens<a, a>
  Lens(fn(x) x) fn(_, x) x

// Lens targeting the first element of a tuple.
pub inline fun t1() : lens<(a, b), a>
  Lens(fst) fn((_, b), new-a) (new-a, b)

// Lens targeting the second element of a tuple.
pub inline fun t2() : lens<(a, b), b>
  Lens(snd) fn((a, _), new-b) (a, new-b)
