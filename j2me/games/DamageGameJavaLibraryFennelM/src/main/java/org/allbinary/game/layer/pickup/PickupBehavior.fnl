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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PickupBehavior {})
(tset package.loaded "org.allbinary.game.layer.pickup.PickupBehavior" PickupBehavior)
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
(set PickupBehavior.__index PickupBehavior)
(set PickupBehavior.className "PickupBehavior")
(set PickupBehavior.javaClassName "org.allbinary.game.layer.pickup.PickupBehavior")
(set PickupBehavior.java_implements " PickupBehaviorInterface ")
(set PickupBehavior.java_interfaces (fn []
      [PickupBehaviorInterface]))
(fn PickupBehavior._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.countedIndex nil)
    (do
      (set self.countedIndex 0)))
  (if (= self.ownerLayerInterface nil)
    (do
      (set self.ownerLayerInterface nil))))
(fn PickupBehavior.getNullInstance []
  (if (rawequal PickupBehavior.NULL_PICKUP_BEHAVIOR (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set PickupBehavior.NULL_PICKUP_BEHAVIOR (PickupBehavior.new (CollidableCompositeLayer.getNullInstance) 0))))
  PickupBehavior.NULL_PICKUP_BEHAVIOR)
(fn PickupBehavior._jinit [self ownerLayerInterface countedIndex]
  (PickupBehavior._init_fields self)
  (set self.ownerLayerInterface ownerLayerInterface)
  (set self.countedIndex countedIndex)
  self)
(fn PickupBehavior.new [...]
  (var self (setmetatable {} PickupBehavior))
  (PickupBehavior._jinit self ...)
  self)
(fn PickupBehavior.doPickup [self pickupProcessorInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var healthInterfaceCompositeInterface self.ownerLayerInterface)
      (if (: (healthInterfaceCompositeInterface:getHealthInterface) "isAlive")
        (do
          (pickupProcessorInterface:process self.ownerLayerInterface))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self "doPickup" e))))
(fn PickupBehavior.doPickupLayer [self pickupLayerInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var pickedUpLayerInterfaceFactoryInterface (pickupLayerInterface:getPickedUpLayerInterfaceFactoryInterface))
      (var pickedUpLayerType (pickedUpLayerInterfaceFactoryInterface:getPickedUpLayerType))
      (var pickedUpLayerTypeFactory (PickedUpLayerTypeFactory.getInstance))
      (if (or (or (or (rawequal pickedUpLayerType pickedUpLayerTypeFactory.BEAM) (rawequal pickedUpLayerType pickedUpLayerTypeFactory.MINE)) (rawequal pickedUpLayerType pickedUpLayerTypeFactory.PROJECTILE)) (rawequal pickedUpLayerType pickedUpLayerTypeFactory.ENHANCEMENT))
        (do
          (self:add pickedUpLayerInterfaceFactoryInterface)) (rawequal (pickedUpLayerInterfaceFactoryInterface:getPickedUpLayerType) pickedUpLayerTypeFactory.PART)
        (do
          (var collidableDestroyableDamageableLayer self.ownerLayerInterface)
          (collidableDestroyableDamageableLayer:addPart pickedUpLayerInterfaceFactoryInterface)) (rawequal pickedUpLayerType pickedUpLayerTypeFactory.NONE)
        nil
        (do
          (var pickupProcessorInterface pickedUpLayerInterfaceFactoryInterface)
          (self:doPickup pickupProcessorInterface)))
      (pickupLayerInterface:setPickedUp)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.putOE commonStrings.EXCEPTION self "doPickup" e))))
(fn PickupBehavior.add [self countedPickedUpLayerInterfaceFactoryInterface]
  (var partIndex (+ (countedPickedUpLayerInterfaceFactoryInterface:getId) self.countedIndex))
  (self:addAt countedPickedUpLayerInterfaceFactoryInterface partIndex)
  (values))
(fn PickupBehavior.addAt [self countedPickedUpLayerInterfaceFactoryInterface partIndex]
  (var collidableDestroyableDamageableLayer self.ownerLayerInterface)
  (var countedLayerInterfaceFactory (. (collidableDestroyableDamageableLayer:getPartInterfaceArray) (+ partIndex 1)))
  (countedLayerInterfaceFactory:setTotal (+ (countedLayerInterfaceFactory:getTotal) (countedPickedUpLayerInterfaceFactoryInterface:getTotal)))
  (values))
(fn PickupBehavior.getFirstAvailableCountedLayerInterfaceFactory [self pickedUpLayerTypeArray]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (var collidableDestroyableDamageableLayer self.ownerLayerInterface)
  (var partInterfaceArray (collidableDestroyableDamageableLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var nextCountedLayerInterfaceFactory nil)
  (var countedPickedUpLayerInterfaceFactory nil)
  (for [index self.countedIndex (- size 1) &until jf_ret_19]
    (set nextCountedLayerInterfaceFactory (. (collidableDestroyableDamageableLayer:getPartInterfaceArray) (+ index 1)))
    (set countedPickedUpLayerInterfaceFactory (nextCountedLayerInterfaceFactory:getCountedPickedUpLayerInterfaceFactory))
    (do
      (var index2 (or pickedUpLayerTypeArray.n (length pickedUpLayerTypeArray)))
      (while (and (not jf_ret_19) (>= ((fn []
      (set index2 (- index2 1))
      index2)) 0))
        (if (rawequal (countedPickedUpLayerInterfaceFactory:getPickedUpLayerType) (. pickedUpLayerTypeArray (+ index2 1)))
          (do
            (if (> (nextCountedLayerInterfaceFactory:getTotal) 0)
              (do
                (set jf_ret_19 true) (set jf_val_19 nextCountedLayerInterfaceFactory))))))))
  (if jf_ret_19 jf_val_19
    (do
    CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY)))
(fn PickupBehavior.getCountedLayerInterfaceFactoryForSlot [self slotIndex]
  (var jf_ret_23 false)
  (var jf_val_23 nil)
  (var currentSlot 0)
  (var collidableDestroyableDamageableLayer self.ownerLayerInterface)
  (var partInterfaceArray (collidableDestroyableDamageableLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var nextCountedLayerInterfaceFactory nil)
  (for [index self.countedIndex (- size 1) &until jf_ret_23]
    (set nextCountedLayerInterfaceFactory (. (collidableDestroyableDamageableLayer:getPartInterfaceArray) (+ index 1)))
    (if (> (nextCountedLayerInterfaceFactory:getTotal) 0)
      (do
        (if (rawequal currentSlot slotIndex)
          (do
            (set jf_ret_23 true) (set jf_val_23 nextCountedLayerInterfaceFactory))
          (do
            (set currentSlot (+ currentSlot 1)))))))
  (if jf_ret_23 jf_val_23
    (do
    CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY)))
(fn PickupBehavior.getCountedIndex [self]
  self.countedIndex)
(set PickupBehavior.NULL_PICKUP_BEHAVIOR (. (NullUtil.getInstance) "NULL_OBJECT"))
PickupBehavior

