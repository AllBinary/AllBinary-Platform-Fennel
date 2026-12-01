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
;; package org.allbinary.game.ag.layer.hud.basic.notification
(var GameNotification {})
(tset package.loaded "org.allbinary.game.ag.layer.hud.basic.notification.GameNotification" GameNotification)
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
(var GameNotificationEvent (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEvent"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set GameNotification.__index GameNotification)
(set GameNotification.className "GameNotification")
(set GameNotification.javaClassName "org.allbinary.game.ag.layer.hud.basic.notification.GameNotification")
(fn GameNotification._init_fields [self]
  (set self.stringList (BasicArrayListD.new))
  (set self.timeList (BasicArrayListD.new))
  (set self.colorList (BasicArrayListD.new)))
(fn GameNotification._jinit [self]
  (GameNotification._init_fields self)
  self)
(fn GameNotification.new []
  (GameNotification._jinit (setmetatable {} GameNotification)))
(fn GameNotification.add [self string_ seconds basicColor]
  (if (not (pick-values 1 (self.stringList:contains string_)))
    (do
      (self.stringList:add string_)
      (self.timeList:add seconds)
      (self.colorList:add basicColor))))
(fn GameNotification.clear [self]
  (self.stringList:clear)
  (self.timeList:clear)
  (self.colorList:clear)
  (values))
(fn GameNotification.getSize [self]
  (self.stringList:size))
(set GameNotification.NULL_GAME_NOTIFICATION_EVENT (GameNotificationEvent.new (. (NullUtil.getInstance) "NULL_OBJECT") (. (StringUtil.getInstance) "EMPTY_STRING") 0 (. (BasicColorFactory.getInstance) "RED") (. (BooleanFactory.getInstance) "FALSE")))
GameNotification

