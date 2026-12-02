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
;; package org.allbinary.game.collision
(var CollidableBaseBehavior {})
(tset package.loaded "org.allbinary.game.collision.CollidableBaseBehavior" CollidableBaseBehavior)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var CollidableCompositeLayer (java_lazy "org.allbinary.game.layer.CollidableCompositeLayer"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var CollidableInterface (require "org.allbinary.game.collision.CollidableInterface"))
(var CollidableInterfaceCompositeInterface (java_lazy "org.allbinary.game.collision.CollidableInterfaceCompositeInterface"))
(var CollisionType (java_lazy "org.allbinary.game.collision.CollisionType"))
(var CollisionTypeFactory (java_lazy "org.allbinary.game.collision.CollisionTypeFactory"))
(var LayerCollisionUtil (java_lazy "org.allbinary.game.collision.LayerCollisionUtil"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set CollidableBaseBehavior.__index CollidableBaseBehavior)
(set CollidableBaseBehavior.className "CollidableBaseBehavior")
(set CollidableBaseBehavior.javaClassName "org.allbinary.game.collision.CollidableBaseBehavior")
(set CollidableBaseBehavior.java_implements " CollidableInterface ")
(do
  (set CollidableBaseBehavior.java_interfaces (fn []
      [CollidableInterface])))
(fn CollidableBaseBehavior._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.layerCollisionUtil (LayerCollisionUtil.getInstance))
  (set self.collidable true))
(fn CollidableBaseBehavior._jinit [self collidable]
  (CollidableBaseBehavior._init_fields self)
  (set self.collidable collidable)
  self)
(fn CollidableBaseBehavior.new [...]
  (var self (setmetatable {} CollidableBaseBehavior))
  (CollidableBaseBehavior._jinit self ...)
  self)
(fn CollidableBaseBehavior.update [self] nil)
(fn CollidableBaseBehavior.getName [self]
  (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
(fn CollidableBaseBehavior.setCollidable [self collidable]
  (set self.collidable collidable))
(fn CollidableBaseBehavior.isCollidable [self ownerLayer]
  self.collidable)
(fn CollidableBaseBehavior.collide [self ownerLayer allbinaryCollidableLayer]
  (error ((. (require "java.lang.Exception") "new") (tostring (: (: (: (StringMaker.new) "append" self.commonStrings.NOT_IMPLEMENTED) "append" (. (CommonLabels.getInstance) "COLON_SEP")) "append" (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className"))))) 0)
  (values))
(fn CollidableBaseBehavior.isCollision [self ownerLayer collisionLayer]
  (self.layerCollisionUtil:isCollision ownerLayer collisionLayer))
(fn CollidableBaseBehavior.isCollisionInterface [self ownerLayer collidableInterfaceCompositeInterface]
  (self.layerCollisionUtil:isCollision ownerLayer collidableInterfaceCompositeInterface))
(fn CollidableBaseBehavior.collideInterface [self ownerLayer collidableInterfaceCompositeInterface]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn CollidableBaseBehavior.paint [self ownerLayer graphics] nil)
(fn CollidableBaseBehavior.getCollisionTypeWith [self layerInterface]
  (. (CollisionTypeFactory.getInstance) "NONE"))
CollidableBaseBehavior

