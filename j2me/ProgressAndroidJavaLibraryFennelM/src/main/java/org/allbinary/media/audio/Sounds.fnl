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
(var Sounds {})
(tset package.loaded "org.allbinary.media.audio.Sounds" Sounds)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var SoundStrings (java_lazy "org.allbinary.media.audio.SoundStrings"))
(var SoundsFactoryInterface (java_lazy "org.allbinary.media.audio.SoundsFactoryInterface"))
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
(set Sounds.__index Sounds)
(set Sounds.className "Sounds")
(set Sounds.javaClassName "org.allbinary.media.audio.Sounds")
(fn Sounds._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.soundStrings (SoundStrings.getInstance))
  (if (= self.soundsFactoryInterface nil)
    (do
      (set self.soundsFactoryInterface nil))))
(fn Sounds._jinit [self soundsFactoryInterface]
  (Sounds._init_fields self)
  (set self.soundsFactoryInterface soundsFactoryInterface)
  self)
(fn Sounds.new [...]
  (var self (setmetatable {} Sounds))
  (Sounds._jinit self ...)
  self)
(fn Sounds.init [self]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.INIT)
  (var commonLabels (CommonLabels.getInstance))
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (self.soundsFactoryInterface:init)
  (var soundInterfaceArray (self.soundsFactoryInterface:getSoundInterfaceArray))
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (var indexInteger nil)
  (var indexString nil)
  (var stringBuffer (StringMaker.new))
  (for [i 0 (- (or soundInterfaceArray.n (length soundInterfaceArray)) 1)]
    (var soundInterfaceCanBeNull (. soundInterfaceArray (+ i 1)))
    (if (not (rawequal soundInterfaceCanBeNull nil))
      (do
        (set indexInteger (smallIntegerSingletonFactory:getAt i))
        (set indexString (tostring indexInteger))
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (stringBuffer:append commonLabels.INDEX_LABEL)
        (stringBuffer:append indexString)
        (stringBuffer:append self.soundStrings.SOUND)
        (stringBuffer:append (or (. (getmetatable soundInterfaceCanBeNull) "javaClassName") (. (getmetatable soundInterfaceCanBeNull) "className")))
        (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.INIT)
        (soundInterfaceCanBeNull:init)
        (progressCanvas:addNormalPortion 100 (tostring (: (: (StringMaker.new) "append" self.soundStrings.INIT_SOUND) "append" indexString))))))
  (self.soundsFactoryInterface:setInitialized true)
  (self.logUtil:putF self.commonStrings.END self self.commonStrings.INIT)
  (values))
(fn Sounds.stopAll [self]
  (self.logUtil:putF self.commonStrings.START self self.soundStrings.STOP_ALL)
  (var soundInterfaceArray (self.soundsFactoryInterface:getSoundInterfaceArray))
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (var player nil)
  (for [index 0 (- (or soundInterfaceArray.n (length soundInterfaceArray)) 1)]
    (if (not (rawequal (. soundInterfaceArray (+ index 1)) nil))
      (do
        (set player (: (. soundInterfaceArray (+ index 1)) "getPlayerP"))
        (if (not (rawequal player nil))
          (do
            (player:stop)
            (progressCanvas:addPortion 100 self.soundStrings.STOPPING_SOUND index)))))))
(fn Sounds.closeAll [self]
  (self.logUtil:putF self.commonStrings.START self self.soundStrings.CLOSE_ALL)
  (var soundInterfaceArray (self.soundsFactoryInterface:getSoundInterfaceArray))
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (var player nil)
  (for [index 0 (- (or soundInterfaceArray.n (length soundInterfaceArray)) 1)]
    (if (not (rawequal (. soundInterfaceArray (+ index 1)) nil))
      (do
        (set player (: (. soundInterfaceArray (+ index 1)) "getPlayerP"))
        (if (not (rawequal player nil))
          (do
            (player:close)
            (progressCanvas:addPortion 100 self.soundStrings.CLOSING_SOUND index)))))))
Sounds

