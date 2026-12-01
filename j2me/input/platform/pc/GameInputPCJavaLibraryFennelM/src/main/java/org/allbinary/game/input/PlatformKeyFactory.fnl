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
(var PlatformKeyFactory {})
(tset package.loaded "org.allbinary.game.input.PlatformKeyFactory" PlatformKeyFactory)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var PCGameKey (java_lazy "org.allbinary.game.input.PCGameKey"))
(var PCKeyFactory (java_lazy "org.allbinary.game.input.PCKeyFactory"))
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
(set PlatformKeyFactory.__index PlatformKeyFactory)
(set PlatformKeyFactory.className "PlatformKeyFactory")
(set PlatformKeyFactory.javaClassName "org.allbinary.game.input.PlatformKeyFactory")
(fn PlatformKeyFactory._jinit [self]
  self)
(fn PlatformKeyFactory.new []
  (PlatformKeyFactory._jinit (setmetatable {} PlatformKeyFactory)))
(fn PlatformKeyFactory.getInstance []
  (if (rawequal PlatformKeyFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set PlatformKeyFactory.instance_f (PlatformKeyFactory.new))))
  PlatformKeyFactory.instance_f)
(fn PlatformKeyFactory.getString [self keyCode]
  (PCGameKey.getString keyCode))
(fn PlatformKeyFactory.isSubmission [self input]
  (: (PCKeyFactory.getInstance) "isSubmission" input))
(fn PlatformKeyFactory.isDelete [self input]
  (: (PCKeyFactory.getInstance) "isDelete" input))
(fn PlatformKeyFactory.isBackSpace [self input]
  (: (PCKeyFactory.getInstance) "isBackSpace" input))
(fn PlatformKeyFactory.isUp [self input]
  (: (PCKeyFactory.getInstance) "isUp" input))
(fn PlatformKeyFactory.isDown [self input]
  (: (PCKeyFactory.getInstance) "isDown" input))
(fn PlatformKeyFactory.isEnter [self input]
  (: (PCKeyFactory.getInstance) "isEnter" input))
(fn PlatformKeyFactory.isLeft [self input]
  (: (PCKeyFactory.getInstance) "isLeft" input))
(fn PlatformKeyFactory.isRight [self input]
  (: (PCKeyFactory.getInstance) "isRight" input))
(set PlatformKeyFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
PlatformKeyFactory

