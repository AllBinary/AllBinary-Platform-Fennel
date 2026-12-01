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
;; package org.allbinary.data.tables.transform.info
(var TransformInfoEntityBuilder {})
(tset package.loaded "org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder" TransformInfoEntityBuilder)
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
(var TransformInfoHttpStoreFactory (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreFactory"))
(var TransformInfoObjectConfigAndManipulatorFactory (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory"))
(var TransformInfoObjectConfigGeneratorFactory (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory"))
(var TransformInfoEntity (java_lazy "org.allbinary.data.tables.transform.info.TransformInfoEntity"))
(var TransformInfoEntityFactory (java_lazy "org.allbinary.data.tables.transform.info.TransformInfoEntityFactory"))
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
(set TransformInfoEntityBuilder.__index TransformInfoEntityBuilder)
(set TransformInfoEntityBuilder.className "TransformInfoEntityBuilder")
(set TransformInfoEntityBuilder.javaClassName "org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder")
(fn TransformInfoEntityBuilder._jinit [self]
  self)
(fn TransformInfoEntityBuilder.new []
  (TransformInfoEntityBuilder._jinit (setmetatable {} TransformInfoEntityBuilder)))
(fn TransformInfoEntityBuilder.getInstance []
  (TransformInfoEntityFactory.getInstance (TransformInfoObjectConfigGeneratorFactory.getInstance) (TransformInfoObjectConfigAndManipulatorFactory.getInstance) (TransformInfoHttpStoreFactory.getInstance)))
TransformInfoEntityBuilder

