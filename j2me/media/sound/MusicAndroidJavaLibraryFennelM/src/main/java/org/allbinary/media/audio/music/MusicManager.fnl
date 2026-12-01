;; Generated Code Do Not Modify
;; package org.allbinary.media.audio.music
(var MusicManager {})
(tset package.loaded "org.allbinary.media.audio.music.MusicManager" MusicManager)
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
(var Activity (java_lazy "android.app.Activity"))
(var Context (java_lazy "android.content.Context"))
(var Intent (java_lazy "android.content.Intent"))
(var AndroidServicesUtil (java_lazy "org.allbinary.android.AndroidServicesUtil"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var NoSound (java_lazy "org.allbinary.media.audio.NoSound"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var CommonStateStrings (java_lazy "org.allbinary.string.CommonStateStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GameTickTimeDelayHelper (java_lazy "org.allbinary.time.GameTickTimeDelayHelper"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var MusicStrings (java_lazy "org.allbinary.media.audio.music.MusicStrings"))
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
(set MusicManager.__index MusicManager)
(set MusicManager.className "MusicManager")
(set MusicManager.javaClassName "org.allbinary.media.audio.music.MusicManager")
(fn MusicManager._init_fields [self]
  (set self.PLAY "Play ")
  (set self.FOR " for: ")
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.musicStrings (MusicStrings.getInstance))
  (set self.commonStateStrings (CommonStateStrings.getInstance))
  (set self.basicArrayListUtil (BasicArrayListUtil.getInstance))
  (set self.resourceUtil (ResourceUtil.getInstance))
  (set self.androidServicesUtil (AndroidServicesUtil.getInstance))
  (set self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
  (set self.timeDelayHelper (TimeDelayHelper.new 0))
  (set self.timeDelayHelper2 (TimeDelayHelper.new 1200))
  (if (= self.songList nil)
    (do
      (set self.songList nil)))
  (set self.currentSongSound (NoSound.getInstance))
  (set self.nextSongSound (NoSound.getInstance))
  (set self.leftVolume 100)
  (set self.rightVolume 100)
  (if (= self.musicServiceClass nil)
    (do
      (set self.musicServiceClass nil)))
  (if (= self.currentIntent nil)
    (do
      (set self.currentIntent nil))))
(fn MusicManager._jinit [self musicServiceClass songList]
  (MusicManager._init_fields self)
  (PreLogUtil.put (+ self.commonStateStrings.CONTEXT (self.resourceUtil:getContext)) self self.commonStrings.CONSTRUCTOR)
  (set self.musicServiceClass musicServiceClass)
  (set self.currentIntent (Intent.new (self.resourceUtil:getContext) musicServiceClass))
  (set self.songList songList)
  self)
(fn MusicManager.new [...]
  (var self (setmetatable {} MusicManager))
  (MusicManager._jinit self ...)
  self)
(fn MusicManager.nextSong [self nextSongSound leftVolume rightVolume]
  (var nextSongSound nextSongSound)
  (if (rawequal nextSongSound nil)
    (do
      (set nextSongSound (NoSound.getInstance))))
  (set self.nextSongSound nextSongSound)
  (set self.leftVolume leftVolume)
  (set self.rightVolume rightVolume)
  (self:reset)
  (values))
(fn MusicManager.reset [self]
  (set self.timeDelayHelper.delay 0))
(fn MusicManager.process [self]
  (if (rawequal (self.songList:size) 0)
    (do
      (values))
    (do
      (if (self.timeDelayHelper:isTime self.gameTickTimeDelayHelper.startTime)
        (do
          (self:startNewSong)
          (values))
        (do
          (if (self.timeDelayHelper2:isTime self.gameTickTimeDelayHelper.startTime)
            (do
              (if (self.androidServicesUtil:isServiceRunning (or self.musicServiceClass.javaClassName self.musicServiceClass.className))
                nil
                (do
                  (self:startNewSong))))))))))
(fn MusicManager.show [self]
  (do
    (var index (self.songList:size))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (var sound (self.songList:get index))
      (var duration (java_int (sound:getDuration)))
      (PreLogUtil.put (tostring (: (: (: (: (StringMaker.new) "append" self.PLAY) "append" (sound:getResource)) "append" self.FOR) "appendlong" duration)) self self.commonStrings.PROCESS))))
(fn MusicManager.startNewSong [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (self.resourceUtil:getContext) "stopService" self.currentIntent)
      (if (rawequal self.nextSongSound (NoSound.getInstance))
        (do
          (set self.currentSongSound (self.basicArrayListUtil:getRandom self.songList)))
        (do
          (set self.currentSongSound self.nextSongSound)
          (set self.nextSongSound (NoSound.getInstance))))
      (var duration (java_int (self.currentSongSound:getDuration)))
      (PreLogUtil.put (tostring (: (: (: (: (StringMaker.new) "append" self.PLAY) "append" (self.currentSongSound:getResource)) "append" self.FOR) "appendlong" duration)) self self.commonStrings.PROCESS)
      (set self.timeDelayHelper.delay duration)
      (self.currentIntent:putExtra self.musicStrings.SONG_EXTRA ((. (require "allbinary_java") "number_value") (self.resourceUtil:getResourceId (self.currentSongSound:getResource)) "intValue"))
      (self.currentIntent:putExtra self.musicStrings.LEFT_VOLUME self.leftVolume)
      (self.currentIntent:putExtra self.musicStrings.RIGHT_VOLUME self.rightVolume)
      (: (self.resourceUtil:getContext) "startService" self.currentIntent)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var resource (. (StringUtil.getInstance) "EMPTY_STRING"))
      (if (not (rawequal self.currentSongSound nil))
        (do
          (set resource (self.currentSongSound:getResource))))
      (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") self.commonStrings.EXCEPTION_LABEL) ((. (require "allbinary_java") "to_string") resource)) self self.commonStrings.PROCESS e))))
(fn MusicManager.stop [self]
  (: (self.resourceUtil:getContext) "stopService" self.currentIntent)
  (values))
(fn MusicManager.pause [activity musicServiceClass]
  (var commonStateStrings (CommonStateStrings.getInstance))
  (var musicPauseIntent (Intent.new activity musicServiceClass))
  (musicPauseIntent:putExtra commonStateStrings.ON_START_COMMAND 1)
  (activity:startService musicPauseIntent)
  (values))
(fn MusicManager.resume [activity musicServiceClass]
  (if (: (AndroidServicesUtil.getInstance) "isServiceRunning" (or musicServiceClass.javaClassName musicServiceClass.className))
    (do
      (var commonStateStrings (CommonStateStrings.getInstance))
      (var musicResumeIntent (Intent.new activity musicServiceClass))
      (musicResumeIntent:putExtra commonStateStrings.ON_START_COMMAND 2)
      (activity:startService musicResumeIntent))))
MusicManager

