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
;; package org.allbinary.input.automation.actions.script.condition
(var ColorAtActionScriptConditionInterface {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface" ColorAtActionScriptConditionInterface)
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
(var ColorRangeInterface (java_lazy "org.allbinary.media.image.analysis.ColorRangeInterface"))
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
(set ColorAtActionScriptConditionInterface.__index ColorAtActionScriptConditionInterface)
(set ColorAtActionScriptConditionInterface.className "ColorAtActionScriptConditionInterface")
(set ColorAtActionScriptConditionInterface.javaClassName "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface")
(fn ColorAtActionScriptConditionInterface.getPoint [self]
  (error "abstract method getPoint")
  (values))
(fn ColorAtActionScriptConditionInterface.setPoint [self point]
  (error "abstract method setPoint")
  (values))
(fn ColorAtActionScriptConditionInterface.getColorRangeInterface [self]
  (error "abstract method getColorRangeInterface")
  (values))
(fn ColorAtActionScriptConditionInterface.setColorRangeInterface [self colorRangeInterface]
  (error "abstract method setColorRangeInterface")
  (values))
(fn ColorAtActionScriptConditionInterface.log [self]
  (error "abstract method log")
  (values))
ColorAtActionScriptConditionInterface

