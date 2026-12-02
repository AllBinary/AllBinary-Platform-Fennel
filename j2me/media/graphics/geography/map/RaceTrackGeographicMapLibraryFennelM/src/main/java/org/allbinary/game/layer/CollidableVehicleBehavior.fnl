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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CollidableVehicleBehavior {})
(tset package.loaded "org.allbinary.game.layer.CollidableVehicleBehavior" CollidableVehicleBehavior)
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
(var PickedUpLayerInterface (java_lazy "org.allbinary.game.layer.pickup.PickedUpLayerInterface"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var CollidableInterfaceCompositeInterface (java_lazy "org.allbinary.game.collision.CollidableInterfaceCompositeInterface"))
(var CollisionType (java_lazy "org.allbinary.game.collision.CollisionType"))
(var CollisionTypeFactory (java_lazy "org.allbinary.game.collision.CollisionTypeFactory"))
(var CollidableDestroyableDamageableBehavior (require "org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var CollidableCompositeLayer (java_lazy "org.allbinary.game.layer.CollidableCompositeLayer"))
(var VehicleFrictionProperties (java_lazy "org.allbinary.game.layer.VehicleFrictionProperties"))
(var VehicleProperties (java_lazy "org.allbinary.game.layer.VehicleProperties"))
(var VehiclePropertiesCompositeInterface (java_lazy "org.allbinary.game.layer.VehiclePropertiesCompositeInterface"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set CollidableVehicleBehavior.__index CollidableVehicleBehavior)
(set CollidableVehicleBehavior.className "CollidableVehicleBehavior")
(set CollidableVehicleBehavior.javaClassName "org.allbinary.game.layer.CollidableVehicleBehavior")
(setmetatable CollidableVehicleBehavior {"__index" CollidableDestroyableDamageableBehavior})
(fn CollidableVehicleBehavior._init_fields [self]
  (set self.totalImpactVelocity 0)
  (if (= self.halfImpactVelocityX nil)
    (do
      (set self.halfImpactVelocityX 0)))
  (if (= self.halfImpactVelocityY nil)
    (do
      (set self.halfImpactVelocityY 0))))
(fn CollidableVehicleBehavior._jinit [self collidable]
  (java_super_init CollidableDestroyableDamageableBehavior self collidable)
  (CollidableVehicleBehavior._init_fields self)
  self)
(fn CollidableVehicleBehavior.new [...]
  (var self (setmetatable {} CollidableVehicleBehavior))
  (CollidableVehicleBehavior._jinit self ...)
  self)
(fn CollidableVehicleBehavior.collide [self ownerLayer collidableInterfaceCompositeInterface]
  (var collisionTypeFactory (CollisionTypeFactory.getInstance))
  (var collisionType (: (collidableInterfaceCompositeInterface:getCollidableInferface) "getCollisionTypeWith" ownerLayer))
  (if (rawequal collisionType collisionTypeFactory.PICKUP)
    (do
      (var collidableDestroyableDamageableLayer ownerLayer)
      (: (collidableDestroyableDamageableLayer:getPickupBehavior) "doPickupLayer" collidableInterfaceCompositeInterface)) (rawequal collisionType collisionTypeFactory.COLLISION)
    (do
      ((java_super CollidableDestroyableDamageableBehavior "collide" 2) self ownerLayer collidableInterfaceCompositeInterface))
    (do
      (self:collideVehicle ownerLayer collidableInterfaceCompositeInterface))))
(do
  (java_overload CollidableVehicleBehavior "collide" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableCompositeLayer"))) (or (= java_a2 nil) (java_is java_a2 "CollidableCompositeLayer"))))))
(fn CollidableVehicleBehavior.collideInterface [self ownerLayer collidableInterfaceCompositeInterface]
  (ForcedLogUtil.log "Don't Use Interface Version It Is Slower" self)
  (values))
(do
  (java_overload CollidableVehicleBehavior "collideInterface" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableCompositeLayer"))) (or (= java_a2 nil) (java_is java_a2 "CollidableInterfaceCompositeInterface"))))))
(fn CollidableVehicleBehavior.collideVehicle [self ownerLayer vehiclePropertiesCompositeInterface]
  (var ownerVehicleLayerInterface ownerLayer)
  (var ownerVehicleProperties (ownerVehicleLayerInterface:getVehicleProperties))
  (var vehicleProperties (vehiclePropertiesCompositeInterface:getVehicleProperties))
  (var impactVelocityX (- (: (: (ownerVehicleProperties:getVelocityProperties) "getVelocityXBasicDecimalP") "getUnscaled") (: (: (vehicleProperties:getVelocityProperties) "getVelocityXBasicDecimalP") "getUnscaled")))
  (var impactVelocityY (- (: (: (ownerVehicleProperties:getVelocityProperties) "getVelocityYBasicDecimalP") "getUnscaled") (: (: (vehicleProperties:getVelocityProperties) "getVelocityYBasicDecimalP") "getUnscaled")))
  (if (not (rawequal impactVelocityX 0))
    (do
      (set self.halfImpactVelocityX (// impactVelocityX (lshift 1 1)))
      (: (: (ownerVehicleProperties:getVelocityProperties) "getVelocityXBasicDecimalP") "addlong" self.halfImpactVelocityX)
      (: (: (vehicleProperties:getVelocityProperties) "getVelocityXBasicDecimalP") "addlong" self.halfImpactVelocityX)))
  (if (not (rawequal impactVelocityY 0))
    (do
      (set self.halfImpactVelocityY (// impactVelocityY (lshift 1 1)))
      (: (: (ownerVehicleProperties:getVelocityProperties) "getVelocityYBasicDecimalP") "addlong" self.halfImpactVelocityY)
      (: (: (vehicleProperties:getVelocityProperties) "getVelocityXBasicDecimalP") "addlong" self.halfImpactVelocityY)))
  (self:collideFriction ownerVehicleLayerInterface)
  (self:collideFriction vehiclePropertiesCompositeInterface)
  (set self.totalImpactVelocity (+ impactVelocityX impactVelocityY)))
(do
  (java_overload CollidableVehicleBehavior "collideVehicle" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableCompositeLayer"))) (or (= java_a2 nil) (java_is java_a2 "VehiclePropertiesCompositeInterface"))))))
(fn CollidableVehicleBehavior.collideFriction [self vehiclePropertiesCompositeInterface]
  (var vehicleFrictionProperties (: (vehiclePropertiesCompositeInterface:getVehicleProperties) "getVehicleFrictionProperties"))
  (: (: (vehiclePropertiesCompositeInterface:getVehicleProperties) "getVehicleFrictionProperties") "friction" (: (vehiclePropertiesCompositeInterface:getVehicleProperties) "getVelocityProperties") (vehicleFrictionProperties:getCrashFrictionNominator))
  (values))
(do
  (java_overload CollidableVehicleBehavior "collideFriction" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "VehiclePropertiesCompositeInterface"))))))
CollidableVehicleBehavior

