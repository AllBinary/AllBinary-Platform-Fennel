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
;; package org.allbinary.input.motion.gesture.observer
(var MotionEventCircularPool {})
(tset package.loaded "org.allbinary.input.motion.gesture.observer.MotionEventCircularPool" MotionEventCircularPool)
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
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
(var TouchMotionGestureFactory (java_lazy "org.allbinary.input.motion.gesture.TouchMotionGestureFactory"))
(var AllBinaryEventCircularPool (java_lazy "org.allbinary.logic.util.event.AllBinaryEventCircularPool"))
(var MotionEventFactory (java_lazy "org.allbinary.input.motion.gesture.observer.MotionEventFactory"))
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
(set MotionEventCircularPool.__index MotionEventCircularPool)
(set MotionEventCircularPool.className "MotionEventCircularPool")
(set MotionEventCircularPool.javaClassName "org.allbinary.input.motion.gesture.observer.MotionEventCircularPool")
(fn MotionEventCircularPool._init_fields [self]
  (set self.MIN (: (. (TouchMotionGestureFactory.getInstance) "LAST_MOTION") "getId"))
  (set self.eventPool (AllBinaryEventCircularPool.new (- (- (. (InputFactory.getInstance) "MAX") 1) self.MIN))))
(fn MotionEventCircularPool.createPool [id]
  (MotionEventCircularPool.new id))
(fn MotionEventCircularPool._jinit [self id]
  (MotionEventCircularPool._init_fields self)
  (self.eventPool:initAllBinaryEventCircularPool (MotionEventFactory.new self.eventPool id))
  self)
(fn MotionEventCircularPool.new [...]
  (var self (setmetatable {} MotionEventCircularPool))
  (MotionEventCircularPool._jinit self ...)
  self)
(fn MotionEventCircularPool.getInstance [self motionGestureInput]
  (self.eventPool:getInstance (- (motionGestureInput:getId) self.MIN)))
MotionEventCircularPool

