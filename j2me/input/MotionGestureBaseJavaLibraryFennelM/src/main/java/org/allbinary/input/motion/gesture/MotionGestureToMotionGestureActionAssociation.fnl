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
(var MotionGestureToMotionGestureActionAssociation {})
(tset package.loaded "org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation" MotionGestureToMotionGestureActionAssociation)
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
(var CompleteMotionGestureInputEvent (java_lazy "org.allbinary.game.input.CompleteMotionGestureInputEvent"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set MotionGestureToMotionGestureActionAssociation.__index MotionGestureToMotionGestureActionAssociation)
(set MotionGestureToMotionGestureActionAssociation.className "MotionGestureToMotionGestureActionAssociation")
(set MotionGestureToMotionGestureActionAssociation.javaClassName "org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation")
(fn MotionGestureToMotionGestureActionAssociation._init_fields [self]
  (if (= self.list_pMotionGestureToMotionGestureActionAssociation nil)
    (do
      (set self.list_pMotionGestureToMotionGestureActionAssociation nil)))
  (if (= self.motionGestureAction_pMotionGestureToMotionGestureActionAssociation nil)
    (do
      (set self.motionGestureAction_pMotionGestureToMotionGestureActionAssociation nil))))
(fn MotionGestureToMotionGestureActionAssociation._jinit [self list_jf commandAction]
  (MotionGestureToMotionGestureActionAssociation._init_fields self)
  (set self.list_pMotionGestureToMotionGestureActionAssociation list_jf)
  (set self.motionGestureAction_pMotionGestureToMotionGestureActionAssociation commandAction)
  self)
(fn MotionGestureToMotionGestureActionAssociation.new [...]
  (var self (setmetatable {} MotionGestureToMotionGestureActionAssociation))
  (MotionGestureToMotionGestureActionAssociation._jinit self ...)
  self)
(fn MotionGestureToMotionGestureActionAssociation.getMotionGesture [self]
  self.list_pMotionGestureToMotionGestureActionAssociation)
(fn MotionGestureToMotionGestureActionAssociation.setMotionGestures [self list_jf]
  (set self.list_pMotionGestureToMotionGestureActionAssociation list_jf))
(fn MotionGestureToMotionGestureActionAssociation.getCommandAction [self]
  self.motionGestureAction_pMotionGestureToMotionGestureActionAssociation)
(fn MotionGestureToMotionGestureActionAssociation.setMotionGestureAction [self commandAction]
  (set self.motionGestureAction_pMotionGestureToMotionGestureActionAssociation commandAction))
(fn MotionGestureToMotionGestureActionAssociation.isMotionGestureArrayEquals [self aList]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var size (aList:size))
  (if (not (rawequal (self.list_pMotionGestureToMotionGestureActionAssociation:size) size))
    (do
      false)
    (do
      (for [i (- size 1) 0 (- 1) &until jf_ret_22]
        (if (not (rawequal (. aList.objectArray (+ i 1)) (. self.list_pMotionGestureToMotionGestureActionAssociation.objectArray (+ i 1))))
          (do
            (set jf_ret_22 true) (set jf_val_22 false))))
      (if jf_ret_22 jf_val_22
        (do
        true)))))
MotionGestureToMotionGestureActionAssociation

