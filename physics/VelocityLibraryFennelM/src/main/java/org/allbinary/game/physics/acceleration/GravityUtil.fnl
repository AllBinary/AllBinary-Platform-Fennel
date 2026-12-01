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
;; package org.allbinary.game.physics.acceleration
(var GravityUtil {})
(tset package.loaded "org.allbinary.game.physics.acceleration.GravityUtil" GravityUtil)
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
(var BasicVelocityProperties (java_lazy "org.allbinary.game.physics.velocity.BasicVelocityProperties"))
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
(set GravityUtil.__index GravityUtil)
(set GravityUtil.className "GravityUtil")
(set GravityUtil.javaClassName "org.allbinary.game.physics.acceleration.GravityUtil")
(fn GravityUtil._init_fields [self]
  (set self.GAME_GRAVITY_VELOCITY 1800)
  (set self.MAX_GAME_VELOCITY 18000))
(fn GravityUtil._jinit [self]
  (GravityUtil._init_fields self)
  self)
(fn GravityUtil.new []
  (GravityUtil._jinit (setmetatable {} GravityUtil)))
(fn GravityUtil.getInstance []
  GravityUtil.instance_f)
(fn GravityUtil.process [self velocityProperties customGravity]
  (: (velocityProperties:getVelocityYBasicDecimalP) "addint" customGravity)
  (values))
(set GravityUtil.instance_f (GravityUtil.new))
GravityUtil

