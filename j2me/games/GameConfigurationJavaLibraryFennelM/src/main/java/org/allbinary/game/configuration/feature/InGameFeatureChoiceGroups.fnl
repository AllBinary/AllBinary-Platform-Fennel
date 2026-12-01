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
(var InGameFeatureChoiceGroups {})
(tset package.loaded "org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups" InGameFeatureChoiceGroups)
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
(set InGameFeatureChoiceGroups.__index InGameFeatureChoiceGroups)
(set InGameFeatureChoiceGroups.className "InGameFeatureChoiceGroups")
(set InGameFeatureChoiceGroups.javaClassName "org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups")
(fn InGameFeatureChoiceGroups._init_fields [self]
  (set self.hashtable (: (StdUtil.getInstance) "createHashtable")))
(fn InGameFeatureChoiceGroups._jinit [self]
  (InGameFeatureChoiceGroups._init_fields self)
  self)
(fn InGameFeatureChoiceGroups.new [...]
  (var self (setmetatable {} InGameFeatureChoiceGroups))
  (InGameFeatureChoiceGroups._jinit self ...)
  self)
(fn InGameFeatureChoiceGroups.getExclusiveInstance []
  InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive)
(fn InGameFeatureChoiceGroups.getMultipleInstance []
  InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple)
(fn InGameFeatureChoiceGroups.get [self]
  self.hashtable)
(fn InGameFeatureChoiceGroups.add [self name list_jf]
  (self.hashtable:put name list_jf)
  (values))
(set InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive (InGameFeatureChoiceGroups.new))
(set InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple (InGameFeatureChoiceGroups.new))
InGameFeatureChoiceGroups

