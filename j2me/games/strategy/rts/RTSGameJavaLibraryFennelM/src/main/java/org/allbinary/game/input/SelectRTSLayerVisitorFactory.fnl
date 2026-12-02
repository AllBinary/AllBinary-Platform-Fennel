;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
(var SelectRTSLayerVisitorFactory {})
(tset package.loaded "org.allbinary.game.input.SelectRTSLayerVisitorFactory" SelectRTSLayerVisitorFactory)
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
(var SelectRTSLayerVisitor (java_lazy "org.allbinary.game.input.SelectRTSLayerVisitor"))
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
(set SelectRTSLayerVisitorFactory.__index SelectRTSLayerVisitorFactory)
(set SelectRTSLayerVisitorFactory.className "SelectRTSLayerVisitorFactory")
(set SelectRTSLayerVisitorFactory.javaClassName "org.allbinary.game.input.SelectRTSLayerVisitorFactory")
(set SelectRTSLayerVisitorFactory.java_implements " SelectRTSLayerVisitorFactoryInterface ")
(do
  (set SelectRTSLayerVisitorFactory.java_interfaces (fn []
      [SelectRTSLayerVisitorFactoryInterface])))
(fn SelectRTSLayerVisitorFactory.getInstance []
  SelectRTSLayerVisitorFactory.instance_f)
(fn SelectRTSLayerVisitorFactory._jinit [self]
  self)
(fn SelectRTSLayerVisitorFactory.new [...]
  (var self (setmetatable {} SelectRTSLayerVisitorFactory))
  (SelectRTSLayerVisitorFactory._jinit self ...)
  self)
(fn SelectRTSLayerVisitorFactory.create [self selectedRTSLayersPlayerGameInput]
  (SelectRTSLayerVisitor.new))
(set SelectRTSLayerVisitorFactory.instance_f (SelectRTSLayerVisitorFactory.new))
SelectRTSLayerVisitorFactory

