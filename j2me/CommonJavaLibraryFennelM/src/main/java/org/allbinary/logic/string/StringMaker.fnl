;; Generated Code Do Not Modify
;; package org.allbinary.logic.string
(var StringMaker {})
(tset package.loaded "org.allbinary.logic.string.StringMaker" StringMaker)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set StringMaker.__index StringMaker)
(set StringMaker.className "StringMaker")
(set StringMaker.javaClassName "org.allbinary.logic.string.StringMaker")
(fn StringMaker._init_fields [self]
  (if (= self.charArray nil)
    (do
      (set self.charArray nil)))
  (if (= self.currentLength nil)
    (do
      (set self.currentLength 0))))
(fn StringMaker._jinit [self]
  (StringMaker._init_fields self)
  (set self.charArray (java_new_array "\0" 20))
  self)
(fn StringMaker.new [...]
  (var self (setmetatable {} StringMaker))
  (StringMaker._jinit self ...)
  self)
(fn StringMaker.append [self string_]
  (var string_ string_)
  (if (= string_ nil)
    (do
      (set string_ "null")))
  (var stringLength (length string_))
  (self:ensureCapacity (+ self.currentLength stringLength))
  ((fn [text first last destination offset]
      (for [index first (- last 1)]
        (tset destination (+ (- (+ offset index) first) 1) (string.sub text (+ index 1) (+ index 1))))) string_ 0 stringLength self.charArray self.currentLength)
  (set self.currentLength (+ self.currentLength stringLength))
  self)
(fn StringMaker.appendchar [self c]
  (self:ensureCapacity (+ self.currentLength 1))
  (tset self.charArray (+ ((fn []
      (var value self.currentLength)
      (set self.currentLength (+ value 1))
      value)) 1) c)
  self)
(fn StringMaker.appendCharArray [self charArray start end_]
  (self:ensureCapacity (+ self.currentLength (- end_ start)))
  (for [index start (- end_ 1)]
    (tset self.charArray (+ ((fn []
      (var value self.currentLength)
      (set self.currentLength (+ value 1))
      value)) 1) (. charArray (+ index 1))))
  self)
(fn StringMaker.appendbyte [self b]
  (self:append (tostring b))
  self)
(fn StringMaker.appendshort [self b]
  (self:append (tostring b))
  self)
(fn StringMaker.appendint [self i]
  (self:append (tostring i))
  self)
(fn StringMaker.appendlong [self l]
  (self:append (tostring l))
  self)
(fn StringMaker.appendfloat [self f]
  (self:append (tostring f))
  self)
(fn StringMaker.appendboolean [self bool]
  (if bool
    (do
      (self:ensureCapacity (+ self.currentLength 4))
      (tset self.charArray (+ ((fn []
      (var value self.currentLength)
      (set self.currentLength (+ value 1))
      value)) 1) "t")
      (tset self.charArray (+ ((fn []
      (var value self.currentLength)
      (set self.currentLength (+ value 1))
      value)) 1) "r")
      (tset self.charArray (+ ((fn []
      (var value self.currentLength)
      (set self.currentLength (+ value 1))
      value)) 1) "u")
      (tset self.charArray (+ ((fn []
      (var value self.currentLength)
      (set self.currentLength (+ value 1))
      value)) 1) "e"))
    (do
      (self:ensureCapacity (+ self.currentLength 5))
      (tset self.charArray (+ ((fn []
      (var value self.currentLength)
      (set self.currentLength (+ value 1))
      value)) 1) "f")
      (tset self.charArray (+ ((fn []
      (var value self.currentLength)
      (set self.currentLength (+ value 1))
      value)) 1) "a")
      (tset self.charArray (+ ((fn []
      (var value self.currentLength)
      (set self.currentLength (+ value 1))
      value)) 1) "l")
      (tset self.charArray (+ ((fn []
      (var value self.currentLength)
      (set self.currentLength (+ value 1))
      value)) 1) "s")
      (tset self.charArray (+ ((fn []
      (var value self.currentLength)
      (set self.currentLength (+ value 1))
      value)) 1) "e")))
  self)
(fn StringMaker.ensureCapacity [self minSize]
  (var oldCapacity (or self.charArray.n (length self.charArray)))
  (if (> minSize oldCapacity)
    (do
      (var newCapacity (* oldCapacity 3))
      (if (< newCapacity minSize)
        (do
          (set newCapacity minSize)))
      (var copy (java_new_array "\0" newCapacity))
      (var min (self:min (or self.charArray.n (length self.charArray)) newCapacity))
      (table.move self.charArray (+ 0 1) (+ 0 min) (+ 0 1) copy)
      (set self.charArray copy))))
(fn StringMaker.min [self value value2]
  ((fn []
      (if (<= value value2)
        (do
          value)
        (do
          value2)))))
(fn StringMaker.delete [self start end_]
  (set self.currentLength (- self.currentLength (- end_ start)))
  self)
(tset StringMaker "length" (fn [self]
  self.currentLength))
(fn StringMaker.toString [self]
  ((fn [value offset count]
      (var parts {})
      (for [index (+ offset 1) (+ offset count)]
        (var item (. value index))
        (if (= (type item) "string")
          (do
            (tset parts (+ (length parts) 1) item))
          (do
            (tset parts (+ (length parts) 1) (string.char (band item 0xFF))))))
      (table.concat parts)) self.charArray 0 self.currentLength))
(do
  (set StringMaker.__tostring (fn [self]
      (self:toString))))
StringMaker

