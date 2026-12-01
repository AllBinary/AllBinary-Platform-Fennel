;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
(var RTSInterface {})
(tset package.loaded "org.allbinary.game.layer.RTSInterface" RTSInterface)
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
(set RTSInterface.__index RTSInterface)
(set RTSInterface.className "RTSInterface")
(set RTSInterface.javaClassName "org.allbinary.game.layer.RTSInterface")
(fn RTSInterface.isSelfUpgradeable [self]
  (error "abstract method isSelfUpgradeable")
  (values))
(fn RTSInterface.isCompleted [self]
  (error "abstract method isCompleted")
  (values))
(fn RTSInterface.getPercentComplete [self]
  (error "abstract method getPercentComplete")
  (values))
(fn RTSInterface.getLevel [self]
  (error "abstract method getLevel")
  (values))
(fn RTSInterface.getMaxLevel [self]
  (error "abstract method getMaxLevel")
  (values))
(fn RTSInterface.getCost [self]
  (error "abstract method getCost")
  (values))
(fn RTSInterface.downgrade [self]
  (error "abstract method downgrade")
  (values))
(fn RTSInterface.getDowngradeCost [self]
  (error "abstract method getDowngradeCost")
  (values))
(fn RTSInterface.isDowngradeable [self]
  (error "abstract method isDowngradeable")
  (values))
(fn RTSInterface.getUpgradeCost [self]
  (error "abstract method getUpgradeCost")
  (values))
(fn RTSInterface.isUpgradeable [self]
  (error "abstract method isUpgradeable")
  (values))
(fn RTSInterface.upgrade [self]
  (error "abstract method upgrade")
  (values))
RTSInterface

