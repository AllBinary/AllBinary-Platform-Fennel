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
;; package org.allbinary.platform.graphics
(var PlatformBitmapBase {})
(tset package.loaded "org.allbinary.platform.graphics.PlatformBitmapBase" PlatformBitmapBase)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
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
(set PlatformBitmapBase.__index PlatformBitmapBase)
(set PlatformBitmapBase.className "PlatformBitmapBase")
(set PlatformBitmapBase.javaClassName "org.allbinary.platform.graphics.PlatformBitmapBase")
(fn PlatformBitmapBase._init_fields [self]
  (set self.alpha 255)
  (set self.basicColor (. (BasicColorFactory.getInstance) "NULL_COLOR")))
(fn PlatformBitmapBase._jinit [self]
  (PlatformBitmapBase._init_fields self)
  self)
(fn PlatformBitmapBase.new []
  (PlatformBitmapBase._jinit (setmetatable {} PlatformBitmapBase)))
(fn PlatformBitmapBase.getWidth [self]
  0)
(fn PlatformBitmapBase.getHeight [self]
  0)
(fn PlatformBitmapBase.getImage [self]
  NullImage.NULL_IMAGE)
(set PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE (PlatformBitmapBase.new))
PlatformBitmapBase

