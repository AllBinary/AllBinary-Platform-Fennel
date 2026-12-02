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
;; package org.allbinary.input.automation.actions.script.condition.processors.input
(var MouseActionScriptInputInterface {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface" MouseActionScriptInputInterface)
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
(var Point (java_lazy "java.awt.Point"))
(var ProfileActionScriptInputInterface (require "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputInterface"))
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
(set MouseActionScriptInputInterface.__index MouseActionScriptInputInterface)
(set MouseActionScriptInputInterface.className "MouseActionScriptInputInterface")
(set MouseActionScriptInputInterface.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface")
(setmetatable MouseActionScriptInputInterface {"__index" ProfileActionScriptInputInterface})
(do
  (set MouseActionScriptInputInterface.java_interfaces (fn []
      [ProfileActionScriptInputInterface])))
(fn MouseActionScriptInputInterface.setPoint [self point]
  (error "abstract method setPoint")
  (values))
(fn MouseActionScriptInputInterface.getPoint [self]
  (error "abstract method getPoint")
  (values))
(fn MouseActionScriptInputInterface.getButtonClicks [self]
  (error "abstract method getButtonClicks")
  (values))
(fn MouseActionScriptInputInterface.setButtonClicks [self buttons]
  (error "abstract method setButtonClicks")
  (values))
(fn MouseActionScriptInputInterface.log [self]
  (error "abstract method log")
  (values))
MouseActionScriptInputInterface

