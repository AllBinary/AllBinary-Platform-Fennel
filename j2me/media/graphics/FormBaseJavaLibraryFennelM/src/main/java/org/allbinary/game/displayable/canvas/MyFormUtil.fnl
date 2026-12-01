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
;; package org.allbinary.game.displayable.canvas
(var MyFormUtil {})
(tset package.loaded "org.allbinary.game.displayable.canvas.MyFormUtil" MyFormUtil)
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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var RectangleFactory (java_lazy "org.allbinary.graphics.RectangleFactory"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var SWTJOGLProcessor (java_lazy "org.allbinary.graphics.threed.SWTJOGLProcessor"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set MyFormUtil.__index MyFormUtil)
(set MyFormUtil.className "MyFormUtil")
(set MyFormUtil.javaClassName "org.allbinary.game.displayable.canvas.MyFormUtil")
(fn MyFormUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.popupMenuRectangle RectangleFactory.SINGLETON))
(fn MyFormUtil._jinit [self]
  (MyFormUtil._init_fields self)
  self)
(fn MyFormUtil.new []
  (MyFormUtil._jinit (setmetatable {} MyFormUtil)))
(fn MyFormUtil.getInstance []
  MyFormUtil.instance_f)
(fn MyFormUtil.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (var features (Features.getInstance))
  (var isOpenGL (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL")))
  (var TOTAL_CHAR_WIDTH ((fn []
      (if (and (: (SWTJOGLProcessor.getInstance) "isJOGL") isOpenGL)
        (do
          2)
        (do
          3)))))
  (var width (MyFontProcessor.defaultStringWidth font TOTAL_CHAR_WIDTH))
  (var pointFactory (PointFactory.getInstance))
  (if (< (displayInfo:getLastHeight) 320)
    (do
      (set self.popupMenuRectangle (Rectangle.new (pointFactory:createXY 0 25) width (+ (* (font:getHeight) 4) 2))))
    (do
      (set self.popupMenuRectangle (Rectangle.new (pointFactory:createXY 0 (- (displayInfo:getLastHalfHeight) 70)) width (* (font:getHeight) 5))))))
(fn MyFormUtil.getPopupMenuRectangle [self]
  self.popupMenuRectangle)
(set MyFormUtil.instance_f (MyFormUtil.new))
MyFormUtil

