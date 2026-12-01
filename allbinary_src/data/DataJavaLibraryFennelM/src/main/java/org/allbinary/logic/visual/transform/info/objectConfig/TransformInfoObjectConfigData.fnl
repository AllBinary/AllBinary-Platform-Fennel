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
(var TransformInfoObjectConfigData {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData" TransformInfoObjectConfigData)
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
(var CommonDataFileStrings (java_lazy "org.allbinary.logic.io.file.CommonDataFileStrings"))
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
(set TransformInfoObjectConfigData.__index TransformInfoObjectConfigData)
(set TransformInfoObjectConfigData.className "TransformInfoObjectConfigData")
(set TransformInfoObjectConfigData.javaClassName "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData")
(fn TransformInfoObjectConfigData._init_fields [self]
  (set self.NAME "OBJECTCONFIG_NAME")
  (set self.VARKEY "$")
  (set self.UNCRYPTED_EXTENSION (. (CommonDataFileStrings.getInstance) "UNCRYPTED_EXTENSION"))
  (set self.ENCRYPTED_EXTENSION (. (CommonDataFileStrings.getInstance) "ENCRYPTED_EXTENSION")))
(fn TransformInfoObjectConfigData.getInstance []
  TransformInfoObjectConfigData.instance_f)
(fn TransformInfoObjectConfigData._jinit [self]
  (TransformInfoObjectConfigData._init_fields self)
  self)
(fn TransformInfoObjectConfigData.new [...]
  (var self (setmetatable {} TransformInfoObjectConfigData))
  (TransformInfoObjectConfigData._jinit self ...)
  self)
(set TransformInfoObjectConfigData.instance_f (TransformInfoObjectConfigData.new))
TransformInfoObjectConfigData

