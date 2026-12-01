;; Generated Code Do Not Modify
;; package org.allbinary.logic.util.cache
(var CacheTypeFactory {})
(tset package.loaded "org.allbinary.logic.util.cache.CacheTypeFactory" CacheTypeFactory)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CacheType (java_lazy "org.allbinary.logic.util.cache.CacheType"))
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
(set CacheTypeFactory.__index CacheTypeFactory)
(set CacheTypeFactory.className "CacheTypeFactory")
(set CacheTypeFactory.javaClassName "org.allbinary.logic.util.cache.CacheTypeFactory")
(fn CacheTypeFactory._init_fields [self]
  (set self.NO_CACHE (CacheType.new (. (StringUtil.getInstance) "EMPTY_STRING") (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.CACHE (CacheType.new (. (StringUtil.getInstance) "EMPTY_STRING") (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.SET (CacheType.new (. (StringUtil.getInstance) "EMPTY_STRING") "Set"))
  (set self.CACHE_VECTOR (CacheType.new (. (StringUtil.getInstance) "EMPTY_STRING") (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn CacheTypeFactory._jinit [self]
  (CacheTypeFactory._init_fields self)
  self)
(fn CacheTypeFactory.new []
  (CacheTypeFactory._jinit (setmetatable {} CacheTypeFactory)))
(fn CacheTypeFactory.getInstance []
  CacheTypeFactory.instance_f)
(set CacheTypeFactory.instance_f (CacheTypeFactory.new))
CacheTypeFactory

