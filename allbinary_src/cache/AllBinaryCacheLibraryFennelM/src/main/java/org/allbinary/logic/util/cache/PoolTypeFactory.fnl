;; Generated Code Do Not Modify
;; package org.allbinary.logic.util.cache
(var PoolTypeFactory {})
(tset package.loaded "org.allbinary.logic.util.cache.PoolTypeFactory" PoolTypeFactory)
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
(var CacheTypeFactory (java_lazy "org.allbinary.logic.util.cache.CacheTypeFactory"))
(var PoolType (java_lazy "org.allbinary.logic.util.cache.PoolType"))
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
(set PoolTypeFactory.__index PoolTypeFactory)
(set PoolTypeFactory.className "PoolTypeFactory")
(set PoolTypeFactory.javaClassName "org.allbinary.logic.util.cache.PoolTypeFactory")
(fn PoolTypeFactory._init_fields [self]
  (set self.VECTOR_POOL (PoolType.new (. (CacheTypeFactory.getInstance) "NO_CACHE"))))
(fn PoolTypeFactory._jinit [self]
  (PoolTypeFactory._init_fields self)
  self)
(fn PoolTypeFactory.new []
  (PoolTypeFactory._jinit (setmetatable {} PoolTypeFactory)))
(fn PoolTypeFactory.getInstance []
  PoolTypeFactory.instance_f)
(set PoolTypeFactory.instance_f (PoolTypeFactory.new))
PoolTypeFactory

