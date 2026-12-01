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
(var TransformInfoData {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoData" TransformInfoData)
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
(set TransformInfoData.__index TransformInfoData)
(set TransformInfoData.className "TransformInfoData")
(set TransformInfoData.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoData")
(fn TransformInfoData._init_fields [self]
  (set self.PARENT "TRANSFORM_INFO_PARENT")
  (set self.MAPPED "TRANSFORM_INFO_MAPPED")
  (set self.NAME "TRANSFORM_INFO_NAME")
  (set self.DESCRIPTION "TRANSFORM_INFO_DESCRIPTION")
  (set self.CATEGORY "TRANSFORM_INFO_CATEGORY")
  (set self.OBJECTFILENAME "TRANSFORM_INFO_OBJECTFILENAME")
  (set self.OBJECT "TRANSFORM_INFO_OBJECT")
  (set self.OBJECTCONFIGFILENAME "TRANSFORM_INFO_OBJECTCONFIGFILENAME")
  (set self.OBJECTCONFIG "TRANSFORM_INFO_OBJECTCONFIG")
  (set self.TEMPLATEFILENAME "TRANSFORM_INFO_TEMPLATEFILENAME")
  (set self.TEMPLATE "TRANSFORM_INFO_TEMPLATE")
  (set self.DATAFILENAME "TRANSFORM_INFO_DATAFILENAME")
  (set self.DATA "TRANSFORM_INFO_DATA")
  (set self.LABEL "TRANSFORM_INFO_LABEL")
  (set self.OWNER (.. ((. (require "allbinary_java") "to_string") "OWNER_") ((. (require "allbinary_java") "to_string") self.NAME)))
  (set self.PARTIAL (.. ((. (require "allbinary_java") "to_string") "PARTIAL_") ((. (require "allbinary_java") "to_string") self.NAME))))
(fn TransformInfoData.getInstance []
  TransformInfoData.instance_f)
(fn TransformInfoData._jinit [self]
  (TransformInfoData._init_fields self)
  self)
(fn TransformInfoData.new [...]
  (var self (setmetatable {} TransformInfoData))
  (TransformInfoData._jinit self ...)
  self)
(set TransformInfoData.instance_f (TransformInfoData.new))
TransformInfoData

