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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var PlaynImage (java_lazy "org.microemu.device.playn.PlaynImage"))
(var CoreImage (java_lazy "playn.core.CoreImage"))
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
  (set self.ISREADY "isReady")
  (set self.COMPLETE "Image loading complete for: "))
(fn ImageCompleteUtil._jinit [self]
  (ImageCompleteUtil._init_fields self)
  self)
(fn ImageCompleteUtil.new []
  (ImageCompleteUtil._jinit (setmetatable {} ImageCompleteUtil)))
(fn ImageCompleteUtil.getInstance []
  ImageCompleteUtil.instance_f)
(fn ImageCompleteUtil.waitForImage [self image name] nil)
(fn ImageCompleteUtil.isReady [self image name timeDelayHelper]
  (var playnImage image)
  (var playnCoreImage (playnImage:getImage))
  (if (or (not (pick-values 1 (playnCoreImage:isReady))) (<= (+ (playnCoreImage:width) (playnCoreImage:height)) 0))
    (do
      (self:handleTimeout name)
      false)
    (do
      (if (not (pick-values 1 (image:isReady)))
        (do
          (image:init (image:getImage))
          (if (not (pick-values 1 (image:isReady)))
            (do
              (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Waiting for Not Ready Image: ") ((. (require "allbinary_java") "to_string") (image:getName))) self self.ISREADY)))))
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") self.COMPLETE) ((. (require "allbinary_java") "to_string") (image:getName))) self commonStrings.SUCCESS)
      true)))
(fn ImageCompleteUtil.handleTimeout [self name] nil)
(fn ImageCompleteUtil.waitForAll [self] nil)
(set ImageCompleteUtil.instance_f (ImageCompleteUtil.new))
ImageCompleteUtil

