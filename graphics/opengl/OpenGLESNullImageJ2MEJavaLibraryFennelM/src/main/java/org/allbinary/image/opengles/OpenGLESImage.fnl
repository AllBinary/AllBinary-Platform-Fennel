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
;; package org.allbinary.image.opengles
(var OpenGLESImage {})
(tset package.loaded "org.allbinary.image.opengles.OpenGLESImage" OpenGLESImage)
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
(var GL (java_lazy "javax.microedition.khronos.opengles.GL"))
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var PlatformBitmapBase (java_lazy "org.allbinary.platform.graphics.PlatformBitmapBase"))
(var PlatformBitmapBaseFactory (java_lazy "org.allbinary.platform.graphics.PlatformBitmapBaseFactory"))
(var PlatformTextureBaseFactory (java_lazy "org.allbinary.platform.opengles.PlatformTextureBaseFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var OpenGLSurfaceChangedInterface (require "org.allbinary.image.opengles.OpenGLSurfaceChangedInterface"))
(var OpenGLESImageProperties (java_lazy "org.allbinary.image.opengles.OpenGLESImageProperties"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set OpenGLESImage.__index OpenGLESImage)
(set OpenGLESImage.className "OpenGLESImage")
(set OpenGLESImage.javaClassName "org.allbinary.image.opengles.OpenGLESImage")
(set OpenGLESImage.java_implements " OpenGLSurfaceChangedInterface ")
(do
  (set OpenGLESImage.java_interfaces (fn []
      [OpenGLSurfaceChangedInterface])))
(fn OpenGLESImage._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.textureFactory nil)
    (do
      (set self.textureFactory nil)))
  (if (= self.openGLBitmap nil)
    (do
      (set self.openGLBitmap nil)))
  (set self.openGLESImageProperties (OpenGLESImageProperties.new)))
(fn OpenGLESImage._jinit [self image bitmapFactory textureFactory]
  (OpenGLESImage._init_fields self)
  (set self.openGLBitmap (bitmapFactory:createBitmap image))
  (set self.textureFactory textureFactory)
  self)
(fn OpenGLESImage.new [...]
  (var self (setmetatable {} OpenGLESImage))
  (OpenGLESImage._jinit self ...)
  self)
(tset OpenGLESImage "set" (fn [self gl]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values)))
(fn OpenGLESImage.initTexture [self gl]
  false)
(fn OpenGLESImage.drawRegion [self gl viewHeight x_src y_src width height x y z] nil)
(fn OpenGLESImage.draw [self gl x y z] nil)
(fn OpenGLESImage.getType [self]
  OpenGLESImage.TYPE)
(set OpenGLESImage.NULL_OPENGL_IMAGE (OpenGLESImage.new NullImage.NULL_IMAGE PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY))
(set OpenGLESImage.texture2dList (BasicArrayListD.new))
(set OpenGLESImage.TYPE 4)
OpenGLESImage

