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
(var HighScoresHelperBaseInterface {})
(tset package.loaded "org.allbinary.game.score.HighScoresHelperBaseInterface" HighScoresHelperBaseInterface)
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
(var HighScoresResultsListener (require "org.allbinary.game.score.HighScoresResultsListener"))
(var HighScores (java_lazy "org.allbinary.game.score.HighScores"))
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
(set HighScoresHelperBaseInterface.__index HighScoresHelperBaseInterface)
(set HighScoresHelperBaseInterface.className "HighScoresHelperBaseInterface")
(set HighScoresHelperBaseInterface.javaClassName "org.allbinary.game.score.HighScoresHelperBaseInterface")
(setmetatable HighScoresHelperBaseInterface {"__index" HighScoresResultsListener})
(do
  (set HighScoresHelperBaseInterface.java_interfaces (fn []
      [HighScoresResultsListener])))
(fn HighScoresHelperBaseInterface.setSelectedHighScores [self selectedHighScores]
  (error "abstract method setSelectedHighScores")
  (values))
(fn HighScoresHelperBaseInterface.getHighScoresArray [self]
  (error "abstract method getHighScoresArray")
  (values))
(fn HighScoresHelperBaseInterface.getSelectedHighScores [self]
  (error "abstract method getSelectedHighScores")
  (values))
HighScoresHelperBaseInterface

