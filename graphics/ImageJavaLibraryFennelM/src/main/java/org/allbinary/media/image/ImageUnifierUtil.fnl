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
(var ImageUnifierUtil {})
(tset package.loaded "org.allbinary.media.image.ImageUnifierUtil" ImageUnifierUtil)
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
(var GraphicsEnvironment (java_lazy "java.awt.GraphicsEnvironment"))
(var GraphicsDevice (java_lazy "java.awt.GraphicsDevice"))
(var GraphicsConfiguration (java_lazy "java.awt.GraphicsConfiguration"))
(var Graphics2D (java_lazy "java.awt.Graphics2D"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var ImageUnifierProperties (java_lazy "org.allbinary.media.image.ImageUnifierProperties"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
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
(set ImageUnifierUtil.__index ImageUnifierUtil)
(set ImageUnifierUtil.className "ImageUnifierUtil")
(set ImageUnifierUtil.javaClassName "org.allbinary.media.image.ImageUnifierUtil")
(fn ImageUnifierUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.imageUtil (ImageUtil.getInstance)))
(fn ImageUnifierUtil.getInstance []
  ImageUnifierUtil.instance_f)
(fn ImageUnifierUtil._jinit [self]
  (ImageUnifierUtil._init_fields self)
  self)
(fn ImageUnifierUtil.new [...]
  (var self (setmetatable {} ImageUnifierUtil))
  (ImageUnifierUtil._jinit self ...)
  self)
(fn ImageUnifierUtil.getDefaultConfiguration [self]
  (var ge (GraphicsEnvironment.getLocalGraphicsEnvironment))
  (var gd (ge:getDefaultScreenDevice))
  (gd:getDefaultConfiguration))
(fn ImageUnifierUtil.getImage [self bufferedImageArray imageUnifierProperties]
  (var newBufferedImage (self.imageUtil:create (imageUnifierProperties:getWidth) (imageUnifierProperties:getHeight)))
  (var commonLabels (CommonLabels.getInstance))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Setting Image - ") ((. (require "allbinary_java") "to_string") commonLabels.WIDTH_LABEL))) ((. (require "allbinary_java") "to_string") (newBufferedImage:getWidth)))) ((. (require "allbinary_java") "to_string") commonLabels.HEIGHT_LABEL))) ((. (require "allbinary_java") "to_string") (newBufferedImage:getHeight))) self "getImage")
  (var g (newBufferedImage:createGraphics))
  (var columnIndex 0)
  (var rowIndex 0)
  (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
    (var x (* ((. (require "allbinary_java") "number_value") (: (imageUnifierProperties:getImageUnifierCell) "getWidth") "intValue") ((fn []
      (var value columnIndex)
      (set columnIndex (+ value 1))
      value))))
    (var y (* ((. (require "allbinary_java") "number_value") (: (imageUnifierProperties:getImageUnifierCell) "getHeight") "intValue") rowIndex))
    (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Adding Image: ") ((. (require "allbinary_java") "to_string") index))) ((. (require "allbinary_java") "to_string") " x: "))) ((. (require "allbinary_java") "to_string") x))) ((. (require "allbinary_java") "to_string") " y: "))) ((. (require "allbinary_java") "to_string") y)) self "getImage")
    (g:drawImage (. bufferedImageArray (+ index 1)) x y ((. (require "allbinary_java") "number_value") (: (imageUnifierProperties:getImageUnifierCell) "getWidth") "intValue") ((. (require "allbinary_java") "number_value") (: (imageUnifierProperties:getImageUnifierCell) "getHeight") "intValue") nil)
    (var totalColumnsMinusOne (- ((. (require "allbinary_java") "number_value") (imageUnifierProperties:getColumns) "intValue") 1))
    (if (> columnIndex totalColumnsMinusOne)
      (do
        (set rowIndex (+ rowIndex 1))
        (set columnIndex 0))))
  (g:dispose)
  newBufferedImage)
(set ImageUnifierUtil.instance_f (ImageUnifierUtil.new))
ImageUnifierUtil

