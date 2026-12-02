;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
;; package org.allbinary.game.input
(var SelectAdvancedRTSLayerVisitorFactory {})
(tset package.loaded "org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory" SelectAdvancedRTSLayerVisitorFactory)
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
(var Visitor (java_lazy "org.allbinary.logic.util.visitor.Visitor"))
(var SelectRTSLayerVisitorFactoryInterface (require "org.allbinary.game.input.SelectRTSLayerVisitorFactoryInterface"))
(var SelectAdvancedRTSLayerVisitor (java_lazy "org.allbinary.game.input.SelectAdvancedRTSLayerVisitor"))
(var SelectedRTSLayersPlayerGameInput (java_lazy "org.allbinary.game.input.SelectedRTSLayersPlayerGameInput"))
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
(set SelectAdvancedRTSLayerVisitorFactory.__index SelectAdvancedRTSLayerVisitorFactory)
(set SelectAdvancedRTSLayerVisitorFactory.className "SelectAdvancedRTSLayerVisitorFactory")
(set SelectAdvancedRTSLayerVisitorFactory.javaClassName "org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory")
(set SelectAdvancedRTSLayerVisitorFactory.java_implements " SelectRTSLayerVisitorFactoryInterface ")
(do
  (set SelectAdvancedRTSLayerVisitorFactory.java_interfaces (fn []
      [SelectRTSLayerVisitorFactoryInterface])))
(fn SelectAdvancedRTSLayerVisitorFactory.getInstance []
  SelectAdvancedRTSLayerVisitorFactory.instance_f)
(fn SelectAdvancedRTSLayerVisitorFactory._jinit [self]
  self)
(fn SelectAdvancedRTSLayerVisitorFactory.new [...]
  (var self (setmetatable {} SelectAdvancedRTSLayerVisitorFactory))
  (SelectAdvancedRTSLayerVisitorFactory._jinit self ...)
  self)
(fn SelectAdvancedRTSLayerVisitorFactory.create [self selectedRTSLayersPlayerGameInput]
  (SelectAdvancedRTSLayerVisitor.new selectedRTSLayersPlayerGameInput))
(set SelectAdvancedRTSLayerVisitorFactory.instance_f (SelectAdvancedRTSLayerVisitorFactory.new))
SelectAdvancedRTSLayerVisitorFactory

