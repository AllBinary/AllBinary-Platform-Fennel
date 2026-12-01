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
;; package org.allbinary.media.graphics.geography.map
(var ColorFromEventUtil {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.ColorFromEventUtil" ColorFromEventUtil)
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
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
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
(set ColorFromEventUtil.__index ColorFromEventUtil)
(set ColorFromEventUtil.className "ColorFromEventUtil")
(set ColorFromEventUtil.javaClassName "org.allbinary.media.graphics.geography.map.ColorFromEventUtil")
(fn ColorFromEventUtil._init_fields [self]
  (set self.YELLOW (. (BasicColorFactory.getInstance) "YELLOW"))
  (set self.COLOR_INT ((. (require "allbinary_java") "number_value") self.YELLOW "intValue")))
(fn ColorFromEventUtil._jinit [self]
  (ColorFromEventUtil._init_fields self)
  self)
(fn ColorFromEventUtil.new []
  (ColorFromEventUtil._jinit (setmetatable {} ColorFromEventUtil)))
(fn ColorFromEventUtil.getInstance []
  ColorFromEventUtil.instance_f)
(fn ColorFromEventUtil.getForegroundColor [self gameCanvasInterface]
  (var color self.YELLOW)
  (var geographicMapCompositeInterface (gameCanvasInterface:getLayerManager))
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (if (not (rawequal geographicMapInterface nil))
    (do
      (var foregroundBasicColor (geographicMapInterface:getForegroundBasicColor))
      (set color foregroundBasicColor)))
  color)
(set ColorFromEventUtil.instance_f (ColorFromEventUtil.new))
ColorFromEventUtil

