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
;; package org.allbinary.game.score.remote
(var RemoteHighScoresData {})
(tset package.loaded "org.allbinary.game.score.remote.RemoteHighScoresData" RemoteHighScoresData)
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
(set RemoteHighScoresData.__index RemoteHighScoresData)
(set RemoteHighScoresData.className "RemoteHighScoresData")
(set RemoteHighScoresData.javaClassName "org.allbinary.game.score.remote.RemoteHighScoresData")
(fn RemoteHighScoresData._init_fields [self]
  (set self.HIGH_SCORES "HIGH_SCORES")
  (set self.CUSTOMER_USER_NAME "CUSTOMER_USER_NAME")
  (set self.DISPLAY_NAME "DISPLAY_NAME")
  (set self.SCORE "SCORE")
  (set self.GAME_INFO "GAME_INFO")
  (set self.GAME_CONFIGURATION "GAME_CONFIGURATION"))
(fn RemoteHighScoresData._jinit [self]
  (RemoteHighScoresData._init_fields self)
  self)
(fn RemoteHighScoresData.new []
  (RemoteHighScoresData._jinit (setmetatable {} RemoteHighScoresData)))
(fn RemoteHighScoresData.getInstance []
  RemoteHighScoresData.SINGLETON)
(set RemoteHighScoresData.SINGLETON (RemoteHighScoresData.new))
RemoteHighScoresData

