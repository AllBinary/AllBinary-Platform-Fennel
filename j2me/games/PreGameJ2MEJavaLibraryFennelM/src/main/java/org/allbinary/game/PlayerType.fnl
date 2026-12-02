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
;; package org.allbinary.game
(var PlayerType {})
(tset package.loaded "org.allbinary.game.PlayerType" PlayerType)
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
(set PlayerType.__index PlayerType)
(set PlayerType.className "PlayerType")
(set PlayerType.javaClassName "org.allbinary.game.PlayerType")
(fn PlayerType._init_fields [self]
  (if (= self.id nil)
    (do
      (set self.id 0)))
  (set self.name_f (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn PlayerType._jinit [self name value]
  (PlayerType._init_fields self)
  (set self.name_f name)
  (set self.id value)
  self)
(fn PlayerType.new [...]
  (var self (setmetatable {} PlayerType))
  (PlayerType._jinit self ...)
  self)
(fn PlayerType.getId [self]
  self.id)
(fn PlayerType.getName [self]
  self.name_f)
(fn PlayerType.toString [self]
  (self:getName))
(do
  (set PlayerType.__tostring (fn [self]
      (self:toString))))
PlayerType

