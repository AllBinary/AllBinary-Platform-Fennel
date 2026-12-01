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
;; package org.allbinary.game.score
(var LastFetchHighScoresFactory {})
(tset package.loaded "org.allbinary.game.score.LastFetchHighScoresFactory" LastFetchHighScoresFactory)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var HighScores (java_lazy "org.allbinary.game.score.HighScores"))
(var NoHighScoresFactory (java_lazy "org.allbinary.game.score.NoHighScoresFactory"))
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
(set LastFetchHighScoresFactory.__index LastFetchHighScoresFactory)
(set LastFetchHighScoresFactory.className "LastFetchHighScoresFactory")
(set LastFetchHighScoresFactory.javaClassName "org.allbinary.game.score.LastFetchHighScoresFactory")
(fn LastFetchHighScoresFactory._init_fields [self]
  (set self.highScoresArray (. (NoHighScoresFactory.getInstance) "NO_HIGH_SCORES")))
(fn LastFetchHighScoresFactory._jinit [self]
  (LastFetchHighScoresFactory._init_fields self)
  self)
(fn LastFetchHighScoresFactory.new []
  (LastFetchHighScoresFactory._jinit (setmetatable {} LastFetchHighScoresFactory)))
(fn LastFetchHighScoresFactory.getInstance []
  (if (rawequal LastFetchHighScoresFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set LastFetchHighScoresFactory.instance_f (LastFetchHighScoresFactory.new))))
  LastFetchHighScoresFactory.instance_f)
(set LastFetchHighScoresFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
LastFetchHighScoresFactory

