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
;; package org.allbinary.data.tree.dom
(var URIResolverStrings {})
(tset package.loaded "org.allbinary.data.tree.dom.URIResolverStrings" URIResolverStrings)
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
(set URIResolverStrings.__index URIResolverStrings)
(set URIResolverStrings.className "URIResolverStrings")
(set URIResolverStrings.javaClassName "org.allbinary.data.tree.dom.URIResolverStrings")
(fn URIResolverStrings._init_fields [self]
  (set self.IMPORT_URL "/{import url}")
  (set self.ATTEMPT "attempt to use xsl:import: href=")
  (set self.BASE "\nBase= ")
  (set self.NEW_PATH "\nNew path= ")
  (set self.NOTE "\nNote: ")
  (set self.URL_GLOBAL " is a urlglobal")
  (set self.REQUIRED_EXTENSION "\nRequired Extension: ")
  (set self.RESOLVE "resolve"))
(fn URIResolverStrings._jinit [self]
  (URIResolverStrings._init_fields self)
  self)
(fn URIResolverStrings.new []
  (URIResolverStrings._jinit (setmetatable {} URIResolverStrings)))
(fn URIResolverStrings.getInstance []
  URIResolverStrings.instance_f)
(set URIResolverStrings.instance_f (URIResolverStrings.new))
URIResolverStrings

