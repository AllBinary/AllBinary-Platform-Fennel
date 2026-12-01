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
;; package org.allbinary.layer
(var LayerInterfaceFactory {})
(tset package.loaded "org.allbinary.layer.LayerInterfaceFactory" LayerInterfaceFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var Layer (java_lazy "org.allbinary.layer.Layer"))
(var LayerInterfaceFactoryInterface (java_lazy "org.allbinary.layer.LayerInterfaceFactoryInterface"))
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
(set LayerInterfaceFactory.__index LayerInterfaceFactory)
(set LayerInterfaceFactory.className "LayerInterfaceFactory")
(set LayerInterfaceFactory.javaClassName "org.allbinary.layer.LayerInterfaceFactory")
(fn LayerInterfaceFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (tset self "list" (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (set self.HASHTABLE_LABEL "Hashtable: "))
(fn LayerInterfaceFactory._jinit [self]
  (LayerInterfaceFactory._init_fields self)
  self)
(fn LayerInterfaceFactory.new []
  (LayerInterfaceFactory._jinit (setmetatable {} LayerInterfaceFactory)))
(fn LayerInterfaceFactory.getInstance []
  LayerInterfaceFactory.SINGLETON)
(fn LayerInterfaceFactory.init [self]
  (tset self "list" (BasicArrayListD.new)))
(fn LayerInterfaceFactory.getNexInstance [self hashtable x y z]
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.HASHTABLE_LABEL) "append" (: (StringUtil.getInstance) "toString" hashtable))) self commonStrings.GET_INSTANCE)
  (var typeInteger (hashtable:get Layer.ID))
  (var layerInterfaceFactoryInterface (. (. (. self "list") "objectArray") (+ (- ((. (require "allbinary_java") "number_value") typeInteger "intValue") 1) 1)))
  (layerInterfaceFactoryInterface:getNextInstance hashtable x y z))
(fn LayerInterfaceFactory.add [self layerInterfaceFactoryInterface]
  (: (. self "list") "add" layerInterfaceFactoryInterface)
  (values))
(set LayerInterfaceFactory.SINGLETON (LayerInterfaceFactory.new))
LayerInterfaceFactory

