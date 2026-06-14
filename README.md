# Koka Lens

A minimal implementation of functional lenses for the Koka programming language,
supporting basic getter/setter operations, modifiers, and composition.

## Files

- `lens.kk`: The core library module.
- `main.kk`: An example file demonstrating usage.

## Basic Usage

### 1. Define your data and lenses

```kk
import lens

struct point
  x : int
  y : int

// Define a lens for the 'x' field
// with explicit type annotations
// (manually for now until koka support metaprogramming)
val point/lens/x : lens<point, int> =
  Lens(point/x) fn(p : point, new-x : int) p(x = new-x)
```

### 2. View, Set, and Modify

```kk
fun example()
  val p = Point(10, 20)

  // Read a value
  val current-x = p.view(x) // 10

  // Update a value
  val p2 = p.set(x, 42)     // Point(42, 20)

  // Modify with a function
  val p3 = p2.over(x, fn(v) v + 1) // Point(43, 20)
```

### 3. Compose Lenses

Use the `.:` operator to compose lenses to focus on nested structures:

```kk
struct line
  start : point
  end   : point

val line/lens/start =
  Lens(line/start) fn(l : line, s) l(start = s)

fun nested-example()
  val line = Line(Point(0, 0), Point(10, 10))

  // Focuses on the 'x' coordinate of the start point
  val start-x-lens = start .: x

  val updated-line = line.set(start-x-lens, 5)
  //or
  val updated-line = line.set(start .: x, 5)
```

## API Reference

- `view(s, lens)`: Retrieves the focused value from the source.
- `set(s, lens, value)`: Updates the focused value in the source, returning a
  new source.
- `over(s, lens, f)`: Modifies the focused value using the function `f`.
  Supports effectful operations.
- `compose(lens1, lens2)` (or `lens1 .: lens2`): Composes two lenses to access
  nested properties.
- `id()`: The identity lens.
- `t1()`, `t2()`: Utility lenses for the first and second elements of tuples.
