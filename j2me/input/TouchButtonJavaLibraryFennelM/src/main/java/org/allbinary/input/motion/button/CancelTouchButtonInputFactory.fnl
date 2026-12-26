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
;; package org.allbinary.input.motion.button
(var CancelTouchButtonInputFactory {})
(tset package.loaded "org.allbinary.input.motion.button.CancelTouchButtonInputFactory" CancelTouchButtonInputFactory)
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
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var BasicTouchInputFactory (java_lazy "org.allbinary.input.motion.button.BasicTouchInputFactory"))
(var TouchButtonInput (java_lazy "org.allbinary.input.motion.button.TouchButtonInput"))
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
(set CancelTouchButtonInputFactory.__index CancelTouchButtonInputFactory)
(set CancelTouchButtonInputFactory.className "CancelTouchButtonInputFactory")
(set CancelTouchButtonInputFactory.javaClassName "org.allbinary.input.motion.button.CancelTouchButtonInputFactory")
(fn CancelTouchButtonInputFactory._init_fields [self]
  (set self.cancelInputArray_pCancelTouchButtonInputFactory (java_new_array nil (. (InputFactory.getInstance) "MAX"))))
(fn CancelTouchButtonInputFactory.getInstance []
  (if (rawequal CancelTouchButtonInputFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set CancelTouchButtonInputFactory.instance_f (CancelTouchButtonInputFactory.new))))
  CancelTouchButtonInputFactory.instance_f)
(fn CancelTouchButtonInputFactory._jinit [self]
  (CancelTouchButtonInputFactory._init_fields self)
  (var basicTouchInputFactory (BasicTouchInputFactory.getInstance))
  (for [index (- (or self.cancelInputArray_pCancelTouchButtonInputFactory.n (length self.cancelInputArray_pCancelTouchButtonInputFactory)) 1) 0 (- 1)]
    (tset self.cancelInputArray_pCancelTouchButtonInputFactory (+ index 1) basicTouchInputFactory.NONE))
  (do
    (var (java_a java_i) (values self.cancelInputArray_pCancelTouchButtonInputFactory (basicTouchInputFactory.UP:getSourceId)))
    (tset java_a (+ java_i 1) basicTouchInputFactory.DOWN))
  (do
    (var (java_a java_i) (values self.cancelInputArray_pCancelTouchButtonInputFactory (basicTouchInputFactory.DOWN:getSourceId)))
    (tset java_a (+ java_i 1) basicTouchInputFactory.UP))
  (do
    (var (java_a java_i) (values self.cancelInputArray_pCancelTouchButtonInputFactory (basicTouchInputFactory.LEFT:getSourceId)))
    (tset java_a (+ java_i 1) basicTouchInputFactory.RIGHT))
  (do
    (var (java_a java_i) (values self.cancelInputArray_pCancelTouchButtonInputFactory (basicTouchInputFactory.RIGHT:getSourceId)))
    (tset java_a (+ java_i 1) basicTouchInputFactory.LEFT))
  self)
(fn CancelTouchButtonInputFactory.new [...]
  (var self (setmetatable {} CancelTouchButtonInputFactory))
  (CancelTouchButtonInputFactory._jinit self ...)
  self)
(fn CancelTouchButtonInputFactory.getCancel [self touchButtonInput]
  (. self.cancelInputArray_pCancelTouchButtonInputFactory (+ (touchButtonInput:getSourceId) 1)))
(set CancelTouchButtonInputFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
CancelTouchButtonInputFactory

