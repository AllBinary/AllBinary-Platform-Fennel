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
;; package org.allbinary.media.audio.music
(var MusicStrings {})
(tset package.loaded "org.allbinary.media.audio.music.MusicStrings" MusicStrings)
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
(set MusicStrings.__index MusicStrings)
(set MusicStrings.className "MusicStrings")
(set MusicStrings.javaClassName "org.allbinary.media.audio.music.MusicStrings")
(fn MusicStrings._init_fields [self]
  (set self.SONG_EXTRA "SONG")
  (set self.LEFT_VOLUME "LEFT_VOLUME")
  (set self.RIGHT_VOLUME "RIGHT_VOLUME"))
(fn MusicStrings._jinit [self]
  (MusicStrings._init_fields self)
  self)
(fn MusicStrings.new []
  (MusicStrings._jinit (setmetatable {} MusicStrings)))
(fn MusicStrings.getInstance []
  MusicStrings.instance_f)
(set MusicStrings.instance_f (MusicStrings.new))
MusicStrings

