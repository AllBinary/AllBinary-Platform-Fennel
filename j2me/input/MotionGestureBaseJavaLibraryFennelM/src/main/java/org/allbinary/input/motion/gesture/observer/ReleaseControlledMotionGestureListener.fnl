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
(var ReleaseControlledMotionGestureListener {})
(tset package.loaded "org.allbinary.input.motion.gesture.observer.ReleaseControlledMotionGestureListener" ReleaseControlledMotionGestureListener)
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
(set ReleaseControlledMotionGestureListener.__index ReleaseControlledMotionGestureListener)
(set ReleaseControlledMotionGestureListener.className "ReleaseControlledMotionGestureListener")
(set ReleaseControlledMotionGestureListener.javaClassName "org.allbinary.input.motion.gesture.observer.ReleaseControlledMotionGestureListener")
(set ReleaseControlledMotionGestureListener.java_implements " MotionGestureEventListener ")
(do
  (set ReleaseControlledMotionGestureListener.java_interfaces (fn []
      [MotionGestureEventListener])))
(fn ReleaseControlledMotionGestureListener._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.currentMotionGesture (. (TouchMotionGestureFactory.getInstance) "NO_MOTION"))
  (set self.isMouseGestureOccurring false)
  (set self.motionGestureCollection (BasicArrayListD.new))
  (if (= self.signed nil)
    (do
      (set self.signed nil))))
(fn ReleaseControlledMotionGestureListener._jinit [self signed]
  (ReleaseControlledMotionGestureListener._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (set self.signed signed)
  self)
(fn ReleaseControlledMotionGestureListener.new [...]
  (var self (setmetatable {} ReleaseControlledMotionGestureListener))
  (ReleaseControlledMotionGestureListener._jinit self ...)
  self)
(fn ReleaseControlledMotionGestureListener.onEvent [self eventObject]
  (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
  (values))
(fn ReleaseControlledMotionGestureListener.onUpMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onDownMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onLeftMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onRightMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onDiagonalDownRightMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onDiagonalDownLeftMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onDiagonalUpRightMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onDiagonalUpLeftMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onPressedMotionGestureEvent [self ev]
  (set self.isMouseGestureOccurring true)
  (set self.currentMotionGesture (. (TouchMotionGestureFactory.getInstance) "NO_MOTION"))
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onScrolledMotionGestureEvent [self motionGestureEvent] nil)
(fn ReleaseControlledMotionGestureListener.released [self ev]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal self.isMouseGestureOccurring false)
        (do
          (do
            "__jreturn"))
        (do
          (set self.isMouseGestureOccurring false)
          (self.signed:onMotionGestureCompleted self.motionGestureCollection)
          (self.motionGestureCollection:clear)
          (values))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put (tostring (: (: (StringMaker.new) "append" self.commonStrings.EXCEPTION_LABEL) "append" (: (StringUtil.getInstance) "toString" (ev:getMotionGesture)))) self "release" e)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn ReleaseControlledMotionGestureListener.onMotionGestureEvent [self ev]
  (if (rawequal self.isMouseGestureOccurring false)
    (do
      (values))
    (do
      (var motionGestureInput (ev:getMotionGesture))
      (if (rawequal motionGestureInput (. (TouchMotionGestureFactory.getInstance) "PRESSED"))
        (do
          (self:onPressedMotionGestureEvent ev)) (rawequal motionGestureInput (. (TouchMotionGestureFactory.getInstance) "RELEASED"))
        (do
          (self:released ev))
        (do
          (if (not (rawequal self.currentMotionGesture motionGestureInput))
            (do
              (set self.currentMotionGesture motionGestureInput)
              (self.motionGestureCollection:add (ev:getMotionGesture)))))))))
ReleaseControlledMotionGestureListener

