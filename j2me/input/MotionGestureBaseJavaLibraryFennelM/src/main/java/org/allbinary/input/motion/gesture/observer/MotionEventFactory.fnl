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
(var MotionEventFactory {})
(tset package.loaded "org.allbinary.input.motion.gesture.observer.MotionEventFactory" MotionEventFactory)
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
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
(var TouchMotionGestureFactory (java_lazy "org.allbinary.input.motion.gesture.TouchMotionGestureFactory"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var AllBinaryEventObjectFactoryInterface (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObjectFactoryInterface"))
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
(set MotionEventFactory.__index MotionEventFactory)
(set MotionEventFactory.className "MotionEventFactory")
(set MotionEventFactory.javaClassName "org.allbinary.input.motion.gesture.observer.MotionEventFactory")
(set MotionEventFactory.java_implements " AllBinaryEventObjectFactoryInterface ")
(do
  (set MotionEventFactory.java_interfaces (fn []
      [AllBinaryEventObjectFactoryInterface])))
(fn MotionEventFactory._init_fields [self]
  (if (= self.source nil)
    (do
      (set self.source nil)))
  (if (= self.id nil)
    (do
      (set self.id 0))))
(fn MotionEventFactory._jinit [self source id]
  (MotionEventFactory._init_fields self)
  (set self.source source)
  (set self.id id)
  (set MotionEventFactory.index (: (. (TouchMotionGestureFactory.getInstance) "LAST_MOTION") "getId"))
  self)
(fn MotionEventFactory.new [...]
  (var self (setmetatable {} MotionEventFactory))
  (MotionEventFactory._jinit self ...)
  self)
(fn MotionEventFactory.getInstance [self]
  (var inputFactory (InputFactory.getInstance))
  (var input (inputFactory:getInstanceById ((fn []
      (var value MotionEventFactory.index)
      (set MotionEventFactory.index (+ value 1))
      value))))
  (if (rawequal input inputFactory.NO_INPUT)
    (do
      (MotionGestureEvent.new self.source self.id (. (TouchMotionGestureFactory.getInstance) "NO_MOTION")))
    (do
      (MotionGestureEvent.new self.source self.id input))))
(set MotionEventFactory.index 0)
MotionEventFactory

