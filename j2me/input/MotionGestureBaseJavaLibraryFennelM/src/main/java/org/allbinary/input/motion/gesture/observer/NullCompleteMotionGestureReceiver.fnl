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
(var NullCompleteMotionGestureReceiver {})
(tset package.loaded "org.allbinary.input.motion.gesture.observer.NullCompleteMotionGestureReceiver" NullCompleteMotionGestureReceiver)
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
(set NullCompleteMotionGestureReceiver.__index NullCompleteMotionGestureReceiver)
(set NullCompleteMotionGestureReceiver.className "NullCompleteMotionGestureReceiver")
(set NullCompleteMotionGestureReceiver.javaClassName "org.allbinary.input.motion.gesture.observer.NullCompleteMotionGestureReceiver")
(set NullCompleteMotionGestureReceiver.java_implements " CompleteMotionGestureListenerInterface ")
(do
  (set NullCompleteMotionGestureReceiver.java_interfaces (fn []
      [CompleteMotionGestureListenerInterface])))
(fn NullCompleteMotionGestureReceiver._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn NullCompleteMotionGestureReceiver._jinit [self]
  (NullCompleteMotionGestureReceiver._init_fields self)
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF "Null Gesture Reciever" self commonStrings.CONSTRUCTOR)
  self)
(fn NullCompleteMotionGestureReceiver.new [...]
  (var self (setmetatable {} NullCompleteMotionGestureReceiver))
  (NullCompleteMotionGestureReceiver._jinit self ...)
  self)
(fn NullCompleteMotionGestureReceiver.onMotionGestureCompleted [self list_jf] nil)
NullCompleteMotionGestureReceiver

