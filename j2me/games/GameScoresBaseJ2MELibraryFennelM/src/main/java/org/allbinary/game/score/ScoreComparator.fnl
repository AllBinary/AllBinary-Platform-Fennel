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
(var ScoreComparator {})
(tset package.loaded "org.allbinary.game.score.ScoreComparator" ScoreComparator)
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
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var DataInputStream (java_lazy "java.io.DataInputStream"))
(var EOFException (java_lazy "java.io.EOFException"))
(var IOException (java_lazy "java.io.IOException"))
(var RecordComparator (java_lazy "javax.microedition.rms.RecordComparator"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set ScoreComparator.__index ScoreComparator)
(set ScoreComparator.className "ScoreComparator")
(set ScoreComparator.javaClassName "org.allbinary.game.score.ScoreComparator")
(set ScoreComparator.java_implements " RecordComparator ")
(do
  (set ScoreComparator.java_interfaces (fn []
      [RecordComparator])))
(fn ScoreComparator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.isHighestBest nil)
    (do
      (set self.isHighestBest false))))
(fn ScoreComparator._jinit [self isHighestBest]
  (ScoreComparator._init_fields self)
  (set self.isHighestBest isHighestBest)
  self)
(fn ScoreComparator.new [...]
  (var self (setmetatable {} ScoreComparator))
  (ScoreComparator._jinit self ...)
  self)
(fn ScoreComparator.getBestScore [self]
  ((fn []
      (if self.isHighestBest
        (do
          (. (require "java.lang.Long") "MAX_VALUE"))
        (do
          0)))))
(fn ScoreComparator.compare [self recordOne recordTwo]
  (var byteArrayInputStreamOne (ByteArrayInputStream.new recordOne))
  (var inputStreamOne (DataInputStream.new byteArrayInputStreamOne))
  (var byteArrayInputStreamTwo (ByteArrayInputStream.new recordTwo))
  (var inputStreamTwo (DataInputStream.new byteArrayInputStreamTwo))
  (var scoreOne 0)
  (var scoreTwo 0)
  (var (try_ok try_error try_value) (pcall (fn []
      (inputStreamOne:readUTF)
      (inputStreamTwo:readUTF)
      (set scoreOne (inputStreamOne:readLong))
      (set scoreTwo (inputStreamTwo:readLong)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self "compare" e)))
  (if self.isHighestBest
    (do
      (self:getHighTooLow scoreOne scoreTwo))
    (do
      (self:getLowTooHigh scoreOne scoreTwo))))
(fn ScoreComparator.getHighTooLow [self scoreOne scoreTwo]
  (if (> scoreOne scoreTwo)
    (do
      RecordComparator.PRECEDES) (< scoreOne scoreTwo)
    (do
      RecordComparator.FOLLOWS)
    (do
      RecordComparator.EQUIVALENT)))
(fn ScoreComparator.getLowTooHigh [self scoreOne scoreTwo]
  (if (< scoreOne scoreTwo)
    (do
      RecordComparator.PRECEDES) (> scoreOne scoreTwo)
    (do
      RecordComparator.FOLLOWS)
    (do
      RecordComparator.EQUIVALENT)))
ScoreComparator

