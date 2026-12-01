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
;; package org.allbinary.android.input
(var VirtualKeyboardFactory {})
(tset package.loaded "org.allbinary.android.input.VirtualKeyboardFactory" VirtualKeyboardFactory)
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
(var AndroidInfoFactory (java_lazy "org.allbinary.android.AndroidInfoFactory"))
(var VirtualKeyboardAPI1 (java_lazy "org.allbinary.android.input.api1.VirtualKeyboardAPI1"))
(var VirtualKeyboardAPI3 (java_lazy "org.allbinary.android.input.api3.VirtualKeyboardAPI3"))
(var Activity (java_lazy "android.app.Activity"))
(var VirtualKeyboard (java_lazy "org.allbinary.android.input.VirtualKeyboard"))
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
(set VirtualKeyboardFactory.__index VirtualKeyboardFactory)
(set VirtualKeyboardFactory.className "VirtualKeyboardFactory")
(set VirtualKeyboardFactory.javaClassName "org.allbinary.android.input.VirtualKeyboardFactory")
(fn VirtualKeyboardFactory._jinit [self]
  self)
(fn VirtualKeyboardFactory.new []
  (VirtualKeyboardFactory._jinit (setmetatable {} VirtualKeyboardFactory)))
(fn VirtualKeyboardFactory.init [activity]
  (var SDK_VERSION (: (AndroidInfoFactory.getInstance) "getVersion"))
  (if (<= SDK_VERSION 2)
    (do
      (set VirtualKeyboardFactory.virtualKeyboard (VirtualKeyboardAPI1.new activity)))
    (do
      (set VirtualKeyboardFactory.virtualKeyboard (VirtualKeyboardAPI3.new activity)))))
(fn VirtualKeyboardFactory.getInstance []
  VirtualKeyboardFactory.virtualKeyboard)
(set VirtualKeyboardFactory.virtualKeyboard VirtualKeyboard.NULL_VIRTUAL_KEYBOARD)
VirtualKeyboardFactory

