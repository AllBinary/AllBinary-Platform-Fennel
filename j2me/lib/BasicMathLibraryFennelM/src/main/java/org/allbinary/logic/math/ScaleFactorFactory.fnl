;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.logic.math
(var ScaleFactorFactory {})
(tset package.loaded "org.allbinary.logic.math.ScaleFactorFactory" ScaleFactorFactory)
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
(set ScaleFactorFactory.__index ScaleFactorFactory)
(set ScaleFactorFactory.className "ScaleFactorFactory")
(set ScaleFactorFactory.javaClassName "org.allbinary.logic.math.ScaleFactorFactory")
(fn ScaleFactorFactory._init_fields [self]
  (set self.DEFAULT_SCALE_FACTOR 10)
  (set self.DEFAULT_SCALE_VALUE 1024))
(fn ScaleFactorFactory._jinit [self]
  (ScaleFactorFactory._init_fields self)
  self)
(fn ScaleFactorFactory.new []
  (ScaleFactorFactory._jinit (setmetatable {} ScaleFactorFactory)))
(fn ScaleFactorFactory.getInstance []
  ScaleFactorFactory.instance_f)
(set ScaleFactorFactory.instance_f (ScaleFactorFactory.new))
ScaleFactorFactory

