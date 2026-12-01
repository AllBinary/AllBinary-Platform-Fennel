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
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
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
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set MirrorMotionGestureEventUtil.__index MirrorMotionGestureEventUtil)
(set MirrorMotionGestureEventUtil.className "MirrorMotionGestureEventUtil")
(set MirrorMotionGestureEventUtil.javaClassName "org.allbinary.input.motion.gesture.MirrorMotionGestureEventUtil")
(fn MirrorMotionGestureEventUtil._init_fields [self]
  (if (= self.motionEventCircularPool nil)
    (do
      (set self.motionEventCircularPool nil))))
(fn MirrorMotionGestureEventUtil._jinit [self]
  (MirrorMotionGestureEventUtil._init_fields self)
  (set self.motionEventCircularPool (MotionEventCircularPool.createPool (. (require "java.lang.Integer") "MAX_VALUE")))
  self)
(fn MirrorMotionGestureEventUtil.new [...]
  (var self (setmetatable {} MirrorMotionGestureEventUtil))
  (MirrorMotionGestureEventUtil._jinit self ...)
  self)
(fn MirrorMotionGestureEventUtil.mirrorVerticle [self motionGestureEvent halfWidth]
  (var event (self.motionEventCircularPool:getInstance (motionGestureEvent:getMotionGesture)))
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
      (set newX (- halfWidth (- x halfWidth))))
    (do
      (set newX (+ halfWidth (- halfWidth x)))))
  newX)
(fn MirrorMotionGestureEventUtil.getInstance []
  MirrorMotionGestureEventUtil.instance_f)
(set MirrorMotionGestureEventUtil.instance_f (MirrorMotionGestureEventUtil.new))
MirrorMotionGestureEventUtil

