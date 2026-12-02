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
(var PlayerQueue {})
(tset package.loaded "org.allbinary.media.audio.PlayerQueue" PlayerQueue)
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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var NoSound (java_lazy "org.allbinary.media.audio.NoSound"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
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
(set PlayerQueue.__index PlayerQueue)
(set PlayerQueue.className "PlayerQueue")
(set PlayerQueue.javaClassName "org.allbinary.media.audio.PlayerQueue")
(fn PlayerQueue._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (tset self "list" (BasicArrayListD.new))
  (if (= self.max nil)
    (do
      (set self.max 0))))
(fn PlayerQueue._jinit [self max]
  (PlayerQueue._init_fields self)
  (set self.max max)
  self)
(fn PlayerQueue.new [...]
  (var self (setmetatable {} PlayerQueue))
  (PlayerQueue._jinit self ...)
  self)
(fn PlayerQueue.add [self sound]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (pick-values 1 (: (. self "list") "contains" sound)))
        (do
          (: (. self "list") "add" sound))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.put self.commonStrings.EXCEPTION self self.commonStrings.ADD))))
(fn PlayerQueue.process [self]
  (var sound (NoSound.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var played false)
      (if (> (: (. self "list") "size") 0)
        (do
          (set sound (: (. self "list") "removeAt" 0))
          (if (not (rawequal sound nil))
            (do
              (: (sound:getPlayerP) "start")))
          (while (> (: (. self "list") "size") self.max)
            (: (. self "list") "removeAt" 0))
          (set played true)))
      (do
        (values "__jreturn" played)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var resource (. (StringUtil.getInstance) "EMPTY_STRING"))
      (if (not (rawequal sound nil))
        (do
          (set resource (sound:getResource))))
      (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" self.commonStrings.EXCEPTION_LABEL) "append" resource)) self self.commonStrings.PROCESS)
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn PlayerQueue.clear [self]
  (: (. self "list") "clear")
  (values))
(fn PlayerQueue.toString [self]
  (tostring (: (: (StringMaker.new) "append" PlayerQueue.TOTAL) "appendint" (: (. self "list") "size"))))
(do
  (set PlayerQueue.__tostring (fn [self]
      (self:toString))))
(set PlayerQueue.TOTAL "Sounds In Queue: ")
PlayerQueue

