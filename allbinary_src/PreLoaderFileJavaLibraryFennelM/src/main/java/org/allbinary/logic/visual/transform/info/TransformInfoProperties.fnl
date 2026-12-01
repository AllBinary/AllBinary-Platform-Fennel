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
(var TransformInfoProperties {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoProperties" TransformInfoProperties)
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
(set TransformInfoProperties.__index TransformInfoProperties)
(set TransformInfoProperties.className "TransformInfoProperties")
(set TransformInfoProperties.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoProperties")
(fn TransformInfoProperties._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.label nil)
    (do
      (set self.label nil)))
  (if (= self.description nil)
    (do
      (set self.description nil)))
  (if (= self.objectFileName nil)
    (do
      (set self.objectFileName nil)))
  (if (= self.objectConfigFileName nil)
    (do
      (set self.objectConfigFileName nil)))
  (if (= self.templateFileName nil)
    (do
      (set self.templateFileName nil))))
(fn TransformInfoProperties._jinit [self name label description objectFileName objectConfigFileName templateFileName]
  (TransformInfoProperties._init_fields self)
  (set self.name_f name)
  (set self.label label)
  (set self.description description)
  (set self.objectFileName objectFileName)
  (set self.templateFileName templateFileName)
  (set self.objectConfigFileName objectConfigFileName)
  self)
(fn TransformInfoProperties.new [...]
  (var self (setmetatable {} TransformInfoProperties))
  (TransformInfoProperties._jinit self ...)
  self)
(fn TransformInfoProperties.setName [self value]
  (set self.name_f value))
(fn TransformInfoProperties.setDescription [self value]
  (set self.description value))
(fn TransformInfoProperties.setViewFile [self value]
  (set self.objectFileName value))
(fn TransformInfoProperties.setTemplateFile [self value]
  (set self.templateFileName value))
(fn TransformInfoProperties.setObjectConfigFile [self value]
  (set self.objectConfigFileName value))
(fn TransformInfoProperties.getName [self]
  self.name_f)
(fn TransformInfoProperties.getLabel [self]
  self.label)
(fn TransformInfoProperties.getDescription [self]
  self.description)
(fn TransformInfoProperties.getViewFile [self]
  self.objectFileName)
(fn TransformInfoProperties.getTemplateFile [self]
  self.templateFileName)
(fn TransformInfoProperties.getObjectConfigFile [self]
  self.objectConfigFileName)
TransformInfoProperties

