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
;; package org.allbinary.game.input.motion.action
(var NoCompleteMotionGestureInputEventListener {})
(tset package.loaded "org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener" NoCompleteMotionGestureInputEventListener)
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
(var CompleteMotionGestureInputEvent (java_lazy "org.allbinary.game.input.CompleteMotionGestureInputEvent"))
(var CompleteMotionGestureInputEventListenerInterface (java_lazy "org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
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
(set NoCompleteMotionGestureInputEventListener.__index NoCompleteMotionGestureInputEventListener)
(set NoCompleteMotionGestureInputEventListener.className "NoCompleteMotionGestureInputEventListener")
(set NoCompleteMotionGestureInputEventListener.javaClassName "org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener")
(set NoCompleteMotionGestureInputEventListener.java_implements " CompleteMotionGestureInputEventListenerInterface ")
(do
  (set NoCompleteMotionGestureInputEventListener.java_interfaces (fn []
      [CompleteMotionGestureInputEventListenerInterface])))
(fn NoCompleteMotionGestureInputEventListener._jinit [self]
  self)
(fn NoCompleteMotionGestureInputEventListener.new [...]
  (var self (setmetatable {} NoCompleteMotionGestureInputEventListener))
  (NoCompleteMotionGestureInputEventListener._jinit self ...)
  self)
(fn NoCompleteMotionGestureInputEventListener.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(fn NoCompleteMotionGestureInputEventListener.onCompleteMotionGestureInputEvent [self completeMotionGestureInputEvent] nil)
(fn NoCompleteMotionGestureInputEventListener.getInstance []
  NoCompleteMotionGestureInputEventListener.instance_f)
(set NoCompleteMotionGestureInputEventListener.instance_f (NoCompleteMotionGestureInputEventListener.new))
NoCompleteMotionGestureInputEventListener

