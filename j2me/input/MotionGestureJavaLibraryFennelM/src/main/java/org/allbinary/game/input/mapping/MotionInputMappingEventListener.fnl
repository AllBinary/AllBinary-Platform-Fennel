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
;; package org.allbinary.game.input.mapping
(var MotionInputMappingEventListener {})
(tset package.loaded "org.allbinary.game.input.mapping.MotionInputMappingEventListener" MotionInputMappingEventListener)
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
(var InputMappingEvent (java_lazy "org.allbinary.game.input.mapping.event.InputMappingEvent"))
(var InputMappingEventListenerInterface (java_lazy "org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface"))
(var GameKeyCompleteMotionGestureInputEventFactory (java_lazy "org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEventFactory"))
(var BasicTouchInputFactory (java_lazy "org.allbinary.input.motion.button.BasicTouchInputFactory"))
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
(set MotionInputMappingEventListener.__index MotionInputMappingEventListener)
(set MotionInputMappingEventListener.className "MotionInputMappingEventListener")
(set MotionInputMappingEventListener.javaClassName "org.allbinary.game.input.mapping.MotionInputMappingEventListener")
(set MotionInputMappingEventListener.java_implements " InputMappingEventListenerInterface ")
(do
  (set MotionInputMappingEventListener.java_interfaces (fn []
      [InputMappingEventListenerInterface])))
(fn MotionInputMappingEventListener._jinit [self]
  self)
(fn MotionInputMappingEventListener.new []
  (MotionInputMappingEventListener._jinit (setmetatable {} MotionInputMappingEventListener)))
(fn MotionInputMappingEventListener.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(fn MotionInputMappingEventListener.onInputMappingEvent [self inputMappingEvent]
  (: (GameKeyCompleteMotionGestureInputEventFactory.getInstance) "updateAll")
  (: (BasicTouchInputFactory.getInstance) "updateAll" (inputMappingEvent:getInputToGameKeyMapping))
  (values))
MotionInputMappingEventListener

