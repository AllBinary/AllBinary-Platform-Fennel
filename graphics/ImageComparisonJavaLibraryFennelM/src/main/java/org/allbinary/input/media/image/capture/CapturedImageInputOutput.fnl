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
;; package org.allbinary.input.media.image.capture
(var CapturedImageInputOutput {})
(tset package.loaded "org.allbinary.input.media.image.capture.CapturedImageInputOutput" CapturedImageInputOutput)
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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var ImageOutputData (java_lazy "org.allbinary.input.automation.ImageOutputData"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LongUtil (java_lazy "org.allbinary.logic.java.number.LongUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AutomaticCacheInterface (java_lazy "org.allbinary.logic.util.cache.AutomaticCacheInterface"))
(var MediaDataFactory (java_lazy "org.allbinary.logic.visual.media.MediaDataFactory"))
(var ImagePersistanceUtil (java_lazy "org.allbinary.media.image.ImagePersistanceUtil"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
(var BufferedImageFrameCacheable (java_lazy "org.allbinary.media.image.cache.BufferedImageFrameCacheable"))
(var ImageIOInterface (java_lazy "org.allbinary.media.image.io.ImageIOInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var CapturedBufferedImagesCacheSingleton (java_lazy "org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(set CapturedImageInputOutput.__index CapturedImageInputOutput)
(set CapturedImageInputOutput.className "CapturedImageInputOutput")
(set CapturedImageInputOutput.javaClassName "org.allbinary.input.media.image.capture.CapturedImageInputOutput")
(set CapturedImageInputOutput.java_implements " ImageIOInterface ")
(do
  (set CapturedImageInputOutput.java_interfaces (fn []
      [ImageIOInterface])))
(fn CapturedImageInputOutput._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn CapturedImageInputOutput._jinit [self]
  (CapturedImageInputOutput._init_fields self)
  self)
(fn CapturedImageInputOutput.new []
  (CapturedImageInputOutput._jinit (setmetatable {} CapturedImageInputOutput)))
(fn CapturedImageInputOutput.save_j1 [self frame]
  (var commonStrings (CommonStrings.getInstance))
  (var capturedBufferedImageCacheable (pick-values 1 (: (pick-values 1 (CapturedBufferedImagesCacheSingleton.getInstance)) "get" frame)))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Saving: ") ((. (require "allbinary_java") "to_string") (tostring capturedBufferedImageCacheable))) self commonStrings.SAVE)
  (self:save (capturedBufferedImageCacheable:getBufferedImage) frame)
  (values))
(fn CapturedImageInputOutput.save_j2 [self bufferedImage frame]
  (var commonStrings (CommonStrings.getInstance))
  (var imageUtil (ImageUtil.getInstance))
  (var filePathStringBuffer (StringMaker.new))
  (filePathStringBuffer:append ImageOutputData.SAVE_PATH)
  (filePathStringBuffer:append (LongUtil.fillIn (tostring frame)))
  (filePathStringBuffer:append (: (. (MediaDataFactory.getInstance) "JPG") "getExtension"))
  (var filePath (tostring filePathStringBuffer))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Image File Path: ") ((. (require "allbinary_java") "to_string") filePath))) ((. (require "allbinary_java") "to_string") (imageUtil:toString bufferedImage))) self commonStrings.SAVE)
  (var imagePersistanceUtil (ImagePersistanceUtil.getInstance))
  (imagePersistanceUtil:saveWithImageIO filePath bufferedImage)
  (values))
(fn CapturedImageInputOutput.save [self ...]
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
(set CapturedImageInputOutput.save__jdispatcher CapturedImageInputOutput.save)
CapturedImageInputOutput

