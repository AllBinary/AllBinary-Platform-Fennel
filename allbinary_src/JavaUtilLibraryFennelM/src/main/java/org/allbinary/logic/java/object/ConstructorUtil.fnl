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
;; package org.allbinary.logic.java.anyType
(var ConstructorUtil {})
(tset package.loaded "org.allbinary.logic.java.anyType.ConstructorUtil" ConstructorUtil)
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
(var Constructor (java_lazy "java.lang.reflect.Constructor"))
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
(set ConstructorUtil.__index ConstructorUtil)
(set ConstructorUtil.className "ConstructorUtil")
(set ConstructorUtil.javaClassName "org.allbinary.logic.java.anyType.ConstructorUtil")
(fn ConstructorUtil._jinit [self]
  self)
(fn ConstructorUtil.new [...]
  (var self (setmetatable {} ConstructorUtil))
  (ConstructorUtil._jinit self ...)
  self)
(fn ConstructorUtil.viewAll [myClass lineBreak]
  (var stringBuffer (StringMaker.new))
  (var constructor (myClass:getConstructors))
  (stringBuffer:append "Constructors: ")
  (stringBuffer:append lineBreak)
  (for [index 0 (- (or constructor.n (length constructor)) 1)]
    (stringBuffer:append (ConstructorUtil.view (. constructor (+ index 1)) lineBreak)))
  (tostring stringBuffer))
(fn ConstructorUtil.view [constructor lineBreak]
  (if (not (rawequal constructor nil))
    (do
      (var commonSeps (CommonSeps.getInstance))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (constructor:getName))
      (var classes (constructor:getParameterTypes))
      (for [index 0 (- (or classes.n (length classes)) 1)]
        (stringBuffer:append commonSeps.SPACE)
        (stringBuffer:append (: (. classes (+ index 1)) "getName"))
        (stringBuffer:append commonSeps.COLON)
        (stringBuffer:appendint index))
      (stringBuffer:append lineBreak)
      (tostring stringBuffer))
    (do
      "Constructor Null")))
ConstructorUtil

