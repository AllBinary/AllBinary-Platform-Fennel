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
(var GameMotionGestureListener {})
(tset package.loaded "org.allbinary.input.motion.gesture.observer.GameMotionGestureListener" GameMotionGestureListener)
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
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
(var TouchMotionGestureFactory (java_lazy "org.allbinary.input.motion.gesture.TouchMotionGestureFactory"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var MotionGestureEventListener (require "org.allbinary.input.motion.gesture.observer.MotionGestureEventListener"))
(var CompleteMotionGestureListenerInterface (java_lazy "org.allbinary.input.motion.gesture.observer.CompleteMotionGestureListenerInterface"))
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
(set GameMotionGestureListener.__index GameMotionGestureListener)
(set GameMotionGestureListener.className "GameMotionGestureListener")
(set GameMotionGestureListener.javaClassName "org.allbinary.input.motion.gesture.observer.GameMotionGestureListener")
(set GameMotionGestureListener.java_implements " MotionGestureEventListener ")
(do
  (set GameMotionGestureListener.java_interfaces (fn []
      [MotionGestureEventListener])))
(fn GameMotionGestureListener._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.motionGestureCollection (BasicArrayListD.new))
  (set self.touchGestureCollection (BasicArrayListD.new))
  (if (= self.signed nil)
    (do
      (set self.signed nil))))
(fn GameMotionGestureListener._jinit [self signed]
  (GameMotionGestureListener._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (set self.signed signed)
  self)
(fn GameMotionGestureListener.new [...]
  (var self (setmetatable {} GameMotionGestureListener))
  (GameMotionGestureListener._jinit self ...)
  self)
(fn GameMotionGestureListener.onEvent [self eventObject]
  (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
  (values))
(fn GameMotionGestureListener.onUpMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn GameMotionGestureListener.onDownMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn GameMotionGestureListener.onLeftMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn GameMotionGestureListener.onRightMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn GameMotionGestureListener.onDiagonalDownRightMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn GameMotionGestureListener.onDiagonalDownLeftMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn GameMotionGestureListener.onDiagonalUpRightMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn GameMotionGestureListener.onDiagonalUpLeftMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn GameMotionGestureListener.onPressedMotionGestureEvent [self ev]
  (self.touchGestureCollection:add (ev:getMotionGesture))
  (values))
(fn GameMotionGestureListener.released [self ev]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.touchGestureCollection:add (ev:getMotionGesture))
      (self.signed:onMotionGestureCompleted self.touchGestureCollection)
      (self.touchGestureCollection:clear)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append self.commonStrings.EXCEPTION_LABEL)
      (stringBuffer:append (: (StringUtil.getInstance) "toString" (ev:getMotionGesture)))
      (self.logUtil:put (tostring stringBuffer) self "release" e))))
(fn GameMotionGestureListener.onScrolledMotionGestureEvent [self motionGestureEvent] nil)
(fn GameMotionGestureListener.onMotionGestureEvent [self ev]
  (var (try_ok try_error try_value) (pcall (fn []
      (var motionGestureInput (ev:getMotionGesture))
      (if (rawequal motionGestureInput (. (TouchMotionGestureFactory.getInstance) "PRESSED"))
        (do
          (self:onPressedMotionGestureEvent ev)) (rawequal motionGestureInput (. (TouchMotionGestureFactory.getInstance) "RELEASED"))
        (do
          (self:released ev))
        (do
          (self.motionGestureCollection:add motionGestureInput)
          (self.signed:onMotionGestureCompleted self.motionGestureCollection)
          (self.motionGestureCollection:clear)
          (self.touchGestureCollection:clear))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append self.commonStrings.EXCEPTION_LABEL)
      (stringBuffer:append (: (StringUtil.getInstance) "toString" (ev:getMotionGesture)))
      (self.logUtil:put (tostring stringBuffer) self "onMotionGestureEvent" e))))
GameMotionGestureListener

