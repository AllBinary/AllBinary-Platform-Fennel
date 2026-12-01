;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles
(var NullOpenGLProcessorFactory {})
(tset package.loaded "org.allbinary.graphics.opengles.NullOpenGLProcessorFactory" NullOpenGLProcessorFactory)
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
(var OpenGLProcessor (java_lazy "org.allbinary.graphics.opengles.OpenGLProcessor"))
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
(set NullOpenGLProcessorFactory.__index NullOpenGLProcessorFactory)
(set NullOpenGLProcessorFactory.className "NullOpenGLProcessorFactory")
(set NullOpenGLProcessorFactory.javaClassName "org.allbinary.graphics.opengles.NullOpenGLProcessorFactory")
(fn NullOpenGLProcessorFactory._jinit [self]
  self)
(fn NullOpenGLProcessorFactory.new []
  (NullOpenGLProcessorFactory._jinit (setmetatable {} NullOpenGLProcessorFactory)))
(fn NullOpenGLProcessorFactory.getInstance []
  NullOpenGLProcessorFactory.instance_f)
(set NullOpenGLProcessorFactory.instance_f (OpenGLProcessor.new))
NullOpenGLProcessorFactory

