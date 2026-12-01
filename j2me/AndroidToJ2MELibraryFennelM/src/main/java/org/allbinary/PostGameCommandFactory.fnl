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
;; package org.allbinary
(var PostGameCommandFactory {})
(tset package.loaded "org.allbinary.PostGameCommandFactory" PostGameCommandFactory)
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
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var MultiPlayerGameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory"))
(var MyCanvas (java_lazy "org.allbinary.graphics.displayable.MyCanvas"))
(var GenericOperatingSystem (java_lazy "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var OperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.OperatingSystemFactory"))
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
(set PostGameCommandFactory.__index PostGameCommandFactory)
(set PostGameCommandFactory.className "PostGameCommandFactory")
(set PostGameCommandFactory.javaClassName "org.allbinary.PostGameCommandFactory")
(fn PostGameCommandFactory._jinit [self]
  self)
(fn PostGameCommandFactory.new []
  (PostGameCommandFactory._jinit (setmetatable {} PostGameCommandFactory)))
(fn PostGameCommandFactory.getInstance []
  PostGameCommandFactory.instance_f)
(fn PostGameCommandFactory.addCommands [self canvas]
  (var operatingSystemInterface (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance"))
  (var gameCommandsFactory (GameCommandsFactory.getInstance))
  (if (not (pick-values 1 (operatingSystemInterface:isOverScan)))
    (do
      (canvas:addCommand gameCommandsFactory.TOGGLE_KEYBOARD)))
  (: (MultiPlayerGameFeatureFactory.getInstance) "addCommands" canvas)
  (values))
(set PostGameCommandFactory.instance_f (PostGameCommandFactory.new))
PostGameCommandFactory

