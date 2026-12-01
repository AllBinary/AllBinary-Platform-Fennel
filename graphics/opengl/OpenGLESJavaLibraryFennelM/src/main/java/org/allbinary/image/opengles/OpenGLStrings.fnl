;; Generated Code Do Not Modify
;; package org.allbinary.image.opengles
(var OpenGLStrings {})
(tset package.loaded "org.allbinary.image.opengles.OpenGLStrings" OpenGLStrings)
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
(set OpenGLStrings.__index OpenGLStrings)
(set OpenGLStrings.className "OpenGLStrings")
(set OpenGLStrings.javaClassName "org.allbinary.image.opengles.OpenGLStrings")
(fn OpenGLStrings._init_fields [self]
  (set self.GL_ERROR_LABEL "GLError: ")
  (set self.SET "set(GL10)"))
(fn OpenGLStrings._jinit [self]
  (OpenGLStrings._init_fields self)
  self)
(fn OpenGLStrings.new []
  (OpenGLStrings._jinit (setmetatable {} OpenGLStrings)))
(fn OpenGLStrings.getInstance []
  OpenGLStrings.instance_f)
(set OpenGLStrings.instance_f (OpenGLStrings.new))
OpenGLStrings

