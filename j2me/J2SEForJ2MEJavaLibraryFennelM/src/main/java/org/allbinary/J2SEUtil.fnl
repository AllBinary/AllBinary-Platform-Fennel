;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary
(var J2SEUtil {})
(tset package.loaded "org.allbinary.J2SEUtil" J2SEUtil)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var Map (java_lazy "java.util.Map"))
(var Set (java_lazy "java.util.Set"))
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
(set J2SEUtil.__index J2SEUtil)
(set J2SEUtil.className "J2SEUtil")
(set J2SEUtil.javaClassName "org.allbinary.J2SEUtil")
(fn J2SEUtil._jinit [self]
  self)
(fn J2SEUtil.new []
  (J2SEUtil._jinit (setmetatable {} J2SEUtil)))
(fn J2SEUtil.getInstance []
  J2SEUtil.instance_f)
(fn J2SEUtil.getHashMapAsArray [self hashMap]
  (var objectArray (: (hashMap:keySet) "toArray"))
  objectArray)
(fn J2SEUtil.getMapAsArray [self map]
  (var objectArray (: (map:keySet) "toArray"))
  objectArray)
(fn J2SEUtil.getSetAsArray [self set_jf]
  (var objectArray (set_jf:toArray))
  objectArray)
(set J2SEUtil.instance_f (J2SEUtil.new))
J2SEUtil

