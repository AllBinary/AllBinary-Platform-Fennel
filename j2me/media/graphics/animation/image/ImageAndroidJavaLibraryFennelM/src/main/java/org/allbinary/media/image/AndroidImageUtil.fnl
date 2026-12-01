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
;; package org.allbinary.media.image
(var AndroidImageUtil {})
(tset package.loaded "org.allbinary.media.image.AndroidImageUtil" AndroidImageUtil)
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
(var Bitmap (java_lazy "android.graphics.Bitmap"))
(var Canvas (java_lazy "android.graphics.Canvas"))
(var Color (java_lazy "android.graphics.Color"))
(var Matrix (java_lazy "android.graphics.Matrix"))
(var Paint (java_lazy "android.graphics.Paint"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var AndroidImageInterface (java_lazy "org.microemu.android.device.AndroidImageInterface"))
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
(set AndroidImageUtil.__index AndroidImageUtil)
(set AndroidImageUtil.className "AndroidImageUtil")
(set AndroidImageUtil.javaClassName "org.allbinary.media.image.AndroidImageUtil")
(fn AndroidImageUtil._jinit [self]
  self)
(fn AndroidImageUtil.new []
  (AndroidImageUtil._jinit (setmetatable {} AndroidImageUtil)))
(fn AndroidImageUtil.getInstance []
  AndroidImageUtil.instance_f)
(fn AndroidImageUtil.paintBitmap [self bitmap originalBitmap paint]
  (bitmap:eraseColor Color.TRANSPARENT)
  (var canvas (Canvas.new))
  (canvas:setBitmap bitmap)
  (canvas:drawBitmap originalBitmap 0.0 0.0 paint)
  (values))
(fn AndroidImageUtil.paint [self image originalImage paint]
  (var androidImage image)
  (: (androidImage:getBitmap) "eraseColor" Color.TRANSPARENT)
  (var canvas (androidImage:getCanvas))
  (var originalAndroidImage originalImage)
  (canvas:drawBitmap (originalAndroidImage:getBitmap) 0.0 0.0 paint)
  (values))
(fn AndroidImageUtil.rotate [self image originalImage matrix paint]
  (var androidImage image)
  (: (androidImage:getBitmap) "eraseColor" Color.TRANSPARENT)
  (var canvas (androidImage:getCanvas))
  (canvas:concat matrix)
  (var originalAndroidImage originalImage)
  (canvas:drawBitmap (originalAndroidImage:getBitmap) 0.0 0.0 paint)
  (values))
(set AndroidImageUtil.instance_f (AndroidImageUtil.new))
AndroidImageUtil

