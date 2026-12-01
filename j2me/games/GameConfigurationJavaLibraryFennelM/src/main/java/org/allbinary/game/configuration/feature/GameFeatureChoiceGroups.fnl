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
(var GameFeatureChoiceGroups {})
(tset package.loaded "org.allbinary.game.configuration.feature.GameFeatureChoiceGroups" GameFeatureChoiceGroups)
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
(set GameFeatureChoiceGroups.__index GameFeatureChoiceGroups)
(set GameFeatureChoiceGroups.className "GameFeatureChoiceGroups")
(set GameFeatureChoiceGroups.javaClassName "org.allbinary.game.configuration.feature.GameFeatureChoiceGroups")
(fn GameFeatureChoiceGroups._init_fields [self]
  (set self.hashtable (: (StdUtil.getInstance) "createHashtable")))
(fn GameFeatureChoiceGroups._jinit [self]
  (GameFeatureChoiceGroups._init_fields self)
  self)
(fn GameFeatureChoiceGroups.new [...]
  (var self (setmetatable {} GameFeatureChoiceGroups))
  (GameFeatureChoiceGroups._jinit self ...)
  self)
(fn GameFeatureChoiceGroups.getExclusiveInstance []
  GameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive)
(fn GameFeatureChoiceGroups.getMultipleInstance []
  GameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple)
(fn GameFeatureChoiceGroups.get [self]
  self.hashtable)
(fn GameFeatureChoiceGroups.add [self name list_jf]
  (self.hashtable:put name list_jf)
  (values))
(set GameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive (GameFeatureChoiceGroups.new))
(set GameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple (GameFeatureChoiceGroups.new))
GameFeatureChoiceGroups

