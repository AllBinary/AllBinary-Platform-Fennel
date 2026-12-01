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
;; package org.allbinary.logic.communication.log.config.type
(var LogConfigType {})
(tset package.loaded "org.allbinary.logic.communication.log.config.type.LogConfigType" LogConfigType)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set LogConfigType.__index LogConfigType)
(set LogConfigType.className "LogConfigType")
(set LogConfigType.javaClassName "org.allbinary.logic.communication.log.config.type.LogConfigType")
(fn LogConfigType._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.description nil)
    (do
      (set self.description nil))))
(fn LogConfigType._jinit [self name description]
  (LogConfigType._init_fields self)
  (set self.name_f name)
  (set self.description description)
  (LogConfigType.availableLogConfigTypes:add self)
  self)
(fn LogConfigType.new [...]
  (var self (setmetatable {} LogConfigType))
  (LogConfigType._jinit self ...)
  self)
(fn LogConfigType.getName [self]
  self.name_f)
(fn LogConfigType.getDescription [self]
  self.description)
(fn LogConfigType.setName [self value]
  (set self.name_f value))
(fn LogConfigType.setDescription [self value]
  (set self.description value))
(set LogConfigType.availableLogConfigTypes (BasicArrayListD.new))
LogConfigType

