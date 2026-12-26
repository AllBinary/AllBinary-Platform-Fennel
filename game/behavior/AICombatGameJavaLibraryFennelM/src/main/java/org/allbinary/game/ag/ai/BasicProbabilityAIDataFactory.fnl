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
;; package org.allbinary.game.ag.ai
(var BasicProbabilityAIDataFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.BasicProbabilityAIDataFactory" BasicProbabilityAIDataFactory)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var NoTimeDelayHelper (java_lazy "org.allbinary.time.NoTimeDelayHelper"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var InputProbability (java_lazy "org.allbinary.game.ag.ai.InputProbability"))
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
(set BasicProbabilityAIDataFactory.__index BasicProbabilityAIDataFactory)
(set BasicProbabilityAIDataFactory.className "BasicProbabilityAIDataFactory")
(set BasicProbabilityAIDataFactory.javaClassName "org.allbinary.game.ag.ai.BasicProbabilityAIDataFactory")
(fn BasicProbabilityAIDataFactory._jinit [self]
  self)
(fn BasicProbabilityAIDataFactory.new []
  (BasicProbabilityAIDataFactory._jinit (setmetatable {} BasicProbabilityAIDataFactory)))
(fn BasicProbabilityAIDataFactory.getInstance [self]
  (var likelyhoodIntegerArray (java_new_array nil (- (band (+ (+ Canvas.KEY_NUM9 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (tset (. likelyhoodIntegerArray (+ Canvas.UP 1)) 1 (smallIntegerSingletonFactory:getAt 0))
  (tset (. likelyhoodIntegerArray (+ Canvas.UP 1)) 2 (smallIntegerSingletonFactory:getAt 10))
  (tset (. likelyhoodIntegerArray (+ Canvas.DOWN 1)) 1 (smallIntegerSingletonFactory:getAt 10))
  (tset (. likelyhoodIntegerArray (+ Canvas.DOWN 1)) 2 (smallIntegerSingletonFactory:getAt 14))
  (tset (. likelyhoodIntegerArray (+ Canvas.LEFT 1)) 1 (smallIntegerSingletonFactory:getAt 14))
  (tset (. likelyhoodIntegerArray (+ Canvas.LEFT 1)) 2 (smallIntegerSingletonFactory:getAt 18))
  (tset (. likelyhoodIntegerArray (+ Canvas.RIGHT 1)) 1 (smallIntegerSingletonFactory:getAt 18))
  (tset (. likelyhoodIntegerArray (+ Canvas.RIGHT 1)) 2 (smallIntegerSingletonFactory:getAt 22))
  (tset (. likelyhoodIntegerArray (+ Canvas.KEY_NUM7 1)) 1 (smallIntegerSingletonFactory:getAt 22))
  (tset (. likelyhoodIntegerArray (+ Canvas.KEY_NUM7 1)) 2 (smallIntegerSingletonFactory:getAt 26))
  (tset (. likelyhoodIntegerArray (+ Canvas.KEY_NUM9 1)) 1 (smallIntegerSingletonFactory:getAt 26))
  (tset (. likelyhoodIntegerArray (+ Canvas.KEY_NUM9 1)) 2 (smallIntegerSingletonFactory:getAt 30))
  (tset (. likelyhoodIntegerArray (+ Canvas.KEY_NUM1 1)) 1 (smallIntegerSingletonFactory:getAt 30))
  (tset (. likelyhoodIntegerArray (+ Canvas.KEY_NUM1 1)) 2 (smallIntegerSingletonFactory:getAt 40))
  (var repeatLikelyhoodIntegerArray (java_new_array nil (- (band (+ (+ Canvas.KEY_NUM9 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.UP 1) (smallIntegerSingletonFactory:getAt 0))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.DOWN 1) (smallIntegerSingletonFactory:getAt 0))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.LEFT 1) (smallIntegerSingletonFactory:getAt 0))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.RIGHT 1) (smallIntegerSingletonFactory:getAt 0))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.KEY_NUM7 1) (smallIntegerSingletonFactory:getAt 0))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.KEY_NUM9 1) (smallIntegerSingletonFactory:getAt 0))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.KEY_NUM1 1) (smallIntegerSingletonFactory:getAt 10))
  (var inputProbability (InputProbability.new likelyhoodIntegerArray repeatLikelyhoodIntegerArray 42 NoTimeDelayHelper.SINGLETON))
  (inputProbability:toHashtable))
BasicProbabilityAIDataFactory

