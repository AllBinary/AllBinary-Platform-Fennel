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
;; package org.allbinary.game.layer.pickup
(var PickupBehavior {})
(tset package.loaded "org.allbinary.game.layer.pickup.PickupBehavior" PickupBehavior)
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
(var HealthInterfaceCompositeInterface (java_lazy "org.allbinary.game.health.HealthInterfaceCompositeInterface"))
(var CollidableCompositeLayer (java_lazy "org.allbinary.game.layer.CollidableCompositeLayer"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var CountedLayerInterfaceFactoryPart (java_lazy "org.allbinary.game.part.CountedLayerInterfaceFactoryPart"))
(var PartInterface (java_lazy "org.allbinary.game.part.PartInterface"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var PickupBehaviorInterface (require "org.allbinary.game.layer.pickup.PickupBehaviorInterface"))
(var CountedPickedUpLayerInterfaceFactory (java_lazy "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory"))
(var CountedPickedUpLayerInterfaceFactoryInterface (java_lazy "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface"))
(var PickedUpLayerInterface (java_lazy "org.allbinary.game.layer.pickup.PickedUpLayerInterface"))
(var PickedUpLayerInterfaceFactoryInterface (java_lazy "org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface"))
(var PickedUpLayerType (java_lazy "org.allbinary.game.layer.pickup.PickedUpLayerType"))
(var PickedUpLayerTypeFactory (java_lazy "org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory"))
(var PickupProcessorInterface (java_lazy "org.allbinary.game.layer.pickup.PickupProcessorInterface"))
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
(set PickupBehavior.__index PickupBehavior)
(set PickupBehavior.className "PickupBehavior")
(set PickupBehavior.javaClassName "org.allbinary.game.layer.pickup.PickupBehavior")
(set PickupBehavior.java_implements " PickupBehaviorInterface ")
(do
  (set PickupBehavior.java_interfaces (fn []
      [PickupBehaviorInterface])))
(fn PickupBehavior._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.countedIndex_pPickupBehavior nil)
    (do
      (set self.countedIndex_pPickupBehavior 0)))
  (if (= self.ownerLayerInterface_pPickupBehavior nil)
    (do
      (set self.ownerLayerInterface_pPickupBehavior nil))))
(fn PickupBehavior.getNullInstance []
  (if (rawequal PickupBehavior.NULL_PICKUP_BEHAVIOR (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set PickupBehavior.NULL_PICKUP_BEHAVIOR (PickupBehavior.new (CollidableCompositeLayer.getNullInstance) 0))))
  PickupBehavior.NULL_PICKUP_BEHAVIOR)
(fn PickupBehavior._jinit [self ownerLayerInterface countedIndex]
  (PickupBehavior._init_fields self)
  (set self.ownerLayerInterface_pPickupBehavior ownerLayerInterface)
  (set self.countedIndex_pPickupBehavior countedIndex)
  self)
(fn PickupBehavior.new [...]
  (var self (setmetatable {} PickupBehavior))
  (PickupBehavior._jinit self ...)
  self)
(fn PickupBehavior.doPickup [self pickupProcessorInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var healthInterfaceCompositeInterface self.ownerLayerInterface_pPickupBehavior)
      (if (: (healthInterfaceCompositeInterface:getHealthInterface) "isAlive")
        (do
          (pickupProcessorInterface:process self.ownerLayerInterface_pPickupBehavior))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "doPickup" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn PickupBehavior.doPickupLayer [self pickupLayerInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var pickedUpLayerInterfaceFactoryInterface (pickupLayerInterface:getPickedUpLayerInterfaceFactoryInterface))
      (var pickedUpLayerType (pickedUpLayerInterfaceFactoryInterface:getPickedUpLayerType))
      (var pickedUpLayerTypeFactory (PickedUpLayerTypeFactory.getInstance))
      (if (or (or (or (rawequal pickedUpLayerType pickedUpLayerTypeFactory.BEAM) (rawequal pickedUpLayerType pickedUpLayerTypeFactory.MINE)) (rawequal pickedUpLayerType pickedUpLayerTypeFactory.PROJECTILE)) (rawequal pickedUpLayerType pickedUpLayerTypeFactory.ENHANCEMENT))
        (do
          (self:add pickedUpLayerInterfaceFactoryInterface)) (rawequal (pickedUpLayerInterfaceFactoryInterface:getPickedUpLayerType) pickedUpLayerTypeFactory.PART)
        (do
          (var collidableDestroyableDamageableLayer self.ownerLayerInterface_pPickupBehavior)
          (collidableDestroyableDamageableLayer:addPart pickedUpLayerInterfaceFactoryInterface)) (rawequal pickedUpLayerType pickedUpLayerTypeFactory.NONE)
        nil
        (do
          (var pickupProcessorInterface pickedUpLayerInterfaceFactoryInterface)
          (self:doPickup pickupProcessorInterface)))
      (pickupLayerInterface:setPickedUp)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (PreLogUtil.putOE commonStrings.EXCEPTION self "doPickup" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn PickupBehavior.add [self countedPickedUpLayerInterfaceFactoryInterface]
  (var partIndex (- (band (+ (+ (countedPickedUpLayerInterfaceFactoryInterface:getId) self.countedIndex_pPickupBehavior) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self:addAt countedPickedUpLayerInterfaceFactoryInterface partIndex)
  (values))
(fn PickupBehavior.addAt [self countedPickedUpLayerInterfaceFactoryInterface partIndex]
  (var collidableDestroyableDamageableLayer self.ownerLayerInterface_pPickupBehavior)
  (var countedLayerInterfaceFactory (. (collidableDestroyableDamageableLayer:getPartInterfaceArray) (+ partIndex 1)))
  (countedLayerInterfaceFactory:setTotal (- (band (+ (+ (countedLayerInterfaceFactory:getTotal) (countedPickedUpLayerInterfaceFactoryInterface:getTotal)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(fn PickupBehavior.getFirstAvailableCountedLayerInterfaceFactory [self pickedUpLayerTypeArray]
  (var jf_ret_27 false)
  (var jf_val_27 nil)
  (var collidableDestroyableDamageableLayer self.ownerLayerInterface_pPickupBehavior)
  (var partInterfaceArray (collidableDestroyableDamageableLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var nextCountedLayerInterfaceFactory nil)
  (var countedPickedUpLayerInterfaceFactory nil)
  (for [index self.countedIndex_pPickupBehavior (- size 1) &until jf_ret_27]
    (set nextCountedLayerInterfaceFactory (. (collidableDestroyableDamageableLayer:getPartInterfaceArray) (+ index 1)))
    (set countedPickedUpLayerInterfaceFactory (nextCountedLayerInterfaceFactory:getCountedPickedUpLayerInterfaceFactory))
    (do
      (var index2 (or pickedUpLayerTypeArray.n (length pickedUpLayerTypeArray)))
      (while (and (not jf_ret_27) (>= ((fn []
      (var java_v (- (band (+ (- index2 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index2 java_v)
      java_v)) 0))
        (if (rawequal (countedPickedUpLayerInterfaceFactory:getPickedUpLayerType) (. pickedUpLayerTypeArray (+ index2 1)))
          (do
            (if (> (nextCountedLayerInterfaceFactory:getTotal) 0)
              (do
                (set jf_ret_27 true) (set jf_val_27 nextCountedLayerInterfaceFactory))))))))
  (if jf_ret_27 jf_val_27
    (do
    CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY)))
(fn PickupBehavior.getCountedLayerInterfaceFactoryForSlot [self slotIndex]
  (var jf_ret_31 false)
  (var jf_val_31 nil)
  (var currentSlot 0)
  (var collidableDestroyableDamageableLayer self.ownerLayerInterface_pPickupBehavior)
  (var partInterfaceArray (collidableDestroyableDamageableLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var nextCountedLayerInterfaceFactory nil)
  (for [index self.countedIndex_pPickupBehavior (- size 1) &until jf_ret_31]
    (set nextCountedLayerInterfaceFactory (. (collidableDestroyableDamageableLayer:getPartInterfaceArray) (+ index 1)))
    (if (> (nextCountedLayerInterfaceFactory:getTotal) 0)
      (do
        (if (rawequal currentSlot slotIndex)
          (do
            (set jf_ret_31 true) (set jf_val_31 nextCountedLayerInterfaceFactory))
          (do
            (set currentSlot (- (band (+ (+ currentSlot 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))))
  (if jf_ret_31 jf_val_31
    (do
    CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY)))
(fn PickupBehavior.getCountedIndex [self]
  self.countedIndex_pPickupBehavior)
(set PickupBehavior.NULL_PICKUP_BEHAVIOR (. (NullUtil.getInstance) "NULL_OBJECT"))
PickupBehavior

