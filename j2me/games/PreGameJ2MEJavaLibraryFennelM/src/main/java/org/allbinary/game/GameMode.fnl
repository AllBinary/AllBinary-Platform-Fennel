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
(var GameMode {})
(tset package.loaded "org.allbinary.game.GameMode" GameMode)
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
(set GameMode.__index GameMode)
(set GameMode.className "GameMode")
(set GameMode.javaClassName "org.allbinary.game.GameMode")
(fn GameMode._init_fields [self]
  (set self.name_f (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn GameMode._jinit [self name]
  (GameMode._init_fields self)
  (self:setName name)
  self)
(fn GameMode.new [...]
  (var self (setmetatable {} GameMode))
  (GameMode._jinit self ...)
  self)
(fn GameMode.setName [self name]
  (set self.name_f name))
(fn GameMode.getName [self]
  self.name_f)
(fn GameMode.toString [self]
  (self:getName))
(do
  (set GameMode.__tostring (fn [self]
      (self:toString))))
(set GameMode.NONE (GameMode.new (. (StringUtil.getInstance) "NULL_STRING")))
(set GameMode.SERVER (GameMode.new "Server"))
(set GameMode.CLIENT (GameMode.new "Client"))
GameMode

