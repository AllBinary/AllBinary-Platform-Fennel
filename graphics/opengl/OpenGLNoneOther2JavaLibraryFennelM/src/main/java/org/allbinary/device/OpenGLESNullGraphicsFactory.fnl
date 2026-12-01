;; Generated Code Do Not Modify
;; package org.allbinary.device
(var OpenGLESNullGraphicsFactory {})
(tset package.loaded "org.allbinary.device.OpenGLESNullGraphicsFactory" OpenGLESNullGraphicsFactory)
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
(var OpenGLESGraphics (java_lazy "org.allbinary.device.OpenGLESGraphics"))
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
(set OpenGLESNullGraphicsFactory.__index OpenGLESNullGraphicsFactory)
(set OpenGLESNullGraphicsFactory.className "OpenGLESNullGraphicsFactory")
(set OpenGLESNullGraphicsFactory.javaClassName "org.allbinary.device.OpenGLESNullGraphicsFactory")
(fn OpenGLESNullGraphicsFactory._jinit [self]
  self)
(fn OpenGLESNullGraphicsFactory.new []
  (OpenGLESNullGraphicsFactory._jinit (setmetatable {} OpenGLESNullGraphicsFactory)))
(fn OpenGLESNullGraphicsFactory.getInstance []
  OpenGLESNullGraphicsFactory.instance_f)
(set OpenGLESNullGraphicsFactory.instance_f (OpenGLESGraphics.new))
OpenGLESNullGraphicsFactory

