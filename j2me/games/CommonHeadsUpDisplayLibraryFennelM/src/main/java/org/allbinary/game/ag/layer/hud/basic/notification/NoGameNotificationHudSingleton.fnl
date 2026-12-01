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
(var NoGameNotificationHudSingleton {})
(tset package.loaded "org.allbinary.game.ag.layer.hud.basic.notification.NoGameNotificationHudSingleton" NoGameNotificationHudSingleton)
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
(var BasicHudFactory (java_lazy "org.allbinary.game.graphics.hud.BasicHudFactory"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GameNotificationHud (java_lazy "org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud"))
(var NoGameGameNotificationHud (java_lazy "org.allbinary.game.ag.layer.hud.basic.notification.NoGameGameNotificationHud"))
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
(set NoGameNotificationHudSingleton.__index NoGameNotificationHudSingleton)
(set NoGameNotificationHudSingleton.className "NoGameNotificationHudSingleton")
(set NoGameNotificationHudSingleton.javaClassName "org.allbinary.game.ag.layer.hud.basic.notification.NoGameNotificationHudSingleton")
(fn NoGameNotificationHudSingleton._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.gameNotificationHud GameNotificationHud.NULL_GAME_NOTIFICATION))
(fn NoGameNotificationHudSingleton.getInstance []
  NoGameNotificationHudSingleton.instance_f)
(fn NoGameNotificationHudSingleton._jinit [self]
  (NoGameNotificationHudSingleton._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (var basicHudFactory (BasicHudFactory.getInstance))
      (set self.gameNotificationHud (NoGameGameNotificationHud.new)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
  self)
(fn NoGameNotificationHudSingleton.new [...]
  (var self (setmetatable {} NoGameNotificationHudSingleton))
  (NoGameNotificationHudSingleton._jinit self ...)
  self)
(fn NoGameNotificationHudSingleton.getGameNotificationHud [self]
  self.gameNotificationHud)
(set NoGameNotificationHudSingleton.instance_f (NoGameNotificationHudSingleton.new))
NoGameNotificationHudSingleton

