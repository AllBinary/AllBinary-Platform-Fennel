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
;; package org.allbinary.input.motion.gesture
(var TouchMotionGestureFactory {})
(tset package.loaded "org.allbinary.input.motion.gesture.TouchMotionGestureFactory" TouchMotionGestureFactory)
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
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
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
(set TouchMotionGestureFactory.__index TouchMotionGestureFactory)
(set TouchMotionGestureFactory.className "TouchMotionGestureFactory")
(set TouchMotionGestureFactory.javaClassName "org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
(fn TouchMotionGestureFactory._init_fields [self]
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
  (if (= self.PRESSED nil)
    (do
      (set self.PRESSED nil)))
  (if (= self.RELEASED nil)
    (do
      (set self.RELEASED nil)))
  (if (= self.DIAGONAL_DOWN_RIGHT nil)
    (do
      (set self.DIAGONAL_DOWN_RIGHT nil)))
  (if (= self.DIAGONAL_DOWN_LEFT nil)
    (do
      (set self.DIAGONAL_DOWN_LEFT nil)))
  (if (= self.DIAGONAL_UP_RIGHT nil)
    (do
      (set self.DIAGONAL_UP_RIGHT nil)))
  (if (= self.DIAGONAL_UP_LEFT nil)
    (do
      (set self.DIAGONAL_UP_LEFT nil)))
  (if (= self.SCROLL_UP nil)
    (do
      (set self.SCROLL_UP nil)))
  (if (= self.SCROLL_DOWN nil)
    (do
      (set self.SCROLL_DOWN nil)))
  (if (= self.NO_MOTION nil)
    (do
      (set self.NO_MOTION nil)))
  (if (= self.LAST_MOTION nil)
    (do
      (set self.LAST_MOTION nil))))
(fn TouchMotionGestureFactory.getInstance []
  (if (rawequal TouchMotionGestureFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set TouchMotionGestureFactory.instance_f (TouchMotionGestureFactory.new))))
  TouchMotionGestureFactory.instance_f)
(fn TouchMotionGestureFactory._jinit [self]
  (TouchMotionGestureFactory._init_fields self)
  (var MAX (. (InputFactory.getInstance) "MAX"))
  (set self.LEFT (MotionGestureInput.new (- (band (+ (- MAX 3) 0x80000000) 0xFFFFFFFF) 0x80000000) "Left Touch"))
  (set self.RIGHT (MotionGestureInput.new (- (band (+ (- MAX 4) 0x80000000) 0xFFFFFFFF) 0x80000000) "Right Touch"))
  (set self.UP (MotionGestureInput.new (- (band (+ (- MAX 5) 0x80000000) 0xFFFFFFFF) 0x80000000) "Up Touch"))
  (set self.DOWN (MotionGestureInput.new (- (band (+ (- MAX 6) 0x80000000) 0xFFFFFFFF) 0x80000000) "Down Touch"))
  (set self.PRESSED (MotionGestureInput.new (- (band (+ (- MAX 7) 0x80000000) 0xFFFFFFFF) 0x80000000) "Screen Press"))
  (set self.RELEASED (MotionGestureInput.new (- (band (+ (- MAX 8) 0x80000000) 0xFFFFFFFF) 0x80000000) "Released"))
  (set self.DIAGONAL_DOWN_RIGHT (MotionGestureInput.new (- (band (+ (- MAX 9) 0x80000000) 0xFFFFFFFF) 0x80000000) "Diagonal Dn R"))
  (set self.DIAGONAL_DOWN_LEFT (MotionGestureInput.new (- (band (+ (- MAX 10) 0x80000000) 0xFFFFFFFF) 0x80000000) "Diagonal Dn L"))
  (set self.DIAGONAL_UP_RIGHT (MotionGestureInput.new (- (band (+ (- MAX 11) 0x80000000) 0xFFFFFFFF) 0x80000000) "Diagonal Up R"))
  (set self.DIAGONAL_UP_LEFT (MotionGestureInput.new (- (band (+ (- MAX 12) 0x80000000) 0xFFFFFFFF) 0x80000000) "Diagonal Up L"))
  (set self.SCROLL_UP (MotionGestureInput.new (- (band (+ (- MAX 13) 0x80000000) 0xFFFFFFFF) 0x80000000) "Scroll Up"))
  (set self.SCROLL_DOWN (MotionGestureInput.new (- (band (+ (- MAX 14) 0x80000000) 0xFFFFFFFF) 0x80000000) "Scroll Down"))
  (set self.NO_MOTION (MotionGestureInput.new (- (band (+ (- MAX 2) 0x80000000) 0xFFFFFFFF) 0x80000000) "No Motion"))
  (set self.LAST_MOTION (MotionGestureInput.new (- (band (+ (- MAX 19) 0x80000000) 0xFFFFFFFF) 0x80000000) "Last Motion"))
  self)
(fn TouchMotionGestureFactory.new [...]
  (var self (setmetatable {} TouchMotionGestureFactory))
  (TouchMotionGestureFactory._jinit self ...)
  self)
(set TouchMotionGestureFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
TouchMotionGestureFactory

