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
;; package org.allbinary.logic.communication.http.file.upload.media
(var UploadMediaSingleton {})
(tset package.loaded "org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton" UploadMediaSingleton)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var Set (java_lazy "java.util.Set"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var MediaData (java_lazy "org.allbinary.logic.visual.media.MediaData"))
(var MediaIOUtil (java_lazy "org.allbinary.logic.visual.media.MediaIOUtil"))
(var MediaTypeData (java_lazy "org.allbinary.logic.visual.media.MediaTypeData"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set UploadMediaSingleton.__index UploadMediaSingleton)
(set UploadMediaSingleton.className "UploadMediaSingleton")
(set UploadMediaSingleton.javaClassName "org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton")
(fn UploadMediaSingleton._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.readerFileTypesHashMap nil)
    (do
      (set self.readerFileTypesHashMap nil)))
  (if (= self.writerFileTypesHashMap nil)
    (do
      (set self.writerFileTypesHashMap nil))))
(fn UploadMediaSingleton._jinit [self]
  (UploadMediaSingleton._init_fields self)
  (set self.readerFileTypesHashMap (: (StdUtil.getInstance) "createHashMap"))
  (set self.writerFileTypesHashMap (: (StdUtil.getInstance) "createHashMap"))
  (var hashMap (MediaData.toHashMap))
  (var set_jf (hashMap:keySet))
  (var mediaDataNameArray (set_jf:toArray))
  (var size (or mediaDataNameArray.n (length mediaDataNameArray)))
  (for [index 0 (- size 1)]
    (var mediaDataName (. mediaDataNameArray (+ index 1)))
    (var mediaData (hashMap:get mediaDataName))
    (self.readerFileTypesHashMap:put (mediaData:getName) (mediaData:getType)))
  (var mediaIOUtil (MediaIOUtil.getInstance))
  (var RESIZABLE_MEDIA (. (MediaTypeData.getInstance) "RESIZABLE_MEDIA"))
  (var readerFileTypes (mediaIOUtil:getReaderFormatNames))
  (for [index 0 (- (or readerFileTypes.n (length readerFileTypes)) 1)]
    (self.readerFileTypesHashMap:put (. readerFileTypes (+ index 1)) RESIZABLE_MEDIA))
  (var writerFileTypes (mediaIOUtil:getWriterFormatNames))
  (for [index 0 (- (or writerFileTypes.n (length writerFileTypes)) 1)]
    (self.writerFileTypesHashMap:put (. writerFileTypes (+ index 1)) RESIZABLE_MEDIA))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Supported Media Readers: ")
      (stringBuffer:append (tostring self.readerFileTypesHashMap))
      (stringBuffer:append " Writers: ")
      (stringBuffer:append (tostring self.writerFileTypesHashMap))
      (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.CONSTRUCTOR)))
  self)
(fn UploadMediaSingleton.new [...]
  (var self (setmetatable {} UploadMediaSingleton))
  (UploadMediaSingleton._jinit self ...)
  self)
(fn UploadMediaSingleton.getInstance []
  (if (rawequal UploadMediaSingleton.uploadMedia nil)
    (do
      (set UploadMediaSingleton.uploadMedia (UploadMediaSingleton.new))))
  UploadMediaSingleton.uploadMedia)
(fn UploadMediaSingleton.isReaderSupported [self mediaFileType]
  (self.readerFileTypesHashMap:containsKey mediaFileType))
(fn UploadMediaSingleton.isWriterSupported [self mediaFileType]
  (self.readerFileTypesHashMap:containsKey mediaFileType))
(fn UploadMediaSingleton.isSupported [self mediaFileType]
  (and (self:isReaderSupported mediaFileType) (self:isWriterSupported mediaFileType)))
(fn UploadMediaSingleton.isMedia_j2 [self mediaFileType aMediaType]
  (and (self:isReaderMedia mediaFileType aMediaType) (self:isWriterMedia mediaFileType aMediaType)))
(fn UploadMediaSingleton.isReaderMedia [self mediaFileType aMediaType]
  (self:isMedia mediaFileType aMediaType self.readerFileTypesHashMap))
(fn UploadMediaSingleton.isWriterMedia [self mediaFileType aMediaType]
  (self:isMedia mediaFileType aMediaType self.writerFileTypesHashMap))
(fn UploadMediaSingleton.isMedia_j3 [self mediaFileType aMediaType hashMap]
  (if (hashMap:containsKey mediaFileType)
    (do
      (var mediaType (hashMap:get mediaFileType))
      (if (rawequal (or (or (and (< mediaType aMediaType) (- 1)) (and (> mediaType aMediaType) 1)) 0) 0)
        (do
          true)
        (do
          false)))
    (do
      false)))
(fn UploadMediaSingleton.isMedia [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:isMedia_j2 ...))
    (do
      (if (= count 3)
        (do
          (self:isMedia_j3 ...))
        (do
          (error (.. "No method isMedia takes " (.. count " arguments")))
          (values))))))
(set UploadMediaSingleton.isMedia__jdispatcher UploadMediaSingleton.isMedia)
(set UploadMediaSingleton.uploadMedia nil)
UploadMediaSingleton

