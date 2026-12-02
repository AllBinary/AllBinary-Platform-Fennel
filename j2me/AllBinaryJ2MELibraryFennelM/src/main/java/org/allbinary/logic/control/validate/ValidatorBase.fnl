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
;; package org.allbinary.logic.control.validate
(var ValidatorBase {})
(tset package.loaded "org.allbinary.logic.control.validate.ValidatorBase" ValidatorBase)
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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var ValidatorBaseInterface (require "org.allbinary.logic.control.validate.ValidatorBaseInterface"))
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
(set ValidatorBase.__index ValidatorBase)
(set ValidatorBase.className "ValidatorBase")
(set ValidatorBase.javaClassName "org.allbinary.logic.control.validate.ValidatorBase")
(set ValidatorBase.java_implements " ValidatorBaseInterface ")
(do
  (set ValidatorBase.java_interfaces (fn []
      [ValidatorBaseInterface])))
(fn ValidatorBase.getInstance []
  ValidatorBase.instance_f)
(fn ValidatorBase._jinit [self]
  self)
(fn ValidatorBase.new [...]
  (var self (setmetatable {} ValidatorBase))
  (ValidatorBase._jinit self ...)
  self)
(fn ValidatorBase.isValid [self]
  (. (BooleanFactory.getInstance) "TRUE"))
(fn ValidatorBase.validationInfo [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn ValidatorBase.toHashtable [self]
  (. (StdUtil.getInstance) "NULL_TABLE"))
(fn ValidatorBase.toList [self]
  (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
(set ValidatorBase.instance_f (ValidatorBase.new))
ValidatorBase

