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
;; package org.allbinary.logic.system.security.licensing
(var LockableFeatureFactory {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.LockableFeatureFactory" LockableFeatureFactory)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set LockableFeatureFactory.__index LockableFeatureFactory)
(set LockableFeatureFactory.className "LockableFeatureFactory")
(set LockableFeatureFactory.javaClassName "org.allbinary.logic.system.security.licensing.LockableFeatureFactory")
(fn LockableFeatureFactory._init_fields [self]
  (tset self "list" (BasicArrayListD.new)))
(fn LockableFeatureFactory._jinit [self]
  (LockableFeatureFactory._init_fields self)
  self)
(fn LockableFeatureFactory.new []
  (LockableFeatureFactory._jinit (setmetatable {} LockableFeatureFactory)))
(fn LockableFeatureFactory.getInstance []
  LockableFeatureFactory.instance_f)
(fn LockableFeatureFactory.getList [self]
  (. self "list"))
(set LockableFeatureFactory.instance_f (LockableFeatureFactory.new))
LockableFeatureFactory

