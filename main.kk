module main

import lens

struct city
  name       :string
  population :int

fun city/show(City(nm, pl) : city)
  "City(name=" ++ nm ++ ", population=" ++ pl.int/show ++ ")"

val city/lens/name =
  Lens(city/name) fn(c : city, a) c(name=a)

struct address
  city :city

fun address/show(Address(c))
  "Address(city=" ++ c.city/show ++ ")"

val address/lens/city =
  Lens(city) fn(ad :address, a) ad(city=a)

struct person
  name    :string
  age     :int
  address :address

fun person/show(Person(nm, ag, ad))
  "Person(name=" ++ nm ++ ", age=" ++ ag.show ++ ", address=" ++ ad.show ++ ")"

val person/lens/name =
  Lens(person/name) fn(Person(_, ag, ad), a)
    Person(a, ag, ad)

val person/lens/age =
  Lens(person/age) fn(p : person, a) p(age=a)

val person/lens/address =
  Lens(person/address) fn(p : person, a) p(address=a)

fun main ()
  val p1 = Person("Alice", 20, Address(City("New York", 8_000_000)))
  p1.println
  "name: ".pad-right(10).print;     p1.view(name).println
  "age: ".pad-right(10).print;      p1.view(age).println
  "address: ".pad-right(10).print;  p1.view(address).println
  val p2 = p1.set(name, "Bob")
  p2.println
  p2.view(compose(address, city)).println
  p2.view(address .: city).println
  val p3 = p2.set(address .: city .: name, "Boston")
  p3.println
  p3.over(name, to-upper).println
  p3.over(address .: city .: name, fn(n) n ++ "!!!").println
