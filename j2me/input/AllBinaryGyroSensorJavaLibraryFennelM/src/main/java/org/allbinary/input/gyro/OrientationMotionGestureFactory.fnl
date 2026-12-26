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
;; package org.allbinary.input.gyro
(var OrientationMotionGestureFactory {})
(tset package.loaded "org.allbinary.input.gyro.OrientationMotionGestureFactory" OrientationMotionGestureFactory)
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
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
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
(set OrientationMotionGestureFactory.__index OrientationMotionGestureFactory)
(set OrientationMotionGestureFactory.className "OrientationMotionGestureFactory")
(set OrientationMotionGestureFactory.javaClassName "org.allbinary.input.gyro.OrientationMotionGestureFactory")
(fn OrientationMotionGestureFactory._init_fields [self]
  (if (= self.LEFT nil)
    (do
      (set self.LEFT nil)))
  (if (= self.RIGHT nil)
    (do
      (set self.RIGHT nil)))
  (if (= self.UP nil)
    (do
      (set self.UP nil)))
  (if (= self.DOWN nil)
    (do
      (set self.DOWN nil)))
  (if (= self.ROLL_LEFT nil)
    (do
      (set self.ROLL_LEFT nil)))
  (if (= self.ROLL_RIGHT nil)
    (do
      (set self.ROLL_RIGHT nil))))
(fn OrientationMotionGestureFactory.getInstance []
  (if (rawequal OrientationMotionGestureFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set OrientationMotionGestureFactory.instance_f (OrientationMotionGestureFactory.new))))
  OrientationMotionGestureFactory.instance_f)
(fn OrientationMotionGestureFactory._jinit [self]
  (OrientationMotionGestureFactory._init_fields self)
  (var MAX (. (InputFactory.getInstance) "MAX"))
  (set self.LEFT (MotionGestureInput.new (- (band (+ (- MAX 20) 0x80000000) 0xFFFFFFFF) 0x80000000) "Left Orient"))
  (set self.RIGHT (MotionGestureInput.new (- (band (+ (- MAX 21) 0x80000000) 0xFFFFFFFF) 0x80000000) "Right Orient"))
  (set self.UP (MotionGestureInput.new (- (band (+ (- MAX 22) 0x80000000) 0xFFFFFFFF) 0x80000000) "Up Orient"))
  (set self.DOWN (MotionGestureInput.new (- (band (+ (- MAX 23) 0x80000000) 0xFFFFFFFF) 0x80000000) "Down Orient"))
  (set self.ROLL_LEFT (MotionGestureInput.new (- (band (+ (- MAX 24) 0x80000000) 0xFFFFFFFF) 0x80000000) "Roll Left"))
  (set self.ROLL_RIGHT (MotionGestureInput.new (- (band (+ (- MAX 25) 0x80000000) 0xFFFFFFFF) 0x80000000) "Roll Right"))
  self)
(fn OrientationMotionGestureFactory.new [...]
  (var self (setmetatable {} OrientationMotionGestureFactory))
  (OrientationMotionGestureFactory._jinit self ...)
  self)
(set OrientationMotionGestureFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
OrientationMotionGestureFactory

