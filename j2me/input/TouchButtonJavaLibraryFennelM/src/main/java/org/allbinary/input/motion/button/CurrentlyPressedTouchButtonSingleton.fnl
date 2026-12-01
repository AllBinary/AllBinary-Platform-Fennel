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
(var CurrentlyPressedTouchButtonSingleton {})
(tset package.loaded "org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton" CurrentlyPressedTouchButtonSingleton)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TouchButtonInput (java_lazy "org.allbinary.input.motion.button.TouchButtonInput"))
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
(set CurrentlyPressedTouchButtonSingleton.__index CurrentlyPressedTouchButtonSingleton)
(set CurrentlyPressedTouchButtonSingleton.className "CurrentlyPressedTouchButtonSingleton")
(set CurrentlyPressedTouchButtonSingleton.javaClassName "org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton")
(fn CurrentlyPressedTouchButtonSingleton._init_fields [self]
  (tset self "list" (BasicArrayListD.new)))
(fn CurrentlyPressedTouchButtonSingleton.getInstance []
  CurrentlyPressedTouchButtonSingleton.instance_f)
(fn CurrentlyPressedTouchButtonSingleton._jinit [self]
  (CurrentlyPressedTouchButtonSingleton._init_fields self)
  self)
(fn CurrentlyPressedTouchButtonSingleton.new [...]
  (var self (setmetatable {} CurrentlyPressedTouchButtonSingleton))
  (CurrentlyPressedTouchButtonSingleton._jinit self ...)
  self)
(fn CurrentlyPressedTouchButtonSingleton.size [self]
  (: (. self "list") "size"))
(fn CurrentlyPressedTouchButtonSingleton.removeAt [self index]
  (: (. self "list") "removeAt" index))
(fn CurrentlyPressedTouchButtonSingleton.remove [self touchButtonInput]
  (: (. self "list") "remove" touchButtonInput))
(fn CurrentlyPressedTouchButtonSingleton.get [self index]
  (. (. (. self "list") "objectArray") (+ index 1)))
(fn CurrentlyPressedTouchButtonSingleton.contains [self touchButtonInput]
  (: (. self "list") "contains" touchButtonInput))
(fn CurrentlyPressedTouchButtonSingleton.add [self touchButtonInput]
  (: (. self "list") "add" touchButtonInput)
  (values))
(set CurrentlyPressedTouchButtonSingleton.instance_f (CurrentlyPressedTouchButtonSingleton.new))
CurrentlyPressedTouchButtonSingleton

