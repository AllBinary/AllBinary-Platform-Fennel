;; Generated Code Do Not Modify
;; package org.allbinary.logic.visual.media
(var MediaUtil {})
(tset package.loaded "org.allbinary.logic.visual.media.MediaUtil" MediaUtil)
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
(var RenderedImage (java_lazy "java.awt.image.RenderedImage"))
(var HashMap (java_lazy "java.util.HashMap"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var ImageIOUtil (java_lazy "org.allbinary.logic.visual.media.ImageIOUtil"))
(var MediaData (java_lazy "org.allbinary.logic.visual.media.MediaData"))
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
(set MediaUtil.__index MediaUtil)
(set MediaUtil.className "MediaUtil")
(set MediaUtil.javaClassName "org.allbinary.logic.visual.media.MediaUtil")
(fn MediaUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn MediaUtil.getInstance []
  MediaUtil.instance_f)
(fn MediaUtil._jinit [self]
  (MediaUtil._init_fields self)
  self)
(fn MediaUtil.new [...]
  (var self (setmetatable {} MediaUtil))
  (MediaUtil._jinit self ...)
  self)
(fn MediaUtil.saveImageFile [self originalImageFile newImageFileName category mediaData newWidth newHeight]
  (if (or (rawequal originalImageFile nil) (not (pick-values 1 (originalImageFile:isFile))))
    (do
      (error ((. (require "java.lang.Exception") "new") "Original Image File Does Not Exist.") 0)))
  (var bufferedImage (ImageIOUtil.read originalImageFile))
  (if (rawequal bufferedImage nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "Unable to find ImageReader for this file.") 0)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var hashMap (self:getImageBufferPropertyHashMap bufferedImage))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Image Properties: ") ((. (require "allbinary_java") "to_string") (tostring hashMap))) self "saveImageFile()")))
  (var imageFile (AbFile.createAbFile (.. ((. (require "allbinary_java") "to_string") category) ((. (require "allbinary_java") "to_string") newImageFileName))))
  (imageFile:createNewFile)
  (var imageUtil (ImageUtil.getInstance))
  (var newBufferedImage (imageUtil:createBufferedImageForSave bufferedImage newWidth newHeight))
  (var isWritten (ImageIOUtil.write newBufferedImage (mediaData:getName) imageFile))
  (if (not isWritten)
    (do
      (error ((. (require "java.lang.Exception") "new") "Unable to write.") 0)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var commonLabels (CommonLabels.getInstance))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Get Path: ")
      (stringBuffer:append (originalImageFile:getPath))
      (stringBuffer:append "\nNewImageFileName: ")
      (stringBuffer:append newImageFileName)
      (stringBuffer:append "\nCategory: ")
      (stringBuffer:append category)
      (stringBuffer:append "\nSave File Type: ")
      (stringBuffer:append (mediaData:getName))
      (: (stringBuffer:append "\nNew") "append" commonLabels.WIDTH_LABEL)
      (stringBuffer:appendint newWidth)
      (: (stringBuffer:append "\nNew") "append" commonLabels.HEIGHT_LABEL)
      (stringBuffer:appendint newHeight)
      (stringBuffer:append "\nFile Length: ")
      (stringBuffer:appendlong (: originalImageFile "length"))
      (stringBuffer:append "\nNew File Length: ")
      (stringBuffer:appendlong (: imageFile "length"))
      (self.logUtil:putF (tostring stringBuffer) self "saveImageFile()"))))
(fn MediaUtil.getImageBufferPropertyHashMap [bufferedImage]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (var propertyStringArray (bufferedImage:getPropertyNames))
  (if (not (rawequal propertyStringArray nil))
    (do
      (for [index 0 (- (or propertyStringArray.n (length propertyStringArray)) 1)]
        (var propertyObject (bufferedImage:getProperty (. propertyStringArray (+ index 1))))
        (hashMap:put (. propertyStringArray (+ index 1)) (tostring propertyObject)))))
  hashMap)
(set MediaUtil.instance_f (MediaUtil.new))
MediaUtil

