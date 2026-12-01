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
;; package org.allbinary.game
(var GameInfoData {})
(tset package.loaded "org.allbinary.game.GameInfoData" GameInfoData)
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
(set GameInfoData.__index GameInfoData)
(set GameInfoData.className "GameInfoData")
(set GameInfoData.javaClassName "org.allbinary.game.GameInfoData")
(fn GameInfoData._init_fields [self]
  (set self.GAME_TYPE "GAME_TYPE")
  (set self.GAME_MODE "GAME_MODE")
  (set self.PLAYER_TYPE "PLAYER_TYPE")
  (set self.HIGHEST_LEVEL "HIGHEST_LEVEL")
  (set self.CURRENT_LEVEL "CURRENT_LEVEL")
  (set self.SOFTWARE_INFORMATION "SOFTWARE_INFORMATION"))
(fn GameInfoData.getInstance []
  GameInfoData.instance_f)
(fn GameInfoData._jinit [self]
  (GameInfoData._init_fields self)
  self)
(fn GameInfoData.new [...]
  (var self (setmetatable {} GameInfoData))
  (GameInfoData._jinit self ...)
  self)
(set GameInfoData.instance_f (GameInfoData.new))
GameInfoData

