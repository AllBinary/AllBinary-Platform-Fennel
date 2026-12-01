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
;; package org.allbinary.game.input
(var TextNotificationUtil {})
(tset package.loaded "org.allbinary.game.input.TextNotificationUtil" TextNotificationUtil)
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
(var GameNotificationEventHandler (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEventHandler"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var ErrorSound (java_lazy "org.allbinary.media.audio.ErrorSound"))
(var PrimaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.PrimaryPlayerQueueFactory"))
(var SelectSound (java_lazy "org.allbinary.media.audio.SelectSound"))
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
(set TextNotificationUtil.__index TextNotificationUtil)
(set TextNotificationUtil.className "TextNotificationUtil")
(set TextNotificationUtil.javaClassName "org.allbinary.game.input.TextNotificationUtil")
(fn TextNotificationUtil._init_fields [self]
  (set self.TWO (: (SmallIntegerSingletonFactory.getInstance) "getAt" 2))
  (set self.FALSE (. (BooleanFactory.getInstance) "FALSE"))
  (set self.gameNotificationEventHandler (GameNotificationEventHandler.getInstance)))
(fn TextNotificationUtil._jinit [self]
  (TextNotificationUtil._init_fields self)
  self)
(fn TextNotificationUtil.new []
  (TextNotificationUtil._jinit (setmetatable {} TextNotificationUtil)))
(fn TextNotificationUtil.getInstance []
  TextNotificationUtil.instance_f)
(fn TextNotificationUtil.fireError [self message]
  (: (PrimaryPlayerQueueFactory.getInstance) "add" (ErrorSound.getInstance))
  (self:fire message)
  (values))
(fn TextNotificationUtil.fireNew [self message]
  (: (PrimaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
  (self:fire message)
  (values))
(fn TextNotificationUtil.fireSuccess [self message]
  (: (PrimaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
  (self:fire message)
  (values))
(fn TextNotificationUtil.fire [self message]
  (var gameNotificationEvent (GameNotificationEvent.new self message self.TWO (. (BasicColorFactory.getInstance) "RED") self.FALSE))
  (self.gameNotificationEventHandler:fireEvent gameNotificationEvent)
  (values))
(set TextNotificationUtil.instance_f (TextNotificationUtil.new))
TextNotificationUtil

