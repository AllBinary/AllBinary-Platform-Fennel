;; Generated Code Do Not Modify
;; package org.allbinary.device
(var OpenGLESGraphics {})
(tset package.loaded "org.allbinary.device.OpenGLESGraphics" OpenGLESGraphics)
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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var FontDebugBase (java_lazy "org.allbinary.graphics.font.FontDebugBase"))
(var OpenGLSurfaceChangedInterface (java_lazy "org.allbinary.image.opengles.OpenGLSurfaceChangedInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GraphicsInterface (require "org.allbinary.device.GraphicsInterface"))
(var NullGL10 (java_lazy "org.allbinary.device.NullGL10"))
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
(set OpenGLESGraphics.__index OpenGLESGraphics)
(set OpenGLESGraphics.className "OpenGLESGraphics")
(set OpenGLESGraphics.javaClassName "org.allbinary.device.OpenGLESGraphics")
(set OpenGLESGraphics.java_implements " OpenGLSurfaceChangedInterface GraphicsInterface ")
(do
  (set OpenGLESGraphics.java_interfaces (fn []
      [OpenGLSurfaceChangedInterface GraphicsInterface])))
(fn OpenGLESGraphics._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.gl NullGL10.NULL_GL10))
(fn OpenGLESGraphics._jinit [self]
  (OpenGLESGraphics._init_fields self)
  self)
(fn OpenGLESGraphics.new [...]
  (var self (setmetatable {} OpenGLESGraphics))
  (OpenGLESGraphics._jinit self ...)
  self)
(fn OpenGLESGraphics.updateGL [self gl] nil)
(tset OpenGLESGraphics "set" (fn [self gl] nil))
(fn OpenGLESGraphics.init [self] nil)
(fn OpenGLESGraphics.update [self] nil)
(fn OpenGLESGraphics.setOrthoginalMode [self] nil)
(fn OpenGLESGraphics.setCameraMode [self] nil)
(fn OpenGLESGraphics.getGlP [self]
  self.gl)
(fn OpenGLESGraphics.setFontDebug [self font fontDebug]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
OpenGLESGraphics

