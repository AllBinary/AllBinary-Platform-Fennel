;; Generated Code Do Not Modify
;; package org.allbinary.logic.string
(var StringMaker {})
(tset package.loaded "org.allbinary.logic.string.StringMaker" StringMaker)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set StringMaker.__index StringMaker)
(set StringMaker.className "StringMaker")
(set StringMaker.javaClassName "org.allbinary.logic.string.StringMaker")
(fn StringMaker._init_fields [self]
  (if (= self.charArray_pStringMaker nil)
    (do
      (set self.charArray_pStringMaker nil)))
  (if (= self.currentLength_pStringMaker nil)
    (do
      (set self.currentLength_pStringMaker 0))))
(fn StringMaker._jinit [self]
  (StringMaker._init_fields self)
  (set self.charArray_pStringMaker (java_new_array "\0" 20))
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
  (self:ensureCapacity (- (band (+ (+ self.currentLength_pStringMaker stringLength) 0x80000000) 0xFFFFFFFF) 0x80000000))
  ((fn [text first last destination offset]
      (for [index first (- last 1)]
        (tset destination (+ (- (+ offset index) first) 1) (string.sub text (+ index 1) (+ index 1))))) string_ 0 stringLength self.charArray_pStringMaker self.currentLength_pStringMaker)
  (set self.currentLength_pStringMaker (- (band (+ (+ self.currentLength_pStringMaker stringLength) 0x80000000) 0xFFFFFFFF) 0x80000000))
  self)
(fn StringMaker.appendchar [self c]
  (self:ensureCapacity (- (band (+ (+ self.currentLength_pStringMaker 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (do
    (var (java_a java_i) (values self.charArray_pStringMaker ((fn []
      (var java_v self.currentLength_pStringMaker)
      (set self.currentLength_pStringMaker (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
    (tset java_a (+ java_i 1) c))
  self)
(fn StringMaker.appendCharArray [self charArray start end_]
  (self:ensureCapacity (- (band (+ (+ self.currentLength_pStringMaker (- end_ start)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (for [index start (- end_ 1)]
    (do
      (var (java_a java_i) (values self.charArray_pStringMaker ((fn []
      (var java_v self.currentLength_pStringMaker)
      (set self.currentLength_pStringMaker (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
      (tset java_a (+ java_i 1) (. charArray (+ index 1)))))
  self)
(fn StringMaker.appendbyte [self b]
  (self:append ((. (require "java.lang.Integer") "toString") b))
  self)
(fn StringMaker.appendshort [self b]
  (self:append ((. (require "java.lang.Integer") "toString") b))
  self)
(fn StringMaker.appendint [self i]
  (self:append ((. (require "java.lang.Integer") "toString") i))
  self)
(fn StringMaker.appendlong [self l]
  (self:append ((. (require "java.lang.Long") "toString") l))
  self)
(fn StringMaker.appendfloat [self f]
  (var f f)
  (set f (+ f 0.0))
  (self:append ((. (require "java.lang.Float") "toString") f))
  self)
(fn StringMaker.appendboolean [self bool]
  (if bool
    (do
      (self:ensureCapacity (- (band (+ (+ self.currentLength_pStringMaker 4) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (do
        (var (java_a java_i) (values self.charArray_pStringMaker ((fn []
      (var java_v self.currentLength_pStringMaker)
      (set self.currentLength_pStringMaker (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
        (tset java_a (+ java_i 1) "t"))
      (do
        (var (java_a java_i) (values self.charArray_pStringMaker ((fn []
      (var java_v self.currentLength_pStringMaker)
      (set self.currentLength_pStringMaker (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
        (tset java_a (+ java_i 1) "r"))
      (do
        (var (java_a java_i) (values self.charArray_pStringMaker ((fn []
      (var java_v self.currentLength_pStringMaker)
      (set self.currentLength_pStringMaker (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
        (tset java_a (+ java_i 1) "u"))
      (do
        (var (java_a java_i) (values self.charArray_pStringMaker ((fn []
      (var java_v self.currentLength_pStringMaker)
      (set self.currentLength_pStringMaker (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
        (tset java_a (+ java_i 1) "e")))
    (do
      (self:ensureCapacity (- (band (+ (+ self.currentLength_pStringMaker 5) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (do
        (var (java_a java_i) (values self.charArray_pStringMaker ((fn []
      (var java_v self.currentLength_pStringMaker)
      (set self.currentLength_pStringMaker (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
        (tset java_a (+ java_i 1) "f"))
      (do
        (var (java_a java_i) (values self.charArray_pStringMaker ((fn []
      (var java_v self.currentLength_pStringMaker)
      (set self.currentLength_pStringMaker (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
        (tset java_a (+ java_i 1) "a"))
      (do
        (var (java_a java_i) (values self.charArray_pStringMaker ((fn []
      (var java_v self.currentLength_pStringMaker)
      (set self.currentLength_pStringMaker (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
        (tset java_a (+ java_i 1) "l"))
      (do
        (var (java_a java_i) (values self.charArray_pStringMaker ((fn []
      (var java_v self.currentLength_pStringMaker)
      (set self.currentLength_pStringMaker (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
        (tset java_a (+ java_i 1) "s"))
      (do
        (var (java_a java_i) (values self.charArray_pStringMaker ((fn []
      (var java_v self.currentLength_pStringMaker)
      (set self.currentLength_pStringMaker (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
        (tset java_a (+ java_i 1) "e"))))
  self)
(fn StringMaker.ensureCapacity [self minSize]
  (var oldCapacity (or self.charArray_pStringMaker.n (length self.charArray_pStringMaker)))
  (if (> minSize oldCapacity)
    (do
      (var newCapacity (- (band (+ (* oldCapacity 3) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (if (< newCapacity minSize)
        (do
          (set newCapacity minSize)))
      (var copy (java_new_array "\0" newCapacity))
      (var min (self:min (or self.charArray_pStringMaker.n (length self.charArray_pStringMaker)) newCapacity))
      (table.move self.charArray_pStringMaker (+ 0 1) (+ 0 min) (+ 0 1) copy)
      (set self.charArray_pStringMaker copy))))
(fn StringMaker.min [self value value2]
  ((fn []
      (if (<= value value2)
        (do
          value)
        (do
          value2)))))
(fn StringMaker.delete [self start end_]
  (set self.currentLength_pStringMaker (- (band (+ (- self.currentLength_pStringMaker (- end_ start)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  self)
(tset StringMaker "length" (fn [self]
  self.currentLength_pStringMaker))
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
      (table.concat parts)) self.charArray_pStringMaker 0 self.currentLength_pStringMaker))
(do
  (set StringMaker.__tostring (fn [self]
      (self:toString))))
StringMaker

