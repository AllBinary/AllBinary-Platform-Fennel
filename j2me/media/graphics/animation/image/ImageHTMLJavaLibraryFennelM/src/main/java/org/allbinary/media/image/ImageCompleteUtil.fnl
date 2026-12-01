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
;; package org.allbinary.media.image
(var ImageCompleteUtil {})
(tset package.loaded "org.allbinary.media.image.ImageCompleteUtil" ImageCompleteUtil)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var GameFeatureImageCacheFactory (java_lazy "org.allbinary.image.GameFeatureImageCacheFactory"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var HashtableUtil (java_lazy "org.allbinary.util.HashtableUtil"))
(var PlaynImage (java_lazy "org.microemu.device.playn.PlaynImage"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set ImageCompleteUtil.__index ImageCompleteUtil)
(set ImageCompleteUtil.className "ImageCompleteUtil")
(set ImageCompleteUtil.javaClassName "org.allbinary.media.image.ImageCompleteUtil")
(fn ImageCompleteUtil._init_fields [self]
  (set self.timeDelayHelper (TimeDelayHelper.new 18000))
  (set self.allTimeDelayHelper (TimeDelayHelper.new 120000)))
(fn ImageCompleteUtil._jinit [self]
  (ImageCompleteUtil._init_fields self)
  self)
(fn ImageCompleteUtil.new []
  (ImageCompleteUtil._jinit (setmetatable {} ImageCompleteUtil)))
(fn ImageCompleteUtil.getInstance []
  ImageCompleteUtil.instance_f)
(fn ImageCompleteUtil.waitForImage [self image name]
  (self.timeDelayHelper:setStartTime)
  (self:waitForATime image name self.timeDelayHelper)
  (values))
(fn ImageCompleteUtil.isReady [self image name timeDelayHelper]
  (var playnImage image)
  (if (and (not (pick-values 1 (: (playnImage:getImage) "isReady"))) (rawequal (+ (: (playnImage:getImage) "width") (: (playnImage:getImage) "height")) 0))
    (do
      (if (timeDelayHelper:isTime)
        (do
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") ((. (require "allbinary_java") "to_string") name))) 0)))
      false)
    (do
      true)))
(fn ImageCompleteUtil.waitForATime [self image name timeDelayHelper]
  (var playnImage image)
  (while (and (not (pick-values 1 (: (playnImage:getImage) "isReady"))) (rawequal (+ (: (playnImage:getImage) "width") (: (playnImage:getImage) "height")) 0))
    (if (timeDelayHelper:isTime)
      (do
        (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") ((. (require "allbinary_java") "to_string") name))) 0)))))
(fn ImageCompleteUtil.waitForAll [self]
  (self.allTimeDelayHelper:setStartTime)
  (var hashtable (: (GameFeatureImageCacheFactory.getInstance) "getHashtable"))
  (var objectArray (: (HashtableUtil.getInstance) "getKeysAsArray" hashtable))
  (var size (or objectArray.n (length objectArray)))
  (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Total: ") ((. (require "allbinary_java") "to_string") size)) self "waitForAll")
  (for [index 0 (- size 1)]
    (self:waitForATime (hashtable:get (. objectArray (+ index 1))) (. objectArray (+ index 1)) self.allTimeDelayHelper)))
(set ImageCompleteUtil.instance_f (ImageCompleteUtil.new))
ImageCompleteUtil

