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
;; package org.osgi.framework
(var NullServiceReferenceFactory {})
(tset package.loaded "org.osgi.framework.NullServiceReferenceFactory" NullServiceReferenceFactory)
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
(var NullServiceReference (java_lazy "org.osgi.framework.NullServiceReference"))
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
(set NullServiceReferenceFactory.__index NullServiceReferenceFactory)
(set NullServiceReferenceFactory.className "NullServiceReferenceFactory")
(set NullServiceReferenceFactory.javaClassName "org.osgi.framework.NullServiceReferenceFactory")
(fn NullServiceReferenceFactory._init_fields [self]
  (set self.NULL_SERVICE_REFERENCE (NullServiceReference.new)))
(fn NullServiceReferenceFactory._jinit [self]
  (NullServiceReferenceFactory._init_fields self)
  self)
(fn NullServiceReferenceFactory.new []
  (NullServiceReferenceFactory._jinit (setmetatable {} NullServiceReferenceFactory)))
(fn NullServiceReferenceFactory.getInstance []
  NullServiceReferenceFactory.instance_f)
(set NullServiceReferenceFactory.instance_f (NullServiceReferenceFactory.new))
NullServiceReferenceFactory

