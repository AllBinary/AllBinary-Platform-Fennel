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
;; package org.allbinary.game.midlet
(var LicenseLoadingTypeFactory {})
(tset package.loaded "org.allbinary.game.midlet.LicenseLoadingTypeFactory" LicenseLoadingTypeFactory)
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
(var LicenseLoadingType (java_lazy "org.allbinary.game.midlet.LicenseLoadingType"))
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
(set LicenseLoadingTypeFactory.__index LicenseLoadingTypeFactory)
(set LicenseLoadingTypeFactory.className "LicenseLoadingTypeFactory")
(set LicenseLoadingTypeFactory.javaClassName "org.allbinary.game.midlet.LicenseLoadingTypeFactory")
(fn LicenseLoadingTypeFactory._init_fields [self]
  (set self.INITIAL_LOADING (LicenseLoadingType.new "Initial Loading"))
  (set self.GAME_START (LicenseLoadingType.new "Game Start"))
  (set self.LOGIN (LicenseLoadingType.new "Login"))
  (set self.OTHER (LicenseLoadingType.new "Other/Usually The First Non Demo Level")))
(fn LicenseLoadingTypeFactory._jinit [self]
  (LicenseLoadingTypeFactory._init_fields self)
  self)
(fn LicenseLoadingTypeFactory.new []
  (LicenseLoadingTypeFactory._jinit (setmetatable {} LicenseLoadingTypeFactory)))
(fn LicenseLoadingTypeFactory.getIntance []
  LicenseLoadingTypeFactory.instance_f)
(set LicenseLoadingTypeFactory.instance_f (LicenseLoadingTypeFactory.new))
LicenseLoadingTypeFactory

