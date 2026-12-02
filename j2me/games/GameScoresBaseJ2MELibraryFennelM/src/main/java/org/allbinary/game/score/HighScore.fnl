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
(var HighScore {})
(tset package.loaded "org.allbinary.game.score.HighScore" HighScore)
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
(var ByteArrayOutputStream (java_lazy "java.io.ByteArrayOutputStream"))
(var DataOutputStream (java_lazy "java.io.DataOutputStream"))
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set HighScore.__index HighScore)
(set HighScore.className "HighScore")
(set HighScore.javaClassName "org.allbinary.game.score.HighScore")
(fn HighScore._init_fields [self]
  (if (= self.id nil)
    (do
      (set self.id 0)))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.gameInfo nil)
    (do
      (set self.gameInfo nil)))
  (if (= self.score nil)
    (do
      (set self.score 0)))
  (if (= self.scoreString nil)
    (do
      (set self.scoreString nil))))
(fn HighScore._jinit [self id name gameInfo score]
  (HighScore._init_fields self)
  (set self.id id)
  (set self.name_f name)
  (set self.gameInfo gameInfo)
  (set self.score score)
  (set self.scoreString (tostring self.score))
  self)
(fn HighScore.new [...]
  (var self (setmetatable {} HighScore))
  (HighScore._jinit self ...)
  self)
(fn HighScore.getId [self]
  self.id)
(fn HighScore.getName [self]
  self.name_f)
(fn HighScore.getScore [self]
  self.score)
(fn HighScore.getAsBytes [self]
  (var byteArrayOutputStream ((. (require "java.io.ByteArrayOutputStream") "new")))
  (var outputStream (DataOutputStream.new byteArrayOutputStream))
  (outputStream:writeUTF (self:getName))
  (outputStream:writeLong (self:getScore))
  (byteArrayOutputStream:toByteArray))
(fn HighScore.getGameInfo [self]
  self.gameInfo)
(fn HighScore.getScoreString [self]
  self.scoreString)
(fn HighScore.setName [self name]
  (set self.name_f name))
(fn HighScore.toString [self]
  (var commonSeps (CommonSeps.getInstance))
  (tostring (: (: (: (: (: (StringMaker.new) "append" self.name_f) "append" commonSeps.COLON) "appendlong" self.score) "append" commonSeps.FORWARD_SLASH) "append" self.scoreString)))
(do
  (set HighScore.__tostring (fn [self]
      (self:toString))))
HighScore

