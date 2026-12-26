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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
(set MotionRectanglesImageInputOutput.__index MotionRectanglesImageInputOutput)
(set MotionRectanglesImageInputOutput.className "MotionRectanglesImageInputOutput")
(set MotionRectanglesImageInputOutput.javaClassName "org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput")
(set MotionRectanglesImageInputOutput.java_implements " ImageIOInterface ")
(do
  (set MotionRectanglesImageInputOutput.java_interfaces (fn []
      [ImageIOInterface])))
(fn MotionRectanglesImageInputOutput._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.NUMBER_OF_IMAGES_pMotionRectanglesImageInputOutput 1))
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
      (self.logUtil:putF (.. "No Motion Rectangle Results for Frame: " ((. (require "allbinary_java") "to_string") frame)) self commonStrings.SAVE))))
(fn MotionRectanglesImageInputOutput.save_j2 [self motionRectangles frame]
  (var commonStrings (CommonStrings.getInstance))
  (var filePathStringBuffer (StringMaker.new))
  (filePathStringBuffer:append ImageOutputData.SAVE_PATH)
  (filePathStringBuffer:append (LongUtil.fillIn ((. (require "allbinary_java") "to_string") frame)))
  (filePathStringBuffer:append "_")
  (filePathStringBuffer:append (motionRectangles:getName))
  (var filePathStringBuffer1 (StringMaker.new))
  (filePathStringBuffer1:append ((. (require "allbinary_java") "to_string") filePathStringBuffer))
  (filePathStringBuffer1:append "_1")
  (filePathStringBuffer1:append (: (. (MediaDataFactory.getInstance) "JPG") "getExtension"))
  (var filePathStringBuffer2 (StringMaker.new))
  (filePathStringBuffer2:append ((. (require "allbinary_java") "to_string") filePathStringBuffer))
  (filePathStringBuffer2:append "_2")
  (filePathStringBuffer2:append (: (. (MediaDataFactory.getInstance) "JPG") "getExtension"))
  (var filePathStringBuffer3 (StringMaker.new))
  (filePathStringBuffer3:append ((. (require "allbinary_java") "to_string") filePathStringBuffer))
  (filePathStringBuffer3:append (: (. (MediaDataFactory.getInstance) "JPG") "getExtension"))
  (self.logUtil:putF (.. "Motion Image File Path 1: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") filePathStringBuffer1))) self commonStrings.SAVE)
  (self.logUtil:putF (.. "Motion Image File Path 2: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") filePathStringBuffer2))) self commonStrings.SAVE)
  (self.logUtil:putF (.. "Motion Image File Path 2: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") filePathStringBuffer3))) self commonStrings.SAVE)
  (var bufferedImageCacheables (java_new_array nil self.NUMBER_OF_IMAGES_pMotionRectanglesImageInputOutput))
  (var imageComparisonInfo (motionRectangles:getImageComparisonResult))
  (var originalBufferedImage (. (imageComparisonInfo:getBufferedImages) 1))
  (var bufferedImageInfo (BufferedImageInfoFactory.getInstance imageComparisonInfo.imageWidth imageComparisonInfo.imageHeight (originalBufferedImage:getType)))
  (var poolInterface (BufferedImagePoolSingleton.getInstance))
  (for [index 0 (- self.NUMBER_OF_IMAGES_pMotionRectanglesImageInputOutput 1)]
    (tset bufferedImageCacheables (+ index 1) (poolInterface:remove bufferedImageInfo)))
  (: (: (. bufferedImageCacheables 1) "getBufferedImage") "setData" (: (. (imageComparisonInfo:getBufferedImages) 2) "getData"))
  (if (> self.NUMBER_OF_IMAGES_pMotionRectanglesImageInputOutput 1)
    (do
      (: (: (. bufferedImageCacheables 2) "getBufferedImage") "setData" (: (. (imageComparisonInfo:getBufferedImages) 2) "getData"))))
  (var bufferedImageGraphicsArray nil)
  (set bufferedImageGraphicsArray (java_new_array nil self.NUMBER_OF_IMAGES_pMotionRectanglesImageInputOutput))
  (for [index 0 (- self.NUMBER_OF_IMAGES_pMotionRectanglesImageInputOutput 1)]
    (tset bufferedImageGraphicsArray (+ index 1) (: (: (. bufferedImageCacheables (+ index 1)) "getBufferedImage") "getGraphics")))
  (var rectangelList (motionRectangles:getVector))
  (var size (rectangelList:size))
  (for [index2 0 (- size 1)]
    (var motionRectangle (rectangelList:get index2))
    (var rectangle (motionRectangle:getRectangle))
    (for [index 0 (- self.NUMBER_OF_IMAGES_pMotionRectanglesImageInputOutput 1)]
      (: (. bufferedImageGraphicsArray (+ index 1)) "setColor" Color.ORANGE)
      (: (. bufferedImageGraphicsArray (+ index 1)) "drawRect" rectangle.x rectangle.y rectangle.width rectangle.height)))
  (var imagePersistanceUtil (ImagePersistanceUtil.getInstance))
  (if (> self.NUMBER_OF_IMAGES_pMotionRectanglesImageInputOutput 1)
    (do
      (imagePersistanceUtil:saveWithImageIO ((. (require "allbinary_java") "to_string") filePathStringBuffer1) (: (. bufferedImageCacheables 2) "getBufferedImage"))))
  (imagePersistanceUtil:saveWithImageIO ((. (require "allbinary_java") "to_string") filePathStringBuffer2) (: (. bufferedImageCacheables 1) "getBufferedImage"))
  (if (> self.NUMBER_OF_IMAGES_pMotionRectanglesImageInputOutput 2)
    (do
      (imagePersistanceUtil:saveWithImageIO ((. (require "allbinary_java") "to_string") filePathStringBuffer3) (: (. bufferedImageCacheables 3) "getBufferedImage")))))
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

