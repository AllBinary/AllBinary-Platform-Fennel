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
  (var jf_brk_21 false)
  (for [index (- size 1) 0 (- 1) &until jf_brk_21]
    (var association (. commandActionsList.objectArray (+ index 1)))
    (if (rawequal (association:isMotionGestureArrayEquals list_jf) true)
      (do
        (var completeMotionGestureInputEvent (association:getCommandAction))
        (: (CompleteMotionGestureInputEventHandler.getInstance) "fireEvent" completeMotionGestureInputEvent)
        (set jf_brk_21 true)))))
ResolveCompleteMotionGestureListener

