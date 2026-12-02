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
;; package org.allbinary.logic.visual.transform.info
(var TransformInfoInterface {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoInterface" TransformInfoInterface)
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
(var TableMappingInterface (require "org.allbinary.data.tables.TableMappingInterface"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var TransformInfoObjectConfigInterface (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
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
(set TransformInfoInterface.__index TransformInfoInterface)
(set TransformInfoInterface.className "TransformInfoInterface")
(set TransformInfoInterface.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoInterface")
(setmetatable TransformInfoInterface {"__index" TableMappingInterface})
(do
  (set TransformInfoInterface.java_interfaces (fn []
      [TableMappingInterface])))
(fn TransformInfoInterface.log [self]
  (error "abstract method log")
  (values))
(fn TransformInfoInterface.override [self hashMap]
  (error "abstract method override")
  (values))
(fn TransformInfoInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn TransformInfoInterface.setStoreName [self value]
  (error "abstract method setStoreName")
  (values))
(fn TransformInfoInterface.getStoreName [self]
  (error "abstract method getStoreName")
  (values))
(fn TransformInfoInterface.getObjectFile [self]
  (error "abstract method getObjectFile")
  (values))
(fn TransformInfoInterface.getObject [self]
  (error "abstract method getObject")
  (values))
(fn TransformInfoInterface.getTemplateFilePath [self]
  (error "abstract method getTemplateFilePath")
  (values))
(fn TransformInfoInterface.getTemplateFile [self]
  (error "abstract method getTemplateFile")
  (values))
(fn TransformInfoInterface.getTemplate [self]
  (error "abstract method getTemplate")
  (values))
(fn TransformInfoInterface.getDataFilePath [self]
  (error "abstract method getDataFilePath")
  (values))
(fn TransformInfoInterface.getDataFile [self]
  (error "abstract method getDataFile")
  (values))
(fn TransformInfoInterface.getDataDocument [self]
  (error "abstract method getDataDocument")
  (values))
(fn TransformInfoInterface.setName [self value]
  (error "abstract method setName")
  (values))
(fn TransformInfoInterface.setObjectFile [self value]
  (error "abstract method setObjectFile")
  (values))
(fn TransformInfoInterface.setObject [self anyType]
  (error "abstract method setObject")
  (values))
(fn TransformInfoInterface.setObjectConfigInterface [self transformInfoObjectConfigInterface]
  (error "abstract method setObjectConfigInterface")
  (values))
(fn TransformInfoInterface.getObjectConfigInterface [self]
  (error "abstract method getObjectConfigInterface")
  (values))
(fn TransformInfoInterface.setTemplateFile [self value]
  (error "abstract method setTemplateFile")
  (values))
(fn TransformInfoInterface.setTemplate [self value]
  (error "abstract method setTemplate")
  (values))
(fn TransformInfoInterface.setDataFile [self value]
  (error "abstract method setDataFile")
  (values))
(fn TransformInfoInterface.setData [self value]
  (error "abstract method setData")
  (values))
(fn TransformInfoInterface.setChild [self]
  (error "abstract method setChild")
  (values))
(fn TransformInfoInterface.isChild [self]
  (error "abstract method isChild")
  (values))
TransformInfoInterface

