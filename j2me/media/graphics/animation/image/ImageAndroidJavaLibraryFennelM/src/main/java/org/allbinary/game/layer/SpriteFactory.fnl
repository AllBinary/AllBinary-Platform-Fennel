;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var SpriteFactory {})
(tset package.loaded "org.allbinary.game.layer.SpriteFactory" SpriteFactory)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var Sprite (java_lazy "javax.microedition.lcdui.game.Sprite"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SpriteFactoryInterface (require "org.allbinary.game.layer.SpriteFactoryInterface"))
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
(set SpriteFactory.__index SpriteFactory)
(set SpriteFactory.className "SpriteFactory")
(set SpriteFactory.javaClassName "org.allbinary.game.layer.SpriteFactory")
(set SpriteFactory.java_implements " SpriteFactoryInterface ")
(do
  (set SpriteFactory.java_interfaces (fn []
      [SpriteFactoryInterface])))
(fn SpriteFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn SpriteFactory._jinit [self]
  (SpriteFactory._init_fields self)
  self)
(fn SpriteFactory.new []
  (SpriteFactory._jinit (setmetatable {} SpriteFactory)))
(fn SpriteFactory.getInstance []
  SpriteFactory.instance_f)
(fn SpriteFactory.createSprite [self image frameWidth frameHeight]
  (Sprite.new image frameWidth frameHeight (/ (image:getWidth) frameWidth) (/ (image:getHeight) frameHeight)))
(set SpriteFactory.instance_f (SpriteFactory.new))
SpriteFactory

