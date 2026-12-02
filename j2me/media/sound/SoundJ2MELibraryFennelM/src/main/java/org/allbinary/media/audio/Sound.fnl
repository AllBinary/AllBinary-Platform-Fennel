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
;; package org.allbinary.media.audio
(var Sound {})
(tset package.loaded "org.allbinary.media.audio.Sound" Sound)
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
(var Player (java_lazy "javax.microedition.media.Player"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SoundInterface (require "org.allbinary.media.audio.SoundInterface"))
(var Runnable (require "java.lang.Runnable"))
(var NoPlayer (java_lazy "org.allbinary.media.audio.NoPlayer"))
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
(set Sound.__index Sound)
(set Sound.className "Sound")
(set Sound.javaClassName "org.allbinary.media.audio.Sound")
(set Sound.java_implements " SoundInterface Runnable ")
(do
  (set Sound.java_interfaces (fn []
      [SoundInterface Runnable])))
(fn Sound._init_fields [self]
  (if (= self.resource nil)
    (do
      (set self.resource nil)))
  (set self.player NoPlayer.NO_PLAYER))
(fn Sound._jinit [self resource]
  (Sound._init_fields self)
  (set self.resource resource)
  self)
(fn Sound.new [...]
  (var self (setmetatable {} Sound))
  (Sound._jinit self ...)
  self)
(fn Sound.getResource [self]
  self.resource)
(fn Sound.getPlayerP [self]
  self.player)
(fn Sound.setPlayerP [self player]
  (set self.player player))
(fn Sound.init [self] nil)
(fn Sound.getDuration [self]
  (- 1))
(fn Sound.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.player:start)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.put commonStrings.EXCEPTION self commonStrings.RUN))))
Sound

