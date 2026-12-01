;; Generated Code Do Not Modify
;; package org.platform
(var OpenGLResources {})
(tset package.loaded "org.platform.OpenGLResources" OpenGLResources)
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
(var InputStream (java_lazy "java.io.InputStream"))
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
(set OpenGLResources.__index OpenGLResources)
(set OpenGLResources.className "OpenGLResources")
(set OpenGLResources.javaClassName "org.platform.OpenGLResources")
(fn OpenGLResources._jinit [self]
  self)
(fn OpenGLResources.new []
  (OpenGLResources._jinit (setmetatable {} OpenGLResources)))
(fn OpenGLResources.getInstance []
  OpenGLResources.instance_f)
(fn OpenGLResources.init [self] nil)
(fn OpenGLResources.isExcluded [self name]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn OpenGLResources.getIdentifier [self name defType defPackage]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn OpenGLResources.openRawResource [self id]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn OpenGLResources.openRawResourceFromName [self resourceName]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn OpenGLResources.getResourceAsStream [self resourceName]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn OpenGLResources.getPackageName [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set OpenGLResources.instance_f (OpenGLResources.new))
OpenGLResources

