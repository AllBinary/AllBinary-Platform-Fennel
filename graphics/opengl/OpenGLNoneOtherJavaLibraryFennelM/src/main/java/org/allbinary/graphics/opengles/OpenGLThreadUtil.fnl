;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles
(var OpenGLThreadUtil {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLThreadUtil" OpenGLThreadUtil)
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
(set OpenGLThreadUtil.__index OpenGLThreadUtil)
(set OpenGLThreadUtil.className "OpenGLThreadUtil")
(set OpenGLThreadUtil.javaClassName "org.allbinary.graphics.opengles.OpenGLThreadUtil")
(fn OpenGLThreadUtil._jinit [self]
  self)
(fn OpenGLThreadUtil.new []
  (OpenGLThreadUtil._jinit (setmetatable {} OpenGLThreadUtil)))
(fn OpenGLThreadUtil.getInstance []
  OpenGLThreadUtil.instance_f)
(tset OpenGLThreadUtil "set" (fn [self glSurfaceView] nil))
(fn OpenGLThreadUtil.onPause [self] nil)
(fn OpenGLThreadUtil.onResume [self] nil)
(set OpenGLThreadUtil.instance_f (OpenGLThreadUtil.new))
OpenGLThreadUtil

