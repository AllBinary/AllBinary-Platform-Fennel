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
;; package org.allbinary.android.input.motion
(var AnalogControllerVisitor {})
(tset package.loaded "org.allbinary.android.input.motion.AnalogControllerVisitor" AnalogControllerVisitor)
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
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var AnalogLocationInputProcessor (java_lazy "org.allbinary.android.input.motion.AnalogLocationInputProcessor"))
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
(set AnalogControllerVisitor.__index AnalogControllerVisitor)
(set AnalogControllerVisitor.className "AnalogControllerVisitor")
(set AnalogControllerVisitor.javaClassName "org.allbinary.android.input.motion.AnalogControllerVisitor")
(fn AnalogControllerVisitor._jinit [self]
  self)
(fn AnalogControllerVisitor.new []
  (AnalogControllerVisitor._jinit (setmetatable {} AnalogControllerVisitor)))
(fn AnalogControllerVisitor.process [self allbinaryLayerManager analogLocationInputProcessor] nil)
AnalogControllerVisitor

