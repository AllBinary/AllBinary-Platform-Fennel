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
;; package org.allbinary.logic.visual.transform.info.objectConfig
(var TransformInfoObjectConfigInterface {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface" TransformInfoObjectConfigInterface)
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
(var DomDocumentMappingInterface (require "org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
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
(set TransformInfoObjectConfigInterface.__index TransformInfoObjectConfigInterface)
(set TransformInfoObjectConfigInterface.className "TransformInfoObjectConfigInterface")
(set TransformInfoObjectConfigInterface.javaClassName "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface")
(setmetatable TransformInfoObjectConfigInterface {"__index" DomDocumentMappingInterface})
(do
  (set TransformInfoObjectConfigInterface.java_interfaces (fn []
      [DomDocumentMappingInterface])))
(fn TransformInfoObjectConfigInterface.containsView [self transformInfoInterface]
  (error "abstract method containsView")
  (values))
(fn TransformInfoObjectConfigInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn TransformInfoObjectConfigInterface.getTransformsGroup [self group]
  (error "abstract method getTransformsGroup")
  (values))
(fn TransformInfoObjectConfigInterface.getTransforms [self]
  (error "abstract method getTransforms")
  (values))
(fn TransformInfoObjectConfigInterface.getParentTransforms [self]
  (error "abstract method getParentTransforms")
  (values))
(fn TransformInfoObjectConfigInterface.getGroupTransforms [self]
  (error "abstract method getGroupTransforms")
  (values))
(fn TransformInfoObjectConfigInterface.getOutputTypeName [self]
  (error "abstract method getOutputTypeName")
  (values))
(fn TransformInfoObjectConfigInterface.setOutputTypeName [self value]
  (error "abstract method setOutputTypeName")
  (values))
(fn TransformInfoObjectConfigInterface.getInputOutputTypeName [self]
  (error "abstract method getInputOutputTypeName")
  (values))
(fn TransformInfoObjectConfigInterface.getInputOutputTypeFile [self]
  (error "abstract method getInputOutputTypeFile")
  (values))
(fn TransformInfoObjectConfigInterface.getImportUriPath [self]
  (error "abstract method getImportUriPath")
  (values))
(fn TransformInfoObjectConfigInterface.toString [self]
  (error "abstract method toString")
  (values))
(do
  (set TransformInfoObjectConfigInterface.__tostring (fn [self]
      (self:toString))))
TransformInfoObjectConfigInterface

