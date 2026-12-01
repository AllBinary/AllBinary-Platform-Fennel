;; Generated Code Do Not Modify
;; package org.allbinary.media.image
(var SwtOpenGLESImageBridge {})
(tset package.loaded "org.allbinary.media.image.SwtOpenGLESImageBridge" SwtOpenGLESImageBridge)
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
(var OpenGLUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLUtil"))
(var OpenGLESImage (java_lazy "org.allbinary.image.opengles.OpenGLESImage"))
(var OpenGLESImageExclusionUtil (java_lazy "org.allbinary.image.opengles.OpenGLESImageExclusionUtil"))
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
(set SwtOpenGLESImageBridge.__index SwtOpenGLESImageBridge)
(set SwtOpenGLESImageBridge.className "SwtOpenGLESImageBridge")
(set SwtOpenGLESImageBridge.javaClassName "org.allbinary.media.image.SwtOpenGLESImageBridge")
(fn SwtOpenGLESImageBridge._jinit [self]
  self)
(fn SwtOpenGLESImageBridge.new [...]
  (var self (setmetatable {} SwtOpenGLESImageBridge))
  (SwtOpenGLESImageBridge._jinit self ...)
  self)
(fn SwtOpenGLESImageBridge.addImage [util image]
  (util:addImage image))
(fn SwtOpenGLESImageBridge.isCustomScaling [util image]
  (util:isCustomScaling image))
(fn SwtOpenGLESImageBridge.getOpenGLESImage [image]
  image)
(fn SwtOpenGLESImageBridge.getBitmapImage [image]
  (image.openGLBitmap:getImage))
(fn SwtOpenGLESImageBridge.asImage [image]
  image)
SwtOpenGLESImageBridge

