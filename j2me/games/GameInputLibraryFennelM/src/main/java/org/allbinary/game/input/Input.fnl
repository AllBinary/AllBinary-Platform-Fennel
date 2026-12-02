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
;; package org.allbinary.game.input
(var Input {})
(tset package.loaded "org.allbinary.game.input.Input" Input)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set Input.__index Input)
(set Input.className "Input")
(set Input.javaClassName "org.allbinary.game.input.Input")
(fn Input._init_fields [self]
  (if (= self.id nil)
    (do
      (set self.id 0)))
  (set self.name_f (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn Input._jinit [self id name]
  (Input._init_fields self)
  (self:setId id)
  (self:setName name)
  self)
(fn Input.new [...]
  (var self (setmetatable {} Input))
  (Input._jinit self ...)
  self)
(fn Input.getId [self]
  self.id)
(fn Input.setId [self key]
  (set self.id key))
(fn Input.getName [self]
  self.name_f)
(fn Input.setName [self keyName]
  (set self.name_f keyName))
(fn Input.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Name: ")
  (stringBuffer:append (self:getName))
  (stringBuffer:append " Id: ")
  (stringBuffer:appendint (self:getId))
  (tostring stringBuffer))
(do
  (set Input.__tostring (fn [self]
      (self:toString))))
Input

