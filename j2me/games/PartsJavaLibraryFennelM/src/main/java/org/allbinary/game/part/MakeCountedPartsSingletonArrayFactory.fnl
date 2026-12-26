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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set MakeCountedPartsSingletonArrayFactory.__index MakeCountedPartsSingletonArrayFactory)
(set MakeCountedPartsSingletonArrayFactory.className "MakeCountedPartsSingletonArrayFactory")
(set MakeCountedPartsSingletonArrayFactory.javaClassName "org.allbinary.game.part.MakeCountedPartsSingletonArrayFactory")
(fn MakeCountedPartsSingletonArrayFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.list_pMakeCountedPartsSingletonArrayFactory (: (BasicArrayListUtil.getInstance) "getImmutableInstance")))
(fn MakeCountedPartsSingletonArrayFactory._jinit [self]
  (MakeCountedPartsSingletonArrayFactory._init_fields self)
  self)
(fn MakeCountedPartsSingletonArrayFactory.new []
  (MakeCountedPartsSingletonArrayFactory._jinit (setmetatable {} MakeCountedPartsSingletonArrayFactory)))
(fn MakeCountedPartsSingletonArrayFactory.getInstance []
  MakeCountedPartsSingletonArrayFactory.instance_f)
(fn MakeCountedPartsSingletonArrayFactory.getUpdated [self partInterfaceArray]
  (set self.list_pMakeCountedPartsSingletonArrayFactory (BasicArrayListD.new))
  (for [index 0 (- (or partInterfaceArray.n (length partInterfaceArray)) 1)]
    (self.list_pMakeCountedPartsSingletonArrayFactory:add (. partInterfaceArray (+ index 1))))
  (var countedBasicArrayList (: (CountedPickedUpLayerInterfaceFactoryPool.getInstance) "getList"))
  (var layerInterfaceFactoryInterface nil)
  (var size (countedBasicArrayList:size))
  (for [index 0 (- size 1)]
    (set layerInterfaceFactoryInterface (. countedBasicArrayList.objectArray (+ index 1)))
    (self.list_pMakeCountedPartsSingletonArrayFactory:add (CountedLayerInterfaceFactoryPart.new 0 layerInterfaceFactoryInterface)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Total Parts: ")
  (stringBuffer:appendint (self.list_pMakeCountedPartsSingletonArrayFactory:size))
  (stringBuffer:append " Counted: ")
  (stringBuffer:appendint (countedBasicArrayList:size))
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self commonStrings.GET_INSTANCE)
  (var newPartInterfaceArray (java_new_array nil (self.list_pMakeCountedPartsSingletonArrayFactory:size)))
  (var newSize (or newPartInterfaceArray.n (length newPartInterfaceArray)))
  (for [index 0 (- newSize 1)]
    (tset newPartInterfaceArray (+ index 1) (self.list_pMakeCountedPartsSingletonArrayFactory:get index)))
  newPartInterfaceArray)
(set MakeCountedPartsSingletonArrayFactory.instance_f (MakeCountedPartsSingletonArrayFactory.new))
MakeCountedPartsSingletonArrayFactory

