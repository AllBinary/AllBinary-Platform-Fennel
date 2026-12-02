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
;; package org.allbinary.logic.visual.transform
(var BasicTransformerInterface {})
(tset package.loaded "org.allbinary.logic.visual.transform.BasicTransformerInterface" BasicTransformerInterface)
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
(var URIResolver (java_lazy "javax.xml.transform.URIResolver"))
(var StreamSource (java_lazy "javax.xml.transform.stream.StreamSource"))
(var CompositeTransformInfoInterface (require "org.allbinary.logic.visual.transform.info.CompositeTransformInfoInterface"))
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
(set BasicTransformerInterface.__index BasicTransformerInterface)
(set BasicTransformerInterface.className "BasicTransformerInterface")
(set BasicTransformerInterface.javaClassName "org.allbinary.logic.visual.transform.BasicTransformerInterface")
(setmetatable BasicTransformerInterface {"__index" CompositeTransformInfoInterface})
(do
  (set BasicTransformerInterface.java_interfaces (fn []
      [CompositeTransformInfoInterface])))
(fn BasicTransformerInterface.setInputStream [self inputStream]
  (error "abstract method setInputStream")
  (values))
(fn BasicTransformerInterface.setURIResolver [self uriResolver]
  (error "abstract method setURIResolver")
  (values))
(fn BasicTransformerInterface.getStreamSource [self]
  (error "abstract method getStreamSource")
  (values))
(fn BasicTransformerInterface.getInputStream [self]
  (error "abstract method getInputStream")
  (values))
(fn BasicTransformerInterface.getURIResolver [self]
  (error "abstract method getURIResolver")
  (values))
(fn BasicTransformerInterface.translate [self xmlDocumentStr]
  (error "abstract method translate")
  (values))
BasicTransformerInterface

