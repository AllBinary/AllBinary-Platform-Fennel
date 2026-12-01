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
;; package org.allbinary.game.layer
(var RTSScrollSelectionFormFactory {})
(tset package.loaded "org.allbinary.game.layer.RTSScrollSelectionFormFactory" RTSScrollSelectionFormFactory)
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
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var FormTypeFactory (java_lazy "org.allbinary.graphics.form.FormTypeFactory"))
(var MultipleScrollSelectionHorizontalForm (java_lazy "org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var CommonButtons (java_lazy "org.allbinary.input.motion.button.CommonButtons"))
(var TouchButtonLocationHelper (java_lazy "org.allbinary.input.motion.button.TouchButtonLocationHelper"))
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
(set RTSScrollSelectionFormFactory.__index RTSScrollSelectionFormFactory)
(set RTSScrollSelectionFormFactory.className "RTSScrollSelectionFormFactory")
(set RTSScrollSelectionFormFactory.javaClassName "org.allbinary.game.layer.RTSScrollSelectionFormFactory")
(fn RTSScrollSelectionFormFactory._jinit [self]
  self)
(fn RTSScrollSelectionFormFactory.new []
  (RTSScrollSelectionFormFactory._jinit (setmetatable {} RTSScrollSelectionFormFactory)))
(fn RTSScrollSelectionFormFactory.getInstance [formLabel items]
  (var basicColorFactory (BasicColorFactory.getInstance))
  (var touchButtonLocationHelper (TouchButtonLocationHelper.new))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (var menuX (+ (. (CommonButtons.getInstance) "STANDARD_BUTTON_SIZE") (touchButtonLocationHelper:getColumnsRemainderHalf)))
  (var width (- (displayInfo:getLastWidth) (* menuX 2)))
  (var menuRectangle (Rectangle.new (: (PointFactory.getInstance) "createXY" menuX 16) width (. (CommonButtons.getInstance) "STANDARD_BUTTON_SIZE")))
  (MultipleScrollSelectionHorizontalForm.createForm formLabel items menuRectangle (. (FormTypeFactory.getInstance) "HORIZONTAL_FORM") 0 basicColorFactory.BLACK basicColorFactory.WHITE))
RTSScrollSelectionFormFactory

