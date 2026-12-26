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
(var InputProbability {})
(tset package.loaded "org.allbinary.game.ag.ai.InputProbability" InputProbability)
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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set InputProbability.__index InputProbability)
(set InputProbability.className "InputProbability")
(set InputProbability.javaClassName "org.allbinary.game.ag.ai.InputProbability")
(fn InputProbability._init_fields [self]
  (if (= self.likelyhoodIntegerArray_pInputProbability nil)
    (do
      (set self.likelyhoodIntegerArray_pInputProbability nil)))
  (if (= self.repeatLikelyhoodIntegerArray_pInputProbability nil)
    (do
      (set self.repeatLikelyhoodIntegerArray_pInputProbability nil)))
  (if (= self.max_pInputProbability nil)
    (do
      (set self.max_pInputProbability 0)))
  (if (= self.timeDelayHelper_pInputProbability nil)
    (do
      (set self.timeDelayHelper_pInputProbability nil))))
(fn InputProbability._jinit [self likelyhoodIntegerArray repeatLikelyhoodIntegerArray max timeDelayHelper]
  (InputProbability._init_fields self)
  (set self.likelyhoodIntegerArray_pInputProbability likelyhoodIntegerArray)
  (set self.repeatLikelyhoodIntegerArray_pInputProbability repeatLikelyhoodIntegerArray)
  (set self.max_pInputProbability max)
  (set self.timeDelayHelper_pInputProbability timeDelayHelper)
  self)
(fn InputProbability.new [...]
  (var self (setmetatable {} InputProbability))
  (InputProbability._jinit self ...)
  self)
(fn InputProbability.getLikelyhoodIntegerArray [self]
  self.likelyhoodIntegerArray_pInputProbability)
(fn InputProbability.getRepeatLikelyhoodIntegerArray [self]
  self.repeatLikelyhoodIntegerArray_pInputProbability)
(fn InputProbability.getMax [self]
  self.max_pInputProbability)
(fn InputProbability.getTimeDelayHelper [self]
  self.timeDelayHelper_pInputProbability)
(fn InputProbability.toHashtable [self]
  (var hashtable (: (StdUtil.getInstance) "createHashtable"))
  (hashtable:put InputProbability.INPUT_PROBABILITY self)
  hashtable)
(set InputProbability.INPUT_PROBABILITY (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))
InputProbability

