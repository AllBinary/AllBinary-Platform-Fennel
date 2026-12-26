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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set Sounds.__index Sounds)
(set Sounds.className "Sounds")
(set Sounds.javaClassName "org.allbinary.media.audio.Sounds")
(fn Sounds._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pSounds (CommonStrings.getInstance))
  (set self.soundStrings_pSounds (SoundStrings.getInstance))
  (if (= self.soundsFactoryInterface_pSounds nil)
    (do
      (set self.soundsFactoryInterface_pSounds nil))))
(fn Sounds._jinit [self soundsFactoryInterface]
  (Sounds._init_fields self)
  (set self.soundsFactoryInterface_pSounds soundsFactoryInterface)
  self)
(fn Sounds.new [...]
  (var self (setmetatable {} Sounds))
  (Sounds._jinit self ...)
  self)
(fn Sounds.init [self]
  (self.logUtil:putF self.commonStrings_pSounds.START self self.commonStrings_pSounds.INIT)
  (var commonLabels (CommonLabels.getInstance))
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (self.soundsFactoryInterface_pSounds:init)
  (var soundInterfaceArray (self.soundsFactoryInterface_pSounds:getSoundInterfaceArray))
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (var indexInteger nil)
  (var indexString nil)
  (var stringBuffer (StringMaker.new))
  (for [i 0 (- (or soundInterfaceArray.n (length soundInterfaceArray)) 1)]
    (var soundInterfaceCanBeNull (. soundInterfaceArray (+ i 1)))
    (if (not (rawequal soundInterfaceCanBeNull nil))
      (do
        (set indexInteger (smallIntegerSingletonFactory:getAt i))
        (set indexString ((. (require "allbinary_java") "to_string") indexInteger))
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (stringBuffer:append commonLabels.INDEX_LABEL)
        (stringBuffer:append indexString)
        (stringBuffer:append self.soundStrings_pSounds.SOUND)
        (stringBuffer:append (or (. ((. (require "allbinary_java") "get_class") soundInterfaceCanBeNull) "javaClassName") (. ((. (require "allbinary_java") "get_class") soundInterfaceCanBeNull) "className")))
        (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings_pSounds.INIT)
        (soundInterfaceCanBeNull:init)
        (progressCanvas:addNormalPortion 100 ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.soundStrings_pSounds.INIT_SOUND) "append" indexString))))))
  (self.soundsFactoryInterface_pSounds:setInitialized true)
  (self.logUtil:putF self.commonStrings_pSounds.END self self.commonStrings_pSounds.INIT)
  (values))
(fn Sounds.stopAll [self]
  (self.logUtil:putF self.commonStrings_pSounds.START self self.soundStrings_pSounds.STOP_ALL)
  (var soundInterfaceArray (self.soundsFactoryInterface_pSounds:getSoundInterfaceArray))
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (var player nil)
  (for [index 0 (- (or soundInterfaceArray.n (length soundInterfaceArray)) 1)]
    (if (not (rawequal (. soundInterfaceArray (+ index 1)) nil))
      (do
        (set player (: (. soundInterfaceArray (+ index 1)) "getPlayerP"))
        (if (not (rawequal player nil))
          (do
            (player:stop)
            (progressCanvas:addPortion 100 self.soundStrings_pSounds.STOPPING_SOUND index)))))))
(fn Sounds.closeAll [self]
  (self.logUtil:putF self.commonStrings_pSounds.START self self.soundStrings_pSounds.CLOSE_ALL)
  (var soundInterfaceArray (self.soundsFactoryInterface_pSounds:getSoundInterfaceArray))
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (var player nil)
  (for [index 0 (- (or soundInterfaceArray.n (length soundInterfaceArray)) 1)]
    (if (not (rawequal (. soundInterfaceArray (+ index 1)) nil))
      (do
        (set player (: (. soundInterfaceArray (+ index 1)) "getPlayerP"))
        (if (not (rawequal player nil))
          (do
            (player:close)
            (progressCanvas:addPortion 100 self.soundStrings_pSounds.CLOSING_SOUND index)))))))
Sounds

