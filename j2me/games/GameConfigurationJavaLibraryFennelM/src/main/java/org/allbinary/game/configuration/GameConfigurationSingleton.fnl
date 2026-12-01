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
;; package org.allbinary.game.configuration
(var GameConfigurationSingleton {})
(tset package.loaded "org.allbinary.game.configuration.GameConfigurationSingleton" GameConfigurationSingleton)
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
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var GameConfiguration (java_lazy "org.allbinary.game.configuration.GameConfiguration"))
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
(set GameConfigurationSingleton.__index GameConfigurationSingleton)
(set GameConfigurationSingleton.className "GameConfigurationSingleton")
(set GameConfigurationSingleton.javaClassName "org.allbinary.game.configuration.GameConfigurationSingleton")
(fn GameConfigurationSingleton._init_fields [self]
  (if (= (. self "list") nil)
    (do
      (tset self "list" nil)))
  (if (= self.hashtable nil)
    (do
      (set self.hashtable nil))))
(fn GameConfigurationSingleton.getInstance []
  GameConfigurationSingleton.SINGLETON)
(fn GameConfigurationSingleton._jinit [self]
  (GameConfigurationSingleton._init_fields self)
  (tset self "list" (BasicArrayListD.new))
  (set self.hashtable (: (StdUtil.getInstance) "createHashtable"))
  self)
(fn GameConfigurationSingleton.new [...]
  (var self (setmetatable {} GameConfigurationSingleton))
  (GameConfigurationSingleton._jinit self ...)
  self)
(fn GameConfigurationSingleton.getInstanceByName [self name]
  (self.hashtable:get name))
(fn GameConfigurationSingleton.getOptionsBasicArrayList [self]
  (. self "list"))
(fn GameConfigurationSingleton.add [self gameConfiguration]
  (: (. self "list") "add" gameConfiguration)
  (values))
(fn GameConfigurationSingleton.getHashtable [self]
  self.hashtable)
(set GameConfigurationSingleton.SINGLETON (GameConfigurationSingleton.new))
GameConfigurationSingleton

