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
;; package org.allbinary.game.configuration.feature
(var Feature {})
(tset package.loaded "org.allbinary.game.configuration.feature.Feature" Feature)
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
(var ChangedGameFeatureListener (java_lazy "org.allbinary.game.configuration.event.ChangedGameFeatureListener"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set Feature.__index Feature)
(set Feature.className "Feature")
(set Feature.javaClassName "org.allbinary.game.configuration.feature.Feature")
(fn Feature._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil))))
(fn Feature._jinit [self name]
  (Feature._init_fields self)
  (set self.name_f name)
  (Feature.add name self)
  (: (ChangedGameFeatureListener.getInstance) "add" self)
  self)
(fn Feature.new [...]
  (var self (setmetatable {} Feature))
  (Feature._jinit self ...)
  self)
(fn Feature.getInstance [name]
  (Feature.hashtable:get name))
(fn Feature.add [name gameFeature]
  (Feature.hashtable:put name gameFeature)
  (values))
(fn Feature.toString [self]
  (self:getName))
(do
  (set Feature.__tostring (fn [self]
      (self:toString))))
(fn Feature.getName [self]
  self.name_f)
(set Feature.hashtable (: (StdUtil.getInstance) "createHashtable"))
Feature

