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
;; package org.allbinary.logic.system
(var SoftwareInformation {})
(tset package.loaded "org.allbinary.logic.system.SoftwareInformation" SoftwareInformation)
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
(var KotlinUtil (java_lazy "org.allbinary.KotlinUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set SoftwareInformation.__index SoftwareInformation)
(set SoftwareInformation.className "SoftwareInformation")
(set SoftwareInformation.javaClassName "org.allbinary.logic.system.SoftwareInformation")
(fn SoftwareInformation._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.shortName nil)
    (do
      (set self.shortName nil)))
  (if (= self.version nil)
    (do
      (set self.version nil))))
(fn SoftwareInformation._jinit [self name version shortName]
  (SoftwareInformation._init_fields self)
  (set self.name_f name)
  (set self.version version)
  (set self.shortName (tostring (: (: (StringMaker.new) "append" shortName) "append" (KotlinUtil.getShortName))))
  self)
(fn SoftwareInformation.new [...]
  (var self (setmetatable {} SoftwareInformation))
  (SoftwareInformation._jinit self ...)
  self)
(fn SoftwareInformation.getName [self]
  self.name_f)
(fn SoftwareInformation.getVersion [self]
  self.version)
(fn SoftwareInformation.toShortString [self]
  self.shortName)
(fn SoftwareInformation.toString [self]
  (var NAME "Name: ")
  (var VERSION "Version: ")
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append NAME)
  (stringBuffer:append (self:getName))
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append VERSION)
  (stringBuffer:append (self:getVersion))
  (tostring stringBuffer))
(do
  (set SoftwareInformation.__tostring (fn [self]
      (self:toString))))
SoftwareInformation

