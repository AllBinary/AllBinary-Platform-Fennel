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
;; package org.allbinary.game.layer
(var LevelLayersFinder {})
(tset package.loaded "org.allbinary.game.layer.LevelLayersFinder" LevelLayersFinder)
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
(var Enumeration (java_lazy "java.util.Enumeration"))
(var Layer (java_lazy "org.allbinary.layer.Layer"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var EnumerationUtil (java_lazy "org.allbinary.util.EnumerationUtil"))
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
(set LevelLayersFinder.__index LevelLayersFinder)
(set LevelLayersFinder.className "LevelLayersFinder")
(set LevelLayersFinder.javaClassName "org.allbinary.game.layer.LevelLayersFinder")
(fn LevelLayersFinder._init_fields [self]
  (set self.enumerationUtil (EnumerationUtil.getInstance)))
(fn LevelLayersFinder._jinit [self]
  (LevelLayersFinder._init_fields self)
  self)
(fn LevelLayersFinder.new []
  (LevelLayersFinder._jinit (setmetatable {} LevelLayersFinder)))
(fn LevelLayersFinder.getInstance []
  LevelLayersFinder.instance_f)
(fn LevelLayersFinder.get [self hashtable]
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (var list_jf (BasicArrayListD.new))
  (var enumeration (hashtable:keys))
  (var layerHashtableCanBeNull nil)
  (var integerCanBeNull nil)
  (var cachedIntegerCanBeNull nil)
  (while (self.enumerationUtil:hasMoreElements enumeration)
    (set layerHashtableCanBeNull (hashtable:get (self.enumerationUtil:nextElement enumeration)))
    (set integerCanBeNull (layerHashtableCanBeNull:get Layer.ID))
    (set cachedIntegerCanBeNull (smallIntegerSingletonFactory:getAt ((. (require "allbinary_java") "number_value") integerCanBeNull "intValue")))
    (if (not (pick-values 1 (list_jf:contains cachedIntegerCanBeNull)))
      (do
        (list_jf:add cachedIntegerCanBeNull))))
  list_jf)
(set LevelLayersFinder.instance_f (LevelLayersFinder.new))
LevelLayersFinder

