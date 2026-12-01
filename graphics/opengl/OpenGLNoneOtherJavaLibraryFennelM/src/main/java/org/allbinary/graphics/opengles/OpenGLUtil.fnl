;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles
(var OpenGLUtil {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLUtil" OpenGLUtil)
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
(set OpenGLUtil.__index OpenGLUtil)
(set OpenGLUtil.className "OpenGLUtil")
(set OpenGLUtil.javaClassName "org.allbinary.graphics.opengles.OpenGLUtil")
(fn OpenGLUtil._jinit [self]
  self)
(fn OpenGLUtil.new []
  (OpenGLUtil._jinit (setmetatable {} OpenGLUtil)))
(fn OpenGLUtil.getInstance []
  OpenGLUtil.instance_f)
(fn OpenGLUtil.addImage [self image]
  image)
(fn OpenGLUtil.clear [self] nil)
(fn OpenGLUtil.addRunnable [self runnable] nil)
(set OpenGLUtil.instance_f (OpenGLUtil.new))
OpenGLUtil

