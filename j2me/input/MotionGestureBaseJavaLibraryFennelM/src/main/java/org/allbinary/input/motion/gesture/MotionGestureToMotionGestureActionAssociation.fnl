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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MotionGestureToMotionGestureActionAssociation {})
(tset package.loaded "org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation" MotionGestureToMotionGestureActionAssociation)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set MotionGestureToMotionGestureActionAssociation.__index MotionGestureToMotionGestureActionAssociation)
(set MotionGestureToMotionGestureActionAssociation.className "MotionGestureToMotionGestureActionAssociation")
(set MotionGestureToMotionGestureActionAssociation.javaClassName "org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation")
(fn MotionGestureToMotionGestureActionAssociation._init_fields [self]
  (if (= (. self "list") nil)
    (do
      (tset self "list" nil)))
  (if (= self.motionGestureAction nil)
    (do
      (set self.motionGestureAction nil))))
(fn MotionGestureToMotionGestureActionAssociation._jinit [self list_jf commandAction]
  (MotionGestureToMotionGestureActionAssociation._init_fields self)
  (tset self "list" list_jf)
  (set self.motionGestureAction commandAction)
  self)
(fn MotionGestureToMotionGestureActionAssociation.new [...]
  (var self (setmetatable {} MotionGestureToMotionGestureActionAssociation))
  (MotionGestureToMotionGestureActionAssociation._jinit self ...)
  self)
(fn MotionGestureToMotionGestureActionAssociation.getMotionGesture [self]
  (. self "list"))
(fn MotionGestureToMotionGestureActionAssociation.setMotionGestures [self list_jf]
  (tset self "list" list_jf))
(fn MotionGestureToMotionGestureActionAssociation.getCommandAction [self]
  self.motionGestureAction)
(fn MotionGestureToMotionGestureActionAssociation.setMotionGestureAction [self commandAction]
  (set self.motionGestureAction commandAction))
(fn MotionGestureToMotionGestureActionAssociation.isMotionGestureArrayEquals [self aList]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
  (var size (aList:size))
  (if (not (rawequal (: (. self "list") "size") size))
    (do
      false)
    (do
      (for [i (- size 1) 0 (- 1) &until jf_ret_15]
        (if (not (rawequal (. aList.objectArray (+ i 1)) (. (. (. self "list") "objectArray") (+ i 1))))
          (do
            (set jf_ret_15 true) (set jf_val_15 false))))
      (if jf_ret_15 jf_val_15
        (do
        true)))))
MotionGestureToMotionGestureActionAssociation

