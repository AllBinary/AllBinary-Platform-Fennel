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
;; package org.allbinary.input.motion
(var CompleteMotionGestureInputToGameMotionGestureInput {})
(tset package.loaded "org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput" CompleteMotionGestureInputToGameMotionGestureInput)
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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set CompleteMotionGestureInputToGameMotionGestureInput.__index CompleteMotionGestureInputToGameMotionGestureInput)
(set CompleteMotionGestureInputToGameMotionGestureInput.className "CompleteMotionGestureInputToGameMotionGestureInput")
(set CompleteMotionGestureInputToGameMotionGestureInput.javaClassName "org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput")
(fn CompleteMotionGestureInputToGameMotionGestureInput._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance)))
(fn CompleteMotionGestureInputToGameMotionGestureInput._jinit [self]
  (CompleteMotionGestureInputToGameMotionGestureInput._init_fields self)
  self)
(fn CompleteMotionGestureInputToGameMotionGestureInput.new []
  (CompleteMotionGestureInputToGameMotionGestureInput._jinit (setmetatable {} CompleteMotionGestureInputToGameMotionGestureInput)))
(fn CompleteMotionGestureInputToGameMotionGestureInput.getInstance []
  CompleteMotionGestureInputToGameMotionGestureInput.instance_f)
(fn CompleteMotionGestureInputToGameMotionGestureInput.init [self]
  (PreLogUtil.put "No Touch Button = No Compound Motion Gestures" self self.commonStrings.INIT)
  (values))
(set CompleteMotionGestureInputToGameMotionGestureInput.instance_f (CompleteMotionGestureInputToGameMotionGestureInput.new))
CompleteMotionGestureInputToGameMotionGestureInput

