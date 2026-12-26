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
(var MirrorMotionGestureEventUtil {})
(tset package.loaded "org.allbinary.input.motion.gesture.MirrorMotionGestureEventUtil" MirrorMotionGestureEventUtil)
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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var MotionEventCircularPool (java_lazy "org.allbinary.input.motion.gesture.observer.MotionEventCircularPool"))
(var MotionGestureEvent (java_lazy "org.allbinary.input.motion.gesture.observer.MotionGestureEvent"))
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
(set MirrorMotionGestureEventUtil.__index MirrorMotionGestureEventUtil)
(set MirrorMotionGestureEventUtil.className "MirrorMotionGestureEventUtil")
(set MirrorMotionGestureEventUtil.javaClassName "org.allbinary.input.motion.gesture.MirrorMotionGestureEventUtil")
(fn MirrorMotionGestureEventUtil._init_fields [self]
  (if (= self.motionEventCircularPool_pMirrorMotionGestureEventUtil nil)
    (do
      (set self.motionEventCircularPool_pMirrorMotionGestureEventUtil nil))))
(fn MirrorMotionGestureEventUtil._jinit [self]
  (MirrorMotionGestureEventUtil._init_fields self)
  (set self.motionEventCircularPool_pMirrorMotionGestureEventUtil (MotionEventCircularPool.createPool (. (require "java.lang.Integer") "MAX_VALUE")))
  self)
(fn MirrorMotionGestureEventUtil.new [...]
  (var self (setmetatable {} MirrorMotionGestureEventUtil))
  (MirrorMotionGestureEventUtil._jinit self ...)
  self)
(fn MirrorMotionGestureEventUtil.mirrorVerticle [self motionGestureEvent halfWidth]
  (var event (self.motionEventCircularPool_pMirrorMotionGestureEventUtil:getInstance (motionGestureEvent:getMotionGesture)))
  (var previousNewX (self:getNewX (: (motionGestureEvent:getPreviousPoint) "getX") halfWidth))
  (var currentNewX (self:getNewX (: (motionGestureEvent:getCurrentPoint) "getX") halfWidth))
  (var pointFactory (PointFactory.getInstance))
  (var mirroredPreviousPoint (pointFactory:createXY previousNewX (: (motionGestureEvent:getPreviousPoint) "getY")))
  (var mirroredCurrentPoint (pointFactory:createXY currentNewX (: (motionGestureEvent:getCurrentPoint) "getY")))
  (event:setPreviousPoint mirroredPreviousPoint)
  (event:setCurrentPoint mirroredCurrentPoint)
  event)
(fn MirrorMotionGestureEventUtil.getNewX [self x halfWidth]
  (var newX 0)
  (if (> x halfWidth)
    (do
      (set newX (- (band (+ (- halfWidth (- x halfWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
    (do
      (set newX (- (band (+ (+ halfWidth (- halfWidth x)) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  newX)
(fn MirrorMotionGestureEventUtil.getInstance []
  MirrorMotionGestureEventUtil.instance_f)
(set MirrorMotionGestureEventUtil.instance_f (MirrorMotionGestureEventUtil.new))
MirrorMotionGestureEventUtil

