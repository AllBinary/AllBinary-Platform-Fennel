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
;; package views.admin.inventory
(var InventoryUploadMediaUtil {})
(tset package.loaded "views.admin.inventory.InventoryUploadMediaUtil" InventoryUploadMediaUtil)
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
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var ItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var UploadMediaSingleton (java_lazy "org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileUtil (java_lazy "org.allbinary.logic.io.file.FileUtil"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var MediaData (java_lazy "org.allbinary.logic.visual.media.MediaData"))
(var MediaTypeData (java_lazy "org.allbinary.logic.visual.media.MediaTypeData"))
(var MediaUtil (java_lazy "org.allbinary.logic.visual.media.MediaUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set InventoryUploadMediaUtil.__index InventoryUploadMediaUtil)
(set InventoryUploadMediaUtil.className "InventoryUploadMediaUtil")
(set InventoryUploadMediaUtil.javaClassName "views.admin.inventory.InventoryUploadMediaUtil")
(fn InventoryUploadMediaUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.mediaUtil (MediaUtil.getInstance))
  (set self.LARGEWIDTH 1024)
  (set self.LARGEHEIGHT 1024)
  (set self.MEDIUMWIDTH 256)
  (set self.MEDIUMHEIGHT 256)
  (set self.SMALLWIDTH 128)
  (set self.SMALLHEIGHT 128)
  (set self.SMALL "Small")
  (set self.MEDIUM "Medium")
  (set self.LARGE "Large")
  (if (= self.storeFrontInterface nil)
    (do
      (set self.storeFrontInterface nil)))
  (if (= self.itemInterface nil)
    (do
      (set self.itemInterface nil))))
(fn InventoryUploadMediaUtil._jinit [self storeFrontInterface itemInterface]
  (InventoryUploadMediaUtil._init_fields self)
  (set self.storeFrontInterface storeFrontInterface)
  (set self.itemInterface itemInterface)
  self)
(fn InventoryUploadMediaUtil.new [...]
  (var self (setmetatable {} InventoryUploadMediaUtil))
  (InventoryUploadMediaUtil._jinit self ...)
  self)
(fn InventoryUploadMediaUtil.saveFiles [self byteArray fileName mediaData]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Start FileName: ") ((. (require "allbinary_java") "to_string") fileName)) self "saveFiles()")))
  (if (: (StringValidationUtil.getInstance) "isEmpty" fileName)
    (do
      (error ((. (require "java.lang.Exception") "new") "Image File Name Was Null") 0)))
  (var fileUtil (FileUtil.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (URLGLOBALS.getWebappPath))
  (stringBuffer:append (self.storeFrontInterface:getCurrentHostNamePath))
  (stringBuffer:append (self.itemInterface:getCategory))
  (var fullPath (tostring stringBuffer))
  (var imageDirectoryFile (AbFile.createAbFile fullPath))
  (if (not (pick-values 1 (imageDirectoryFile:isDirectory)))
    (do
      (error ((. (require "java.lang.Exception") "new") "Unable to save file to non existant directory") 0)))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append fullPath)
  (stringBuffer:append fileName)
  (stringBuffer:append (. (AbPathData.getInstance) "EXTENSION_SEP"))
  (stringBuffer:append (mediaData:getName))
  (var originalImageFile (AbFile.createAbFile (tostring stringBuffer)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Saving Original Image: ") ((. (require "allbinary_java") "to_string") originalImageFile)) self "saveFiles()")))
  (originalImageFile:createNewFile)
  (fileUtil:write (ByteArrayInputStream.new byteArray) originalImageFile)
  (var uploadMedia (UploadMediaSingleton.getInstance))
  (var isMediaSupported (or (uploadMedia:isWriterSupported (mediaData:getName)) (uploadMedia:isReaderSupported (mediaData:getName))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append "Is Image Type: ")
      (stringBuffer:append (mediaData:getName))
      (stringBuffer:append " supported: ")
      (stringBuffer:appendboolean isMediaSupported)
      (self.logUtil:putF (tostring stringBuffer) self "saveFiles()")))
  (var defaultMediaData (MediaData.getDefault))
  (self:setFileNames fileName)
  (if isMediaSupported
    (do
      (var isMediaResizable (uploadMedia:isWriterMedia (mediaData:getName) (. (MediaTypeData.getInstance) "RESIZABLE_MEDIA")))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
        (do
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append "Is ")
          (stringBuffer:append (tostring mediaData))
          (stringBuffer:append " Image Resize Supported:")
          (stringBuffer:appendboolean (uploadMedia:isSupported (mediaData:getName)))
          (stringBuffer:append " WriterMedia: ")
          (stringBuffer:appendboolean isMediaResizable)
          (self.logUtil:putF (tostring stringBuffer) self "saveFiles()")))
      (if isMediaResizable
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Saving Small Image: ") ((. (require "allbinary_java") "to_string") (self.itemInterface:getSmallImage))) self "saveFiles()")))
          (self.mediaUtil:saveImageFile originalImageFile (self.itemInterface:getSmallImage) fullPath mediaData self.SMALLWIDTH self.SMALLHEIGHT)
          (self.mediaUtil:saveImageFile originalImageFile (self.itemInterface:getMediumImage) fullPath mediaData self.MEDIUMWIDTH self.MEDIUMHEIGHT)
          (self.mediaUtil:saveImageFile originalImageFile (self.itemInterface:getLargeImage) fullPath mediaData self.LARGEWIDTH self.LARGEHEIGHT))
        (do
          (var isConvertable (mediaData:isConvertableTo defaultMediaData))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
            (do
              (stringBuffer:delete 0 (: stringBuffer "length"))
              (stringBuffer:append "Converting: ")
              (stringBuffer:append (defaultMediaData:getName))
              (stringBuffer:append " into ")
              (stringBuffer:append (mediaData:getName))
              (stringBuffer:append " if Convertable is it: ")
              (stringBuffer:appendboolean isConvertable)
              (self.logUtil:putF (tostring stringBuffer) self "saveFiles()")))
          (if isConvertable
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
                (do
                  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Saving Small Image: ") ((. (require "allbinary_java") "to_string") (self.itemInterface:getSmallImage))) self "saveFiles()")))
              (self.mediaUtil:saveImageFile originalImageFile (self.itemInterface:getSmallImage) fullPath defaultMediaData self.SMALLWIDTH self.SMALLHEIGHT)
              (self.mediaUtil:saveImageFile originalImageFile (self.itemInterface:getMediumImage) fullPath defaultMediaData self.MEDIUMWIDTH self.MEDIUMHEIGHT)
              (self.mediaUtil:saveImageFile originalImageFile (self.itemInterface:getLargeImage) fullPath defaultMediaData self.LARGEWIDTH self.LARGEHEIGHT))
            (do
              (var smallImageFile (AbFile.createAbFile (self.itemInterface:getSmallImage)))
              (smallImageFile:createNewFile)
              (fileUtil:write (ByteArrayInputStream.new byteArray) smallImageFile)
              (var mediumImageFile (AbFile.createAbFile (self.itemInterface:getMediumImage)))
              (smallImageFile:createNewFile)
              (fileUtil:write (ByteArrayInputStream.new byteArray) mediumImageFile)
              (var largeImageFile (AbFile.createAbFile (self.itemInterface:getSmallImage)))
              (largeImageFile:createNewFile)
              (fileUtil:write (ByteArrayInputStream.new byteArray) largeImageFile)))))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF commonStrings.END self "saveFiles()")))
  self.itemInterface)
(fn InventoryUploadMediaUtil.setFileNames [self fileName]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (self.itemInterface:getId))
  (stringBuffer:append (. (AbPathData.getInstance) "EXTENSION_SEP"))
  (stringBuffer:append (: (MediaData.getDefault) "getName"))
  (var END (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append fileName)
  (stringBuffer:append self.SMALL)
  (stringBuffer:append END)
  (var newImageFileName (tostring stringBuffer))
  (self.itemInterface:setSmallImage newImageFileName)
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append fileName)
  (stringBuffer:append self.MEDIUM)
  (stringBuffer:append END)
  (set newImageFileName (tostring stringBuffer))
  (self.itemInterface:setMediumImage newImageFileName)
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append fileName)
  (stringBuffer:append self.LARGE)
  (stringBuffer:append END)
  (set newImageFileName (tostring stringBuffer))
  (self.itemInterface:setLargeImage newImageFileName)
  (values))
InventoryUploadMediaUtil

