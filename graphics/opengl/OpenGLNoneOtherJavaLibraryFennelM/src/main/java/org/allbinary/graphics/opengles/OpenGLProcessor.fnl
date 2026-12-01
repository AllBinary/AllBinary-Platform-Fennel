;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles
(var OpenGLProcessor {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLProcessor" OpenGLProcessor)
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
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set OpenGLProcessor.__index OpenGLProcessor)
(set OpenGLProcessor.className "OpenGLProcessor")
(set OpenGLProcessor.javaClassName "org.allbinary.graphics.opengles.OpenGLProcessor")
(fn OpenGLProcessor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn OpenGLProcessor._jinit [self]
  (OpenGLProcessor._init_fields self)
  self)
(fn OpenGLProcessor.new []
  (OpenGLProcessor._jinit (setmetatable {} OpenGLProcessor)))
(fn OpenGLProcessor.process [self gl] nil)
OpenGLProcessor

