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
;; package org.allbinary.media.image.comparison.motion
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MotionRectanglesImageInputOutput {})
(tset package.loaded "org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput" MotionRectanglesImageInputOutput)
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
(var Graphics (java_lazy "java.awt.Graphics"))
(var Rectangle (java_lazy "java.awt.Rectangle"))
(var Color (java_lazy "java.awt.Color"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ImageOutputData (java_lazy "org.allbinary.input.automation.ImageOutputData"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LongUtil (java_lazy "org.allbinary.logic.java.number.LongUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AutomaticCacheInterface (java_lazy "org.allbinary.logic.util.cache.AutomaticCacheInterface"))
(var PoolInterface (java_lazy "org.allbinary.logic.util.cache.PoolInterface"))
(var MediaDataFactory (java_lazy "org.allbinary.logic.visual.media.MediaDataFactory"))
(var ImagePersistanceUtil (java_lazy "org.allbinary.media.image.ImagePersistanceUtil"))
(var BufferedImageCacheable (java_lazy "org.allbinary.media.image.cache.BufferedImageCacheable"))
(var BufferedImageInfo (java_lazy "org.allbinary.media.image.cache.BufferedImageInfo"))
(var BufferedImageInfoFactory (java_lazy "org.allbinary.media.image.cache.BufferedImageInfoFactory"))
(var BufferedImagePoolSingleton (java_lazy "org.allbinary.media.image.cache.BufferedImagePoolSingleton"))
(var ImageComparisonResult (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResult"))
(var ImageIOInterface (java_lazy "org.allbinary.media.image.io.ImageIOInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AllMotionRectanglesResultsCacheSingleton (java_lazy "org.allbinary.media.image.comparison.motion.AllMotionRectanglesResultsCacheSingleton"))
(var ConsolidatedMotionRectanglesResultsCacheSingleton (java_lazy "org.allbinary.media.image.comparison.motion.ConsolidatedMotionRectanglesResultsCacheSingleton"))
(var ConstrainedMotionRectanglesResultsCacheSingleton (java_lazy "org.allbinary.media.image.comparison.motion.ConstrainedMotionRectanglesResultsCacheSingleton"))
(var MotionRectangle (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectangle"))
(var MotionRectangles (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectangles"))
(var MotionRectanglesResultsFrameCacheable (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_11 jf_val_11
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set MotionRectanglesImageInputOutput.__index MotionRectanglesImageInputOutput)
(set MotionRectanglesImageInputOutput.className "MotionRectanglesImageInputOutput")
(set MotionRectanglesImageInputOutput.javaClassName "org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput")
(set MotionRectanglesImageInputOutput.java_implements " ImageIOInterface ")
(do
  (set MotionRectanglesImageInputOutput.java_interfaces (fn []
      [ImageIOInterface])))
(fn MotionRectanglesImageInputOutput._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.NUMBER_OF_IMAGES 1))
(fn MotionRectanglesImageInputOutput._jinit [self]
  (MotionRectanglesImageInputOutput._init_fields self)
  self)
(fn MotionRectanglesImageInputOutput.new [...]
  (var self (setmetatable {} MotionRectanglesImageInputOutput))
  (MotionRectanglesImageInputOutput._jinit self ...)
  self)
(fn MotionRectanglesImageInputOutput.save_j1 [self frame]
  (var commonStrings (CommonStrings.getInstance))
  (var motionRectanglesResultsFrameCacheable (: (pick-values 1 (AllMotionRectanglesResultsCacheSingleton.getInstance)) "get" frame))
  (if (not (rawequal motionRectanglesResultsFrameCacheable nil))
    (do
      (var motionRectangles (motionRectanglesResultsFrameCacheable:getMotionRectangles))
      (self:save motionRectangles frame)
      (set motionRectanglesResultsFrameCacheable (: (pick-values 1 (ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance)) "get" frame))
      (set motionRectangles (motionRectanglesResultsFrameCacheable:getMotionRectangles))
      (self:save motionRectangles frame)
      (set motionRectanglesResultsFrameCacheable (: (pick-values 1 (ConstrainedMotionRectanglesResultsCacheSingleton.getInstance)) "get" frame))
      (set motionRectangles (motionRectanglesResultsFrameCacheable:getMotionRectangles))
      (self:save motionRectangles frame))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "No Motion Rectangle Results for Frame: ") ((. (require "allbinary_java") "to_string") frame)) self commonStrings.SAVE))))
(fn MotionRectanglesImageInputOutput.save_j2 [self motionRectangles frame]
  (var commonStrings (CommonStrings.getInstance))
  (var filePathStringBuffer (StringMaker.new))
  (filePathStringBuffer:append ImageOutputData.SAVE_PATH)
  (filePathStringBuffer:append (LongUtil.fillIn (tostring frame)))
  (filePathStringBuffer:append "_")
  (filePathStringBuffer:append (motionRectangles:getName))
  (var filePathStringBuffer1 (StringMaker.new))
  (filePathStringBuffer1:append (tostring filePathStringBuffer))
  (filePathStringBuffer1:append "_1")
  (filePathStringBuffer1:append (: (. (MediaDataFactory.getInstance) "JPG") "getExtension"))
  (var filePathStringBuffer2 (StringMaker.new))
  (filePathStringBuffer2:append (tostring filePathStringBuffer))
  (filePathStringBuffer2:append "_2")
  (filePathStringBuffer2:append (: (. (MediaDataFactory.getInstance) "JPG") "getExtension"))
  (var filePathStringBuffer3 (StringMaker.new))
  (filePathStringBuffer3:append (tostring filePathStringBuffer))
  (filePathStringBuffer3:append (: (. (MediaDataFactory.getInstance) "JPG") "getExtension"))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Motion Image File Path 1: ") ((. (require "allbinary_java") "to_string") (tostring filePathStringBuffer1))) self commonStrings.SAVE)
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Motion Image File Path 2: ") ((. (require "allbinary_java") "to_string") (tostring filePathStringBuffer2))) self commonStrings.SAVE)
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Motion Image File Path 2: ") ((. (require "allbinary_java") "to_string") (tostring filePathStringBuffer3))) self commonStrings.SAVE)
  (var bufferedImageCacheables (java_new_array nil self.NUMBER_OF_IMAGES))
  (var imageComparisonInfo (motionRectangles:getImageComparisonResult))
  (var originalBufferedImage (. (imageComparisonInfo:getBufferedImages) 1))
  (var bufferedImageInfo (BufferedImageInfoFactory.getInstance imageComparisonInfo.imageWidth imageComparisonInfo.imageHeight (originalBufferedImage:getType)))
  (var poolInterface (BufferedImagePoolSingleton.getInstance))
  (for [index 0 (- self.NUMBER_OF_IMAGES 1)]
    (tset bufferedImageCacheables (+ index 1) (poolInterface:remove bufferedImageInfo)))
  (: (: (. bufferedImageCacheables 1) "getBufferedImage") "setData" (: (. (imageComparisonInfo:getBufferedImages) 2) "getData"))
  (if (> self.NUMBER_OF_IMAGES 1)
    (do
      (: (: (. bufferedImageCacheables 2) "getBufferedImage") "setData" (: (. (imageComparisonInfo:getBufferedImages) 2) "getData"))))
  (var bufferedImageGraphicsArray nil)
  (set bufferedImageGraphicsArray (java_new_array nil self.NUMBER_OF_IMAGES))
  (for [index 0 (- self.NUMBER_OF_IMAGES 1)]
    (tset bufferedImageGraphicsArray (+ index 1) (: (: (. bufferedImageCacheables (+ index 1)) "getBufferedImage") "getGraphics")))
  (var rectangelList (motionRectangles:getVector))
  (var size (rectangelList:size))
  (for [index2 0 (- size 1)]
    (var motionRectangle (rectangelList:get index2))
    (var rectangle (motionRectangle:getRectangle))
    (for [index 0 (- self.NUMBER_OF_IMAGES 1)]
      (: (. bufferedImageGraphicsArray (+ index 1)) "setColor" Color.ORANGE)
      (: (. bufferedImageGraphicsArray (+ index 1)) "drawRect" rectangle.x rectangle.y rectangle.width rectangle.height)))
  (var imagePersistanceUtil (ImagePersistanceUtil.getInstance))
  (if (> self.NUMBER_OF_IMAGES 1)
    (do
      (imagePersistanceUtil:saveWithImageIO (tostring filePathStringBuffer1) (: (. bufferedImageCacheables 2) "getBufferedImage"))))
  (imagePersistanceUtil:saveWithImageIO (tostring filePathStringBuffer2) (: (. bufferedImageCacheables 1) "getBufferedImage"))
  (if (> self.NUMBER_OF_IMAGES 2)
    (do
      (imagePersistanceUtil:saveWithImageIO (tostring filePathStringBuffer3) (: (. bufferedImageCacheables 3) "getBufferedImage")))))
(fn MotionRectanglesImageInputOutput.save [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:save_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:save_j2 ...))
        (do
          (error (.. "No method save takes " (.. count " arguments")))
          (values))))))
(set MotionRectanglesImageInputOutput.save__jdispatcher MotionRectanglesImageInputOutput.save)
MotionRectanglesImageInputOutput

