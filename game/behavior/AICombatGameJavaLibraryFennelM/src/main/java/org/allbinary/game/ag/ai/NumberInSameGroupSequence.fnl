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
(var NumberInSameGroupSequence {})
(tset package.loaded "org.allbinary.game.ag.ai.NumberInSameGroupSequence" NumberInSameGroupSequence)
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
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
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
(set NumberInSameGroupSequence.__index NumberInSameGroupSequence)
(set NumberInSameGroupSequence.className "NumberInSameGroupSequence")
(set NumberInSameGroupSequence.javaClassName "org.allbinary.game.ag.ai.NumberInSameGroupSequence")
(fn NumberInSameGroupSequence._init_fields [self]
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE nil))))
(fn NumberInSameGroupSequence.getInstance []
  (NumberInSameGroupSequence.new))
(fn NumberInSameGroupSequence._jinit [self]
  (NumberInSameGroupSequence._init_fields self)
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO (smallIntegerSingletonFactory:getAt 100))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE (smallIntegerSingletonFactory:getAt 101))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO (smallIntegerSingletonFactory:getAt 102))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE (smallIntegerSingletonFactory:getAt 103))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR (smallIntegerSingletonFactory:getAt 104))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE (smallIntegerSingletonFactory:getAt 105))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX (smallIntegerSingletonFactory:getAt 106))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN (smallIntegerSingletonFactory:getAt 107))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT (smallIntegerSingletonFactory:getAt 108))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE (smallIntegerSingletonFactory:getAt 109))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE [self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE])
  self)
(fn NumberInSameGroupSequence.new [...]
  (var self (setmetatable {} NumberInSameGroupSequence))
  (NumberInSameGroupSequence._jinit self ...)
  self)
NumberInSameGroupSequence

