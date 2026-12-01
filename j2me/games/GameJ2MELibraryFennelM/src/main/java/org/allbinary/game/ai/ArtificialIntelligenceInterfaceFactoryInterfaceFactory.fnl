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
;; package org.allbinary.game.ai
(var ArtificialIntelligenceInterfaceFactoryInterfaceFactory {})
(tset package.loaded "org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory" ArtificialIntelligenceInterfaceFactoryInterfaceFactory)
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
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var ArtificialIntelligenceInterfaceFactoryInterface (java_lazy "org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface"))
(var BasicAI (java_lazy "org.allbinary.game.ai.BasicAI"))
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
(set ArtificialIntelligenceInterfaceFactoryInterfaceFactory.__index ArtificialIntelligenceInterfaceFactoryInterfaceFactory)
(set ArtificialIntelligenceInterfaceFactoryInterfaceFactory.className "ArtificialIntelligenceInterfaceFactoryInterfaceFactory")
(set ArtificialIntelligenceInterfaceFactoryInterfaceFactory.javaClassName "org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory")
(fn ArtificialIntelligenceInterfaceFactoryInterfaceFactory._init_fields [self]
  (tset self "list" (: (BasicArrayListUtil.getInstance) "getImmutableInstance")))
(fn ArtificialIntelligenceInterfaceFactoryInterfaceFactory._jinit [self]
  (ArtificialIntelligenceInterfaceFactoryInterfaceFactory._init_fields self)
  self)
(fn ArtificialIntelligenceInterfaceFactoryInterfaceFactory.new []
  (ArtificialIntelligenceInterfaceFactoryInterfaceFactory._jinit (setmetatable {} ArtificialIntelligenceInterfaceFactoryInterfaceFactory)))
(fn ArtificialIntelligenceInterfaceFactoryInterfaceFactory.clear [self]
  (tset self "list" (BasicArrayListD.new)))
(fn ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance []
  ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON)
(fn ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstanceFromCollection [self hashtable]
  (var typeInteger (hashtable:get BasicAI.ID))
  (var type ((. (require "allbinary_java") "number_value") typeInteger "intValue"))
  (var artificialIntelligenceInterfaceFactoryInterface (. (. (. self "list") "objectArray") (+ (- type 1) 1)))
  artificialIntelligenceInterfaceFactoryInterface)
(fn ArtificialIntelligenceInterfaceFactoryInterfaceFactory.add [self artificialIntelligenceInterfaceFactoryInterface]
  (: (. self "list") "add" artificialIntelligenceInterfaceFactoryInterface)
  (values))
(set ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON (ArtificialIntelligenceInterfaceFactoryInterfaceFactory.new))
ArtificialIntelligenceInterfaceFactoryInterfaceFactory

