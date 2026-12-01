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
;; package javax.microedition.lcdui
(var PlatformImage {})
(tset package.loaded "javax.microedition.lcdui.PlatformImage" PlatformImage)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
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
(set PlatformImage.__index PlatformImage)
(set PlatformImage.className "PlatformImage")
(set PlatformImage.javaClassName "javax.microedition.lcdui.PlatformImage")
(fn PlatformImage._jinit [self]
  self)
(fn PlatformImage.new []
  (PlatformImage._jinit (setmetatable {} PlatformImage)))
(fn PlatformImage.getImage [self graphicsSurface2]
  NullImage.NULL_IMAGE)
(fn PlatformImage.getSurfaceWidth [self graphicsSurface2 width]
  width)
(fn PlatformImage.getSurfaceHeight [self graphicsSurface2 height]
  height)
(fn PlatformImage.getWidth [self image width]
  width)
(fn PlatformImage.getHeight [self image height]
  height)
(fn PlatformImage.getGraphics [self graphicsSurface width height image]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn PlatformImage.drawImage [self image x y anchor g2 g] nil)
(fn PlatformImage.drawRegion [self image x_src y_src width height transform x_dst y_dst anchor g] nil)
(fn PlatformImage.getRGB [self argb offset scanlength x y width height image] nil)
(fn PlatformImage.setRGB [self argb offset scanlength x y width height image] nil)
(fn PlatformImage.getData [self image]
  (. (NullUtil.getInstance) "NULL_INT_ARRAY"))
PlatformImage

