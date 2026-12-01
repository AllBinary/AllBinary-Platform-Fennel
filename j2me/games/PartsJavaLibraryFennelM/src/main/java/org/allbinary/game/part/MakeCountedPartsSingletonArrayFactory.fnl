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
;; package org.allbinary.game.part
(var MakeCountedPartsSingletonArrayFactory {})
(tset package.loaded "org.allbinary.game.part.MakeCountedPartsSingletonArrayFactory" MakeCountedPartsSingletonArrayFactory)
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
(var CountedPickedUpLayerInterfaceFactory (java_lazy "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory"))
(var CountedPickedUpLayerInterfaceFactoryPool (java_lazy "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var CountedLayerInterfaceFactoryPart (java_lazy "org.allbinary.game.part.CountedLayerInterfaceFactoryPart"))
(var PartInterface (java_lazy "org.allbinary.game.part.PartInterface"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set MakeCountedPartsSingletonArrayFactory.__index MakeCountedPartsSingletonArrayFactory)
(set MakeCountedPartsSingletonArrayFactory.className "MakeCountedPartsSingletonArrayFactory")
(set MakeCountedPartsSingletonArrayFactory.javaClassName "org.allbinary.game.part.MakeCountedPartsSingletonArrayFactory")
(fn MakeCountedPartsSingletonArrayFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (tset self "list" (: (BasicArrayListUtil.getInstance) "getImmutableInstance")))
(fn MakeCountedPartsSingletonArrayFactory._jinit [self]
  (MakeCountedPartsSingletonArrayFactory._init_fields self)
  self)
(fn MakeCountedPartsSingletonArrayFactory.new []
  (MakeCountedPartsSingletonArrayFactory._jinit (setmetatable {} MakeCountedPartsSingletonArrayFactory)))
(fn MakeCountedPartsSingletonArrayFactory.getInstance []
  MakeCountedPartsSingletonArrayFactory.instance_f)
(fn MakeCountedPartsSingletonArrayFactory.getUpdated [self partInterfaceArray]
  (tset self "list" (BasicArrayListD.new))
  (for [index 0 (- (or partInterfaceArray.n (length partInterfaceArray)) 1)]
    (: (. self "list") "add" (. partInterfaceArray (+ index 1))))
  (var countedBasicArrayList (: (CountedPickedUpLayerInterfaceFactoryPool.getInstance) "getList"))
  (var layerInterfaceFactoryInterface nil)
  (var size (countedBasicArrayList:size))
  (for [index 0 (- size 1)]
    (set layerInterfaceFactoryInterface (. countedBasicArrayList.objectArray (+ index 1)))
    (: (. self "list") "add" (CountedLayerInterfaceFactoryPart.new 0 layerInterfaceFactoryInterface)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Total Parts: ")
  (stringBuffer:appendint (: (. self "list") "size"))
  (stringBuffer:append " Counted: ")
  (stringBuffer:appendint (countedBasicArrayList:size))
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF (tostring stringBuffer) self commonStrings.GET_INSTANCE)
  (var newPartInterfaceArray (java_new_array nil (: (. self "list") "size")))
  (var newSize (or newPartInterfaceArray.n (length newPartInterfaceArray)))
  (for [index 0 (- newSize 1)]
    (tset newPartInterfaceArray (+ index 1) (: (. self "list") "get" index)))
  newPartInterfaceArray)
(set MakeCountedPartsSingletonArrayFactory.instance_f (MakeCountedPartsSingletonArrayFactory.new))
MakeCountedPartsSingletonArrayFactory

