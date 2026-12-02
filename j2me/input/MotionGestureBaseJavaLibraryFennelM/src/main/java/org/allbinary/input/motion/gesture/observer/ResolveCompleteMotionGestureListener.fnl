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
(var ResolveCompleteMotionGestureListener {})
(tset package.loaded "org.allbinary.input.motion.gesture.observer.ResolveCompleteMotionGestureListener" ResolveCompleteMotionGestureListener)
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
(var CompleteMotionGestureInputEventHandler (java_lazy "org.allbinary.game.input.CompleteMotionGestureInputEventHandler"))
(var GameKeyCompleteMotionGestureInputEvent (java_lazy "org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent"))
(var GameKeyFromMotionGestureEventListener (java_lazy "org.allbinary.game.input.motion.action.GameKeyFromMotionGestureEventListener"))
(var MotionGestureToMotionGestureActionAssociation (java_lazy "org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation"))
(var MotionGestureConfiguration (java_lazy "org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration"))
(var MotionGestureConfigurationFactory (java_lazy "org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var CompleteMotionGestureListenerInterface (require "org.allbinary.input.motion.gesture.observer.CompleteMotionGestureListenerInterface"))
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
(set ResolveCompleteMotionGestureListener.__index ResolveCompleteMotionGestureListener)
(set ResolveCompleteMotionGestureListener.className "ResolveCompleteMotionGestureListener")
(set ResolveCompleteMotionGestureListener.javaClassName "org.allbinary.input.motion.gesture.observer.ResolveCompleteMotionGestureListener")
(set ResolveCompleteMotionGestureListener.java_implements " CompleteMotionGestureListenerInterface ")
(do
  (set ResolveCompleteMotionGestureListener.java_interfaces (fn []
      [CompleteMotionGestureListenerInterface])))
(fn ResolveCompleteMotionGestureListener._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn ResolveCompleteMotionGestureListener._jinit [self]
  (ResolveCompleteMotionGestureListener._init_fields self)
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF "MotionGesture to CompleteMotionGesture Reciever" self commonStrings.CONSTRUCTOR)
  (: (CompleteMotionGestureInputEventHandler.getInstance) "addListener" (GameKeyFromMotionGestureEventListener.new))
  self)
(fn ResolveCompleteMotionGestureListener.new [...]
  (var self (setmetatable {} ResolveCompleteMotionGestureListener))
  (ResolveCompleteMotionGestureListener._jinit self ...)
  self)
(fn ResolveCompleteMotionGestureListener.onMotionGestureCompleted [self list_jf]
  (var configuration (MotionGestureConfigurationFactory.getInstance))
  (var commandActionsList (configuration:getAssociateCommandActionsList))
  (var size (commandActionsList:size))
  (var jf_brk_14 false)
  (for [index (- size 1) 0 (- 1) &until jf_brk_14]
    (var association (. commandActionsList.objectArray (+ index 1)))
    (if (rawequal (association:isMotionGestureArrayEquals list_jf) true)
      (do
        (var completeMotionGestureInputEvent (association:getCommandAction))
        (: (CompleteMotionGestureInputEventHandler.getInstance) "fireEvent" completeMotionGestureInputEvent)
        (set jf_brk_14 true)))))
ResolveCompleteMotionGestureListener

