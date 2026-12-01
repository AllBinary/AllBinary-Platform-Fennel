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
(var MediaPlayerUtil {})
(tset package.loaded "org.allbinary.media.audio.MediaPlayerUtil" MediaPlayerUtil)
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
(var MediaPlayer (java_lazy "android.media.MediaPlayer"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set MediaPlayerUtil.__index MediaPlayerUtil)
(set MediaPlayerUtil.className "MediaPlayerUtil")
(set MediaPlayerUtil.javaClassName "org.allbinary.media.audio.MediaPlayerUtil")
(fn MediaPlayerUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn MediaPlayerUtil._jinit [self]
  (MediaPlayerUtil._init_fields self)
  self)
(fn MediaPlayerUtil.new []
  (MediaPlayerUtil._jinit (setmetatable {} MediaPlayerUtil)))
(fn MediaPlayerUtil.getInstance []
  MediaPlayerUtil.instance_f)
(fn MediaPlayerUtil.waitForMediaPlayer [self mediaPlayer]
  (var MESSAGE "Not Stopped Waiting")
  (var METHOD_NAME "wait")
  (var index 0)
  (while (and (mediaPlayer:isPlaying) (< index 50))
    (self.logUtil:putF MESSAGE self METHOD_NAME)
    ((. (require "java.lang.Thread") "sleep") 100)
    (set index (+ index 1))))
(set MediaPlayerUtil.instance_f (MediaPlayerUtil.new))
MediaPlayerUtil

