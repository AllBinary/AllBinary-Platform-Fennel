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
;; package org.allbinary.audio
(var AudioContentTypeDataFactory {})
(tset package.loaded "org.allbinary.audio.AudioContentTypeDataFactory" AudioContentTypeDataFactory)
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
(var AudioContentTypeData (java_lazy "org.allbinary.audio.AudioContentTypeData"))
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
(set AudioContentTypeDataFactory.__index AudioContentTypeDataFactory)
(set AudioContentTypeDataFactory.className "AudioContentTypeDataFactory")
(set AudioContentTypeDataFactory.javaClassName "org.allbinary.audio.AudioContentTypeDataFactory")
(fn AudioContentTypeDataFactory._init_fields [self]
  (set self.MIME_AUDIO_TONE (AudioContentTypeData.new "audio/x-tone-seq"))
  (set self.MIME_AUDIO_AMR (AudioContentTypeData.new "audio/amr"))
  (set self.MIME_AUDIO_AMR_WB (AudioContentTypeData.new "audio/amr-wb"))
  (set self.MIME_AUDIO_WAV (AudioContentTypeData.new "audio/x-wav"))
  (set self.MIME_AUDIO_MIDI (AudioContentTypeData.new "audio/midi"))
  (set self.MIME_AUDIO_SP_MIDI (AudioContentTypeData.new "audio/sp-midi")))
(fn AudioContentTypeDataFactory.getInstance []
  AudioContentTypeDataFactory.instance_f)
(fn AudioContentTypeDataFactory._jinit [self]
  (AudioContentTypeDataFactory._init_fields self)
  self)
(fn AudioContentTypeDataFactory.new [...]
  (var self (setmetatable {} AudioContentTypeDataFactory))
  (AudioContentTypeDataFactory._jinit self ...)
  self)
(set AudioContentTypeDataFactory.instance_f (AudioContentTypeDataFactory.new))
AudioContentTypeDataFactory

