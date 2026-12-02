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
(var HighScores {})
(tset package.loaded "org.allbinary.game.score.HighScores" HighScores)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HighScoresInterface (require "org.allbinary.game.score.HighScoresInterface"))
(var HighScore (java_lazy "org.allbinary.game.score.HighScore"))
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
(set HighScores.__index HighScores)
(set HighScores.className "HighScores")
(set HighScores.javaClassName "org.allbinary.game.score.HighScores")
(set HighScores.java_implements " HighScoresInterface ")
(do
  (set HighScores.java_interfaces (fn []
      [HighScoresInterface])))
(fn HighScores._init_fields [self]
  (set self.orderedHighScoresList (BasicArrayListD.new))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.heading nil)
    (do
      (set self.heading nil)))
  (set self.columnOneHeading "Name")
  (if (= self.columnTwoHeading nil)
    (do
      (set self.columnTwoHeading nil))))
(fn HighScores._jinit [self name heading columnTwoHeading]
  (HighScores._init_fields self)
  (set self.name_f name)
  (set self.heading heading)
  (set self.columnTwoHeading columnTwoHeading)
  self)
(fn HighScores.new [...]
  (var self (setmetatable {} HighScores))
  (HighScores._jinit self ...)
  self)
(fn HighScores.setList [self orderedHighScoresList]
  (set self.orderedHighScoresList orderedHighScoresList))
(fn HighScores.getList [self]
  self.orderedHighScoresList)
(fn HighScores.getName [self]
  self.name_f)
(fn HighScores.getTotal [self]
  (: (self:getList) "size"))
(fn HighScores.addHighScore [self newHighScore]
  (self.orderedHighScoresList:add newHighScore)
  (values))
(fn HighScores.getHeading [self]
  self.heading)
(fn HighScores.getColumnOneHeading [self]
  self.columnOneHeading)
(fn HighScores.getColumnTwoHeading [self]
  self.columnTwoHeading)
(fn HighScores.isBestScore [self newHighScore]
  false)
(fn HighScores.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "HighScores: ")
  (stringBuffer:append self.heading)
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append (. (CommonLabels.getInstance) "TOTAL_LABEL"))
  (stringBuffer:appendint (self.orderedHighScoresList:size))
  (tostring stringBuffer))
(do
  (set HighScores.__tostring (fn [self]
      (self:toString))))
HighScores

