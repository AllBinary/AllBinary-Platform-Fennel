;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var ImageModifierUtil {})
(tset package.loaded "org.allbinary.media.image.ImageModifierUtil" ImageModifierUtil)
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
(var Paint (java_lazy "android.graphics.Paint"))
(var PorterDuff (java_lazy "android.graphics.PorterDuff"))
(var PorterDuffColorFilter (java_lazy "android.graphics.PorterDuffColorFilter"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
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
(set ImageModifierUtil.__index ImageModifierUtil)
(set ImageModifierUtil.className "ImageModifierUtil")
(set ImageModifierUtil.javaClassName "org.allbinary.media.image.ImageModifierUtil")
(fn ImageModifierUtil._init_fields [self]
  (set self.paint (Paint.new Paint.ANTI_ALIAS_FLAG)))
(fn ImageModifierUtil._jinit [self]
  (ImageModifierUtil._init_fields self)
  self)
(fn ImageModifierUtil.new []
  (ImageModifierUtil._jinit (setmetatable {} ImageModifierUtil)))
(fn ImageModifierUtil.getInstanceOrCreate []
  (ImageModifierUtil.new))
(fn ImageModifierUtil.setColor [self unusedOriginalImage image imageIndex basicColor]
  (self.paint:setColorFilter (PorterDuffColorFilter.new ((. (require "allbinary_java") "number_value") basicColor "intValue") PorterDuff.Mode.SRC_IN))
  (values))
(fn ImageModifierUtil.changeColor [self unusedOriginalImage image imageIndex basicColor]
  (self.paint:setColorFilter (PorterDuffColorFilter.new ((. (require "allbinary_java") "number_value") basicColor "intValue") PorterDuff.Mode.SRC_IN))
  (values))
(fn ImageModifierUtil.setAlpha [self originalImage image imageIndex alphaInt]
  (if (not (rawequal alphaInt (self.paint:getAlpha)))
    (do
      (self.paint:setAlpha alphaInt))))
(fn ImageModifierUtil.getImageArray [self originalImageArray]
  originalImageArray)
(fn ImageModifierUtil.handleImage [self imageArray index image] nil)
(fn ImageModifierUtil.reset [self] nil)
ImageModifierUtil

