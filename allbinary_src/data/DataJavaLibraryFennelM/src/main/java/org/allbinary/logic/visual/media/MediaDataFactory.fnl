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
;; package org.allbinary.logic.visual.media
(var MediaDataFactory {})
(tset package.loaded "org.allbinary.logic.visual.media.MediaDataFactory" MediaDataFactory)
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
(var MediaData (java_lazy "org.allbinary.logic.visual.media.MediaData"))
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
(set MediaDataFactory.__index MediaDataFactory)
(set MediaDataFactory.className "MediaDataFactory")
(set MediaDataFactory.javaClassName "org.allbinary.logic.visual.media.MediaDataFactory")
(fn MediaDataFactory._init_fields [self]
  (set self.AVI (MediaData.new "avi"))
  (set self.BMP (MediaData.new "bmp"))
  (set self.CEL (MediaData.new "cel"))
  (set self.FITS (MediaData.new "fits"))
  (set self.FLI (MediaData.new "fli"))
  (set self.GBR (MediaData.new "gbr"))
  (set self.GIF (MediaData.new "gif"))
  (set self.GIH (MediaData.new "gih"))
  (set self.JPG (MediaData.new "jpg"))
  (set self.PIX (MediaData.new "pix"))
  (set self.PNG (MediaData.new "png"))
  (set self.PNM (MediaData.new "pnm"))
  (set self.PSD (MediaData.new "psd"))
  (set self.PSP (MediaData.new "psp"))
  (set self.PS (MediaData.new "ps"))
  (set self.SGI (MediaData.new "SGI"))
  (set self.SWF (MediaData.new "swf"))
  (set self.TGA (MediaData.new "tga"))
  (set self.TIFF (MediaData.new "tiff"))
  (set self.WMF (MediaData.new "wmf")))
(fn MediaDataFactory._jinit [self]
  (MediaDataFactory._init_fields self)
  self)
(fn MediaDataFactory.new []
  (MediaDataFactory._jinit (setmetatable {} MediaDataFactory)))
(fn MediaDataFactory.getInstance []
  MediaDataFactory.instance_f)
(set MediaDataFactory.instance_f (MediaDataFactory.new))
MediaDataFactory

