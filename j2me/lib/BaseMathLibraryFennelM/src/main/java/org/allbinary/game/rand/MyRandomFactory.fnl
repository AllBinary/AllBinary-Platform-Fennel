;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.rand
(var MyRandomFactory {})
(tset package.loaded "org.allbinary.game.rand.MyRandomFactory" MyRandomFactory)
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
(var Random (java_lazy "java.util.Random"))
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var MathUtil (java_lazy "org.allbinary.logic.math.MathUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set MyRandomFactory.__index MyRandomFactory)
(set MyRandomFactory.className "MyRandomFactory")
(set MyRandomFactory.javaClassName "org.allbinary.game.rand.MyRandomFactory")
(fn MyRandomFactory._init_fields [self]
  (set self.mathUtil_pMyRandomFactory (MathUtil.getInstance))
  (if (= self.rand_pMyRandomFactory nil)
    (do
      (set self.rand_pMyRandomFactory nil))))
(fn MyRandomFactory.getInstance []
  MyRandomFactory.instance_f)
(fn MyRandomFactory._jinit [self]
  (MyRandomFactory._init_fields self)
  (set self.rand_pMyRandomFactory (Random.new ((. (require "java.lang.System") "currentTimeMillis"))))
  self)
(fn MyRandomFactory.new [...]
  (var self (setmetatable {} MyRandomFactory))
  (MyRandomFactory._jinit self ...)
  self)
(fn MyRandomFactory.setSeed [self seed]
  (set self.rand_pMyRandomFactory (Random.new seed)))
(fn MyRandomFactory.getNextInt [self range]
  (var div (- (band (+ (+ (pick-values 1 (java_idiv (. (require "java.lang.Integer") "MAX_VALUE") range)) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (pick-values 1 (java_idiv (self.rand_pMyRandomFactory:nextInt) div)))
(fn MyRandomFactory.getAbsoluteNextInt [self range]
  (self.mathUtil_pMyRandomFactory:abs (self:getNextInt range)))
(fn MyRandomFactory.getAbsoluteNextIntAllowZero [self range]
  (if (rawequal range 0)
    (do
      0)
    (do
      (self.mathUtil_pMyRandomFactory:abs (self:getNextInt range)))))
(fn MyRandomFactory.shuffle [self intArray]
  (self:shuffleTotal intArray (- (band (+ (* (or intArray.n (length intArray)) 7) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(fn MyRandomFactory.shuffleTotal [self intArray shuffleTotal]
  (var size (or intArray.n (length intArray)))
  (var randomIndex 0)
  (var randomIndex2 0)
  (var value 0)
  (for [index 0 (- shuffleTotal 1)]
    (set randomIndex (self:getAbsoluteNextIntAllowZero size))
    (set randomIndex2 (self:getAbsoluteNextIntAllowZero size))
    (set value (. intArray (+ randomIndex 1)))
    (tset intArray (+ randomIndex 1) (. intArray (+ randomIndex2 1)))
    (tset intArray (+ randomIndex2 1) value)))
(fn MyRandomFactory.shuffle2 [self intArray intArray2]
  (self:shuffle2Total intArray intArray2 (- (band (+ (* (or intArray.n (length intArray)) 7) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(fn MyRandomFactory.shuffle2Total [self intArray intArray2 shuffleTotal]
  (var size (or intArray.n (length intArray)))
  (var randomIndex 0)
  (var randomIndex2 0)
  (var value 0)
  (var value2 0)
  (for [index 0 (- shuffleTotal 1)]
    (set randomIndex (self:getAbsoluteNextIntAllowZero size))
    (set randomIndex2 (self:getAbsoluteNextIntAllowZero size))
    (set value (. intArray (+ randomIndex 1)))
    (set value2 (. intArray2 (+ randomIndex 1)))
    (tset intArray (+ randomIndex 1) (. intArray (+ randomIndex2 1)))
    (tset intArray (+ randomIndex2 1) value)
    (tset intArray2 (+ randomIndex 1) (. intArray2 (+ randomIndex2 1)))
    (tset intArray2 (+ randomIndex2 1) value2)))
(fn MyRandomFactory.main [args]
  (var randomFactory (MyRandomFactory.getInstance))
  (var stringBuilder (StringMaker.new))
  (var commonSeps (CommonSeps.getInstance))
  (var size2 100)
  (for [index 0 (- size2 1)]
    (: (stringBuilder:appendint (randomFactory:getAbsoluteNextInt 3)) "append" commonSeps.COMMA))
  (print ((. (require "allbinary_java") "to_string") stringBuilder))
  (stringBuilder:delete 0 (: stringBuilder "length"))
  (var intArray (java_typed_array "I" (java_new_array 0 52)))
  (var intArray2 (java_typed_array "I" (java_new_array 0 52)))
  (var size (or intArray.n (length intArray)))
  (for [index 0 (- size 1)]
    (tset intArray (+ index 1) index)
    (tset intArray2 (+ index 1) index))
  (randomFactory:shuffle2 intArray intArray2)
  (for [index 0 (- size 1)]
    (: (stringBuilder:appendint (. intArray (+ index 1))) "append" commonSeps.COMMA))
  (print ((. (require "allbinary_java") "to_string") stringBuilder))
  (stringBuilder:delete 0 (: stringBuilder "length"))
  (for [index 0 (- size 1)]
    (: (stringBuilder:appendint (. intArray2 (+ index 1))) "append" commonSeps.COMMA))
  (print ((. (require "allbinary_java") "to_string") stringBuilder))
  (var found false)
  (for [index 0 (- size 1)]
    (set found false)
    (for [index2 0 (- size 1)]
      (if (rawequal (. intArray (+ index2 1)) index)
        (do
          (set found true))))
    (if (not found)
      (do
        (error ((. (require "java.lang.RuntimeException") "new")) 0)))))
(set MyRandomFactory.instance_f (MyRandomFactory.new))
MyRandomFactory

