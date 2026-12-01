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
;; package org.allbinary.game.configuration
(var GameSpeed {})
(tset package.loaded "org.allbinary.game.configuration.GameSpeed" GameSpeed)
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
(var GameConfiguration (java_lazy "org.allbinary.game.configuration.GameConfiguration"))
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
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
(set GameSpeed.__index GameSpeed)
(set GameSpeed.className "GameSpeed")
(set GameSpeed.javaClassName "org.allbinary.game.configuration.GameSpeed")
(fn GameSpeed._jinit [self]
  self)
(fn GameSpeed.new []
  (GameSpeed._jinit (setmetatable {} GameSpeed)))
(fn GameSpeed.getSpeed [self]
  (var speedGameConfiguration (. (GameConfigurationCentral.getInstance) "SPEED"))
  (+ (- ((. (require "allbinary_java") "number_value") (speedGameConfiguration:getMaxValue) "intValue") ((. (require "allbinary_java") "number_value") (speedGameConfiguration:getValue) "intValue")) 1))
(fn GameSpeed.getDelay [self]
  (var speedGameConfiguration (. (GameConfigurationCentral.getInstance) "SPEED"))
  (* 19 (- ((. (require "allbinary_java") "number_value") (speedGameConfiguration:getMaxValue) "intValue") ((. (require "allbinary_java") "number_value") (speedGameConfiguration:getValue) "intValue"))))
(fn GameSpeed.getInstance []
  GameSpeed.instance_f)
(set GameSpeed.instance_f (GameSpeed.new))
GameSpeed

