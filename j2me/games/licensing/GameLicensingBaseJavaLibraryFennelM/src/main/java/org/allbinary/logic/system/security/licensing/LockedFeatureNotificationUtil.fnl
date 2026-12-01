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
;; package org.allbinary.logic.system.security.licensing
(var LockedFeatureNotificationUtil {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil" LockedFeatureNotificationUtil)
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
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var ErrorSound (java_lazy "org.allbinary.media.audio.ErrorSound"))
(var PrimaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.PrimaryPlayerQueueFactory"))
(var LicenseStrings (java_lazy "org.allbinary.logic.system.security.licensing.LicenseStrings"))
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
(set LockedFeatureNotificationUtil.__index LockedFeatureNotificationUtil)
(set LockedFeatureNotificationUtil.className "LockedFeatureNotificationUtil")
(set LockedFeatureNotificationUtil.javaClassName "org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil")
(fn LockedFeatureNotificationUtil._init_fields [self]
  (set self.gameNotificationEvent (GameNotificationEvent.new self (. (LicenseStrings.getInstance) "LOCKED") (: (SmallIntegerSingletonFactory.getInstance) "getAt" 3) (. (BasicColorFactory.getInstance) "RED") (. (BooleanFactory.getInstance) "FALSE"))))
(fn LockedFeatureNotificationUtil._jinit [self]
  (LockedFeatureNotificationUtil._init_fields self)
  self)
(fn LockedFeatureNotificationUtil.new []
  (LockedFeatureNotificationUtil._jinit (setmetatable {} LockedFeatureNotificationUtil)))
(fn LockedFeatureNotificationUtil.getInstance []
  LockedFeatureNotificationUtil.instance_f)
(fn LockedFeatureNotificationUtil.fire [self]
  (: (PrimaryPlayerQueueFactory.getInstance) "add" (ErrorSound.getInstance))
  (: (GameNotificationEventHandler.getInstance) "fireEvent" self.gameNotificationEvent)
  (values))
(fn LockedFeatureNotificationUtil.fireWithColor [self basicColor]
  (: (PrimaryPlayerQueueFactory.getInstance) "add" (ErrorSound.getInstance))
  (self.gameNotificationEvent:setBasicColorP basicColor)
  (: (GameNotificationEventHandler.getInstance) "fireEvent" self.gameNotificationEvent)
  (values))
(set LockedFeatureNotificationUtil.instance_f (LockedFeatureNotificationUtil.new))
LockedFeatureNotificationUtil

