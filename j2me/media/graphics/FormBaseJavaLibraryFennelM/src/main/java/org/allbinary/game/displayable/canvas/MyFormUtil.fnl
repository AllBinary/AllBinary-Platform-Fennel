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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set MyFormUtil.__index MyFormUtil)
(set MyFormUtil.className "MyFormUtil")
(set MyFormUtil.javaClassName "org.allbinary.game.displayable.canvas.MyFormUtil")
(fn MyFormUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pMyFormUtil (CommonStrings.getInstance))
  (set self.popupMenuRectangle_pMyFormUtil RectangleFactory.SINGLETON))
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
      (if (or (and (: (SWTJOGLProcessor.getInstance) "isJOGL") isOpenGL) (: (MyFontProcessor.getInstance) "isFontLoaded"))
        (do
          2)
        (do
          3)))))
  (var width (MyFontProcessor.defaultStringWidth font TOTAL_CHAR_WIDTH))
  (var pointFactory (PointFactory.getInstance))
  (if (< (displayInfo:getLastHeight) 320)
    (do
      (set self.popupMenuRectangle_pMyFormUtil (Rectangle.new (pointFactory:createXY 0 25) width (- (band (+ (+ (* (font:getHeight) 4) 2) 0x80000000) 0xFFFFFFFF) 0x80000000))))
    (do
      (set self.popupMenuRectangle_pMyFormUtil (Rectangle.new (pointFactory:createXY 0 (- (band (+ (- (displayInfo:getLastHalfHeight) 70) 0x80000000) 0xFFFFFFFF) 0x80000000)) width (- (band (+ (* (font:getHeight) 5) 0x80000000) 0xFFFFFFFF) 0x80000000))))))
(fn MyFormUtil.getPopupMenuRectangle [self]
  self.popupMenuRectangle_pMyFormUtil)
(set MyFormUtil.instance_f (MyFormUtil.new))
MyFormUtil

