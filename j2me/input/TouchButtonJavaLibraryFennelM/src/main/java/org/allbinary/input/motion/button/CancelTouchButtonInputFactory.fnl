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
;; package org.allbinary.input.motion.button
(var CancelTouchButtonInputFactory {})
(tset package.loaded "org.allbinary.input.motion.button.CancelTouchButtonInputFactory" CancelTouchButtonInputFactory)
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
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var BasicTouchInputFactory (java_lazy "org.allbinary.input.motion.button.BasicTouchInputFactory"))
(var TouchButtonInput (java_lazy "org.allbinary.input.motion.button.TouchButtonInput"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set CancelTouchButtonInputFactory.__index CancelTouchButtonInputFactory)
(set CancelTouchButtonInputFactory.className "CancelTouchButtonInputFactory")
(set CancelTouchButtonInputFactory.javaClassName "org.allbinary.input.motion.button.CancelTouchButtonInputFactory")
(fn CancelTouchButtonInputFactory._init_fields [self]
  (set self.cancelInputArray (java_new_array nil (. (InputFactory.getInstance) "MAX"))))
(fn CancelTouchButtonInputFactory.getInstance []
  (if (rawequal CancelTouchButtonInputFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set CancelTouchButtonInputFactory.instance_f (CancelTouchButtonInputFactory.new))))
  CancelTouchButtonInputFactory.instance_f)
(fn CancelTouchButtonInputFactory._jinit [self]
  (CancelTouchButtonInputFactory._init_fields self)
  (var basicTouchInputFactory (BasicTouchInputFactory.getInstance))
  (for [index (- (or self.cancelInputArray.n (length self.cancelInputArray)) 1) 0 (- 1)]
    (tset self.cancelInputArray (+ index 1) basicTouchInputFactory.NONE))
  (tset self.cancelInputArray (+ (basicTouchInputFactory.UP:getSourceId) 1) basicTouchInputFactory.DOWN)
  (tset self.cancelInputArray (+ (basicTouchInputFactory.DOWN:getSourceId) 1) basicTouchInputFactory.UP)
  (tset self.cancelInputArray (+ (basicTouchInputFactory.LEFT:getSourceId) 1) basicTouchInputFactory.RIGHT)
  (tset self.cancelInputArray (+ (basicTouchInputFactory.RIGHT:getSourceId) 1) basicTouchInputFactory.LEFT)
  self)
(fn CancelTouchButtonInputFactory.new [...]
  (var self (setmetatable {} CancelTouchButtonInputFactory))
  (CancelTouchButtonInputFactory._jinit self ...)
  self)
(fn CancelTouchButtonInputFactory.getCancel [self touchButtonInput]
  (. self.cancelInputArray (+ (touchButtonInput:getSourceId) 1)))
(set CancelTouchButtonInputFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
CancelTouchButtonInputFactory

