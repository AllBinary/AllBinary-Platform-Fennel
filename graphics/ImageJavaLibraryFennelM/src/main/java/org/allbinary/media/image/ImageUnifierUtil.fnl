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
(var GraphicsEnvironment (java_lazy "java.awt.GraphicsEnvironment"))
(var GraphicsDevice (java_lazy "java.awt.GraphicsDevice"))
(var GraphicsConfiguration (java_lazy "java.awt.GraphicsConfiguration"))
(var Graphics2D (java_lazy "java.awt.Graphics2D"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var ImageUnifierProperties (java_lazy "org.allbinary.media.image.ImageUnifierProperties"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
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
(set ImageUnifierUtil.__index ImageUnifierUtil)
(set ImageUnifierUtil.className "ImageUnifierUtil")
(set ImageUnifierUtil.javaClassName "org.allbinary.media.image.ImageUnifierUtil")
(fn ImageUnifierUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.imageUtil_pImageUnifierUtil (ImageUtil.getInstance)))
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
  (var newBufferedImage (self.imageUtil_pImageUnifierUtil:create (imageUnifierProperties:getWidth) (imageUnifierProperties:getHeight)))
  (var commonLabels (CommonLabels.getInstance))
  (self.logUtil:putF (.. "Setting Image - " (.. ((. (require "allbinary_java") "to_string") commonLabels.WIDTH_LABEL) (.. ((. (require "allbinary_java") "to_string") (newBufferedImage:getWidth)) (.. ((. (require "allbinary_java") "to_string") commonLabels.HEIGHT_LABEL) ((. (require "allbinary_java") "to_string") (newBufferedImage:getHeight)))))) self "getImage")
  (var g (newBufferedImage:createGraphics))
  (var columnIndex 0)
  (var rowIndex 0)
  (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
    (var x (- (band (+ (* ((. (require "allbinary_java") "number_value") (: (imageUnifierProperties:getImageUnifierCell) "getWidth") "intValue") ((fn []
      (var java_v columnIndex)
      (set columnIndex (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (var y (- (band (+ (* ((. (require "allbinary_java") "number_value") (: (imageUnifierProperties:getImageUnifierCell) "getHeight") "intValue") rowIndex) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (self.logUtil:putF (.. "Adding Image: " (.. ((. (require "allbinary_java") "to_string") index) (.. " x: " (.. ((. (require "allbinary_java") "to_string") x) (.. " y: " ((. (require "allbinary_java") "to_string") y)))))) self "getImage")
    (g:drawImage (. bufferedImageArray (+ index 1)) x y ((. (require "allbinary_java") "number_value") (: (imageUnifierProperties:getImageUnifierCell) "getWidth") "intValue") ((. (require "allbinary_java") "number_value") (: (imageUnifierProperties:getImageUnifierCell) "getHeight") "intValue") nil)
    (var totalColumnsMinusOne (- (band (+ (- ((. (require "allbinary_java") "number_value") (imageUnifierProperties:getColumns) "intValue") 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (if (> columnIndex totalColumnsMinusOne)
      (do
        (set rowIndex (- (band (+ (+ rowIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (set columnIndex 0))))
  (g:dispose)
  newBufferedImage)
(set ImageUnifierUtil.instance_f (ImageUnifierUtil.new))
ImageUnifierUtil

