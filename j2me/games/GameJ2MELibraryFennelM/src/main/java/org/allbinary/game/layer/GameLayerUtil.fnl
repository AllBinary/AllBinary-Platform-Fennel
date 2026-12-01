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
;; package org.allbinary.game.layer
(var GameLayerUtil {})
(tset package.loaded "org.allbinary.game.layer.GameLayerUtil" GameLayerUtil)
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
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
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
(set GameLayerUtil.__index GameLayerUtil)
(set GameLayerUtil.className "GameLayerUtil")
(set GameLayerUtil.javaClassName "org.allbinary.game.layer.GameLayerUtil")
(fn GameLayerUtil._jinit [self]
  self)
(fn GameLayerUtil.new [...]
  (var self (setmetatable {} GameLayerUtil))
  (GameLayerUtil._jinit self ...)
  self)
(fn GameLayerUtil.isOnScreen [layer]
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (var viewPosition (layer:getViewPosition))
  (GameLayerUtil.isInside (viewPosition:getX) (viewPosition:getY) (viewPosition:getX2) (viewPosition:getY2) 0 0 (displayInfo:getLastWidth) (displayInfo:getLastHeight)))
(fn GameLayerUtil.isInside [rectX1 rectY1 rectX2 rectY2 rect2X1 rect2Y1 rect2X2 rect2Y2]
  (if (and (and (and (> rectX1 rect2X1) (< rectX2 rect2X2)) (> rectY1 rect2Y1)) (< rectY2 rect2Y2))
    (do
      true)
    (do
      false)))
GameLayerUtil

