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
;; package org.allbinary.game.score
(var HighScoresCanvasChangeLevelInputProcessorFactory {})
(tset package.loaded "org.allbinary.game.score.HighScoresCanvasChangeLevelInputProcessorFactory" HighScoresCanvasChangeLevelInputProcessorFactory)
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
(var HighScoresCanvas (java_lazy "org.allbinary.game.score.displayable.HighScoresCanvas"))
(var HighScoresCanvasInputProcessorFactoryInterface (require "org.allbinary.game.score.HighScoresCanvasInputProcessorFactoryInterface"))
(var HighScoresCanvasInputProcessor (java_lazy "org.allbinary.game.score.HighScoresCanvasInputProcessor"))
(var HighScoresCanvasLevelChangeInputProcessor (java_lazy "org.allbinary.game.score.HighScoresCanvasLevelChangeInputProcessor"))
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
(set HighScoresCanvasChangeLevelInputProcessorFactory.__index HighScoresCanvasChangeLevelInputProcessorFactory)
(set HighScoresCanvasChangeLevelInputProcessorFactory.className "HighScoresCanvasChangeLevelInputProcessorFactory")
(set HighScoresCanvasChangeLevelInputProcessorFactory.javaClassName "org.allbinary.game.score.HighScoresCanvasChangeLevelInputProcessorFactory")
(set HighScoresCanvasChangeLevelInputProcessorFactory.java_implements " HighScoresCanvasInputProcessorFactoryInterface ")
(do
  (set HighScoresCanvasChangeLevelInputProcessorFactory.java_interfaces (fn []
      [HighScoresCanvasInputProcessorFactoryInterface])))
(fn HighScoresCanvasChangeLevelInputProcessorFactory._jinit [self]
  self)
(fn HighScoresCanvasChangeLevelInputProcessorFactory.new []
  (HighScoresCanvasChangeLevelInputProcessorFactory._jinit (setmetatable {} HighScoresCanvasChangeLevelInputProcessorFactory)))
(fn HighScoresCanvasChangeLevelInputProcessorFactory.getInstance [self highScoresCanvas]
  (HighScoresCanvasLevelChangeInputProcessor.new highScoresCanvas))
HighScoresCanvasChangeLevelInputProcessorFactory

