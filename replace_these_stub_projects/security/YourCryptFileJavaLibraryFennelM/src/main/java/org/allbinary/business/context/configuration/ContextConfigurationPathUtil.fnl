;; Generated Code Do Not Modify
;; package org.allbinary.business.context.configuration
(var ContextConfigurationPathUtil {})
(tset package.loaded "org.allbinary.business.context.configuration.ContextConfigurationPathUtil" ContextConfigurationPathUtil)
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
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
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
(set ContextConfigurationPathUtil.__index ContextConfigurationPathUtil)
(set ContextConfigurationPathUtil.className "ContextConfigurationPathUtil")
(set ContextConfigurationPathUtil.javaClassName "org.allbinary.business.context.configuration.ContextConfigurationPathUtil")
(fn ContextConfigurationPathUtil._jinit [self]
  self)
(fn ContextConfigurationPathUtil.new []
  (ContextConfigurationPathUtil._jinit (setmetatable {} ContextConfigurationPathUtil)))
(fn ContextConfigurationPathUtil.getAbFile [contextName]
  nil)
(fn ContextConfigurationPathUtil.getAbPath [contextName]
  nil)
(fn ContextConfigurationPathUtil.getPath []
  nil)
(fn ContextConfigurationPathUtil.getFileName [contextName]
  nil)
ContextConfigurationPathUtil

