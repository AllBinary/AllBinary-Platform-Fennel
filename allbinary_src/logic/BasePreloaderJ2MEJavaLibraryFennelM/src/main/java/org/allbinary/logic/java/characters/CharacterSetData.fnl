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
;; package org.allbinary.logic.java.characters
(var CharacterSetData {})
(tset package.loaded "org.allbinary.logic.java.characters.CharacterSetData" CharacterSetData)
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
(set CharacterSetData.__index CharacterSetData)
(set CharacterSetData.className "CharacterSetData")
(set CharacterSetData.javaClassName "org.allbinary.logic.java.characters.CharacterSetData")
(fn CharacterSetData._init_fields [self]
  (set self.US_ASCII "US-ASCII")
  (set self.ISO_8859_1 "ISO-8859-1")
  (set self.UTF_8 "UTF-8")
  (set self.UTF_16 "UTF-16")
  (set self.UTF_16BE "UTF-16BE")
  (set self.UTF_16LE "UTF-16LE"))
(fn CharacterSetData.getInstance []
  CharacterSetData.instance_f)
(fn CharacterSetData._jinit [self]
  (CharacterSetData._init_fields self)
  self)
(fn CharacterSetData.new [...]
  (var self (setmetatable {} CharacterSetData))
  (CharacterSetData._jinit self ...)
  self)
(set CharacterSetData.instance_f (CharacterSetData.new))
CharacterSetData

