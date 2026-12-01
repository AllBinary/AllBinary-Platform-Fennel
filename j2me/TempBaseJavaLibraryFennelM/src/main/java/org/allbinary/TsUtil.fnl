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
(var TsUtil {})
(tset package.loaded "org.allbinary.TsUtil" TsUtil)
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
(set TsUtil.__index TsUtil)
(set TsUtil.className "TsUtil")
(set TsUtil.javaClassName "org.allbinary.TsUtil")
(fn TsUtil._jinit [self]
  self)
(fn TsUtil.new []
  (TsUtil._jinit (setmetatable {} TsUtil)))
(fn TsUtil.getInstance []
  TsUtil.instance_f)
(fn TsUtil.longBitsToDouble [self bits]
  ((. (require "java.lang.Double") "longBitsToDouble") bits))
(fn TsUtil.intBitsToFloat [self bits]
  ((. (require "java.lang.Float") "intBitsToFloat") bits))
(fn TsUtil.hashCode [self anyType]
  ((. (require "allbinary_java") "hash_code") anyType))
(fn TsUtil.waitFor [self any timeoutMillis]
  (var anyType any)
  ((. (require "java.lang.Thread") "waitOn") anyType timeoutMillis)
  (values))
(fn TsUtil.compareTo [self a b]
  (or (or (and (< a b) (- 1)) (and (> a b) 1)) 0))
(set TsUtil.instance_f (TsUtil.new))
TsUtil

