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
;; package org.allbinary.game.configuration.feature
(var GraphicsFeatureFactory {})
(tset package.loaded "org.allbinary.game.configuration.feature.GraphicsFeatureFactory" GraphicsFeatureFactory)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var GraphicsFeature (java_lazy "org.allbinary.game.configuration.feature.GraphicsFeature"))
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
(set GraphicsFeatureFactory.__index GraphicsFeatureFactory)
(set GraphicsFeatureFactory.className "GraphicsFeatureFactory")
(set GraphicsFeatureFactory.javaClassName "org.allbinary.game.configuration.feature.GraphicsFeatureFactory")
(fn GraphicsFeatureFactory._init_fields [self]
  (set self.NONE (GraphicsFeature.new (. (StringUtil.getInstance) "NULL_STRING")))
  (set self.TRANSPARENT_IMAGE_CREATION (GraphicsFeature.new "Transparent Image Creation"))
  (set self.IMAGE_GRAPHICS (GraphicsFeature.new "Image Graphics"))
  (set self.IMAGE_ROTATION_ON_THE_FLY (GraphicsFeature.new "Image Rotated On The Fly"))
  (set self.IMAGE_TO_ARRAY_GRAPHICS (GraphicsFeature.new "Image To Array Graphics"))
  (set self.SPRITE_QUARTER_ROTATION_GRAPHICS (GraphicsFeature.new "Sprite Quarter Rotation Graphics"))
  (set self.SPRITE_FULL_GRAPHICS (GraphicsFeature.new "Sprite Full Rotation Graphics"))
  (set self.VECTOR_GRAPHICS (GraphicsFeature.new "BasicArrayList Graphics"))
  (set self.VECTOR_TO_IMAGE_GRAPHICS (GraphicsFeature.new "BasicArrayList To Image Graphics")))
(fn GraphicsFeatureFactory.getInstance []
  GraphicsFeatureFactory.instance_f)
(fn GraphicsFeatureFactory._jinit [self]
  (GraphicsFeatureFactory._init_fields self)
  self)
(fn GraphicsFeatureFactory.new [...]
  (var self (setmetatable {} GraphicsFeatureFactory))
  (GraphicsFeatureFactory._jinit self ...)
  self)
(set GraphicsFeatureFactory.instance_f (GraphicsFeatureFactory.new))
GraphicsFeatureFactory

