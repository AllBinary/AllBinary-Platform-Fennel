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
(var ImageProcessorInput {})
(tset package.loaded "org.allbinary.media.image.ImageProcessorInput" ImageProcessorInput)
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
(var File (java_lazy "java.io.File"))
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
(set ImageProcessorInput.__index ImageProcessorInput)
(set ImageProcessorInput.className "ImageProcessorInput")
(set ImageProcessorInput.javaClassName "org.allbinary.media.image.ImageProcessorInput")
(fn ImageProcessorInput._init_fields [self]
  (if (= self.bufferedImageArray nil)
    (do
      (set self.bufferedImageArray nil)))
  (if (= self.files nil)
    (do
      (set self.files nil))))
(fn ImageProcessorInput._jinit [self files bufferedImageArray]
  (ImageProcessorInput._init_fields self)
  (set self.bufferedImageArray bufferedImageArray)
  (set self.files files)
  self)
(fn ImageProcessorInput.new [...]
  (var self (setmetatable {} ImageProcessorInput))
  (ImageProcessorInput._jinit self ...)
  self)
(fn ImageProcessorInput.getBufferedImageArray [self]
  self.bufferedImageArray)
(fn ImageProcessorInput.getFiles [self]
  self.files)
ImageProcessorInput

