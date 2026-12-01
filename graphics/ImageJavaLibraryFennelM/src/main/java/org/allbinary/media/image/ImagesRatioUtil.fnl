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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImagesRatioUtil {})
(tset package.loaded "org.allbinary.media.image.ImagesRatioUtil" ImagesRatioUtil)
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
(var Point (java_lazy "java.awt.Point"))
(var Graphics2D (java_lazy "java.awt.Graphics2D"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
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
(set ImagesRatioUtil.__index ImagesRatioUtil)
(set ImagesRatioUtil.className "ImagesRatioUtil")
(set ImagesRatioUtil.javaClassName "org.allbinary.media.image.ImagesRatioUtil")
(fn ImagesRatioUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.imageUtil (ImageUtil.getInstance)))
(fn ImagesRatioUtil.getInstance []
  ImagesRatioUtil.instance_f)
(fn ImagesRatioUtil._jinit [self]
  (ImagesRatioUtil._init_fields self)
  self)
(fn ImagesRatioUtil.new [...]
  (var self (setmetatable {} ImagesRatioUtil))
  (ImagesRatioUtil._jinit self ...)
  self)
(fn ImagesRatioUtil.isEqual [self bufferedImageArray totalImages]
  (var jf_ret_21 false)
  (var jf_val_21 nil)
  (var end_ totalImages)
  (if (< (or bufferedImageArray.n (length bufferedImageArray)) totalImages)
    (do
      (set end_ (or bufferedImageArray.n (length bufferedImageArray)))))
  (var ratio (/ (+ (: (. bufferedImageArray 1) "getWidth") 0.0) (: (. bufferedImageArray 1) "getHeight")))
  (for [index 1 (- end_ 1) &until jf_ret_21]
    (if (not (rawequal ratio (/ (+ (: (. bufferedImageArray (+ index 1)) "getWidth") 0.0) (: (. bufferedImageArray (+ index 1)) "getHeight"))))
      (do
        (set jf_ret_21 true) (set jf_val_21 false))))
  (if jf_ret_21 jf_val_21
    (do
    true)))
(fn ImagesRatioUtil.getAverage [self bufferedImageArray totalImages]
  (var ratio 0.0)
  (var end_ totalImages)
  (if (< (or bufferedImageArray.n (length bufferedImageArray)) totalImages)
    (do
      (set end_ (or bufferedImageArray.n (length bufferedImageArray)))))
  (for [index 0 (- end_ 1)]
    (set ratio (+ ratio (/ (+ (: (. bufferedImageArray (+ index 1)) "getWidth") 0.0) (: (. bufferedImageArray (+ index 1)) "getHeight")))))
  (/ ratio (+ end_ 0.0)))
(fn ImagesRatioUtil.fudge_j2 [self bufferedImage ratio]
  (var imageRatio (/ (+ (bufferedImage:getWidth) 0.0) (bufferedImage:getHeight)))
  (var point (Point.new))
  (var newHeight (bufferedImage:getHeight))
  (var newWidth (bufferedImage:getWidth))
  (if (> ratio imageRatio)
    (do
      (set newWidth (java_int (* (+ (bufferedImage:getHeight) 0.0) ratio)))
      (set point.x (/ (- newWidth (bufferedImage:getWidth)) 2)))
    (do
      (set newHeight (java_int (/ (+ (bufferedImage:getWidth) 0.0) ratio)))
      (set point.y (/ (- newHeight (bufferedImage:getHeight)) 2))))
  (var commonLabels (CommonLabels.getInstance))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (+ commonLabels.WIDTH_LABEL (bufferedImage:getWidth))) ((. (require "allbinary_java") "to_string") " newWidth: "))) ((. (require "allbinary_java") "to_string") newWidth))) ((. (require "allbinary_java") "to_string") commonLabels.HEIGHT_LABEL))) ((. (require "allbinary_java") "to_string") (bufferedImage:getHeight)))) ((. (require "allbinary_java") "to_string") " newHeight: "))) ((. (require "allbinary_java") "to_string") newHeight))) ((. (require "allbinary_java") "to_string") " needed ratio: "))) ((. (require "allbinary_java") "to_string") (/ (+ newWidth 0.0) (+ newHeight 0.0)))) self "fudge")
  (var newBufferedImage (self.imageUtil:create newWidth newHeight))
  (var g (newBufferedImage:createGraphics))
  (if (> point.x 0)
    (do
      (var firstColumnBufferedImage (bufferedImage:getSubimage 0 0 1 (bufferedImage:getHeight)))
      (var lastColumnBufferedImage (bufferedImage:getSubimage (- (bufferedImage:getWidth) 1) 0 1 (bufferedImage:getHeight)))
      (self.logUtil:putF "Draw some columns to fill in gap" self "fudge")
      (for [index 0 (- point.x 1)]
        (g:drawImage firstColumnBufferedImage index 0 nil)
        (g:drawImage lastColumnBufferedImage (- newWidth index) 0 nil))))
  (if (> point.y 0)
    (do
      (var firstRowBufferedImage (bufferedImage:getSubimage 0 0 (bufferedImage:getWidth) 1))
      (var lastRowBufferedImage (bufferedImage:getSubimage 0 (- (bufferedImage:getHeight) 1) (bufferedImage:getWidth) 1))
      (self.logUtil:putF "Draw some rows to fill in gap" self "fudge")
      (for [index 0 (- point.y 1)]
        (g:drawImage firstRowBufferedImage 0 index nil)
        (g:drawImage lastRowBufferedImage 0 (- newHeight index) nil))))
  (g:drawImage bufferedImage point.x point.y (bufferedImage:getWidth) (bufferedImage:getHeight) nil)
  newBufferedImage)
(fn ImagesRatioUtil.fudge_j3 [self bufferedImageArray totalImages ratio]
  (var end_ totalImages)
  (if (< (or bufferedImageArray.n (length bufferedImageArray)) totalImages)
    (do
      (set end_ (or bufferedImageArray.n (length bufferedImageArray)))))
  (var fudgedBufferedImageArray (java_new_array nil end_))
  (for [index 0 (- end_ 1)]
    (tset fudgedBufferedImageArray (+ index 1) (self:fudge (. bufferedImageArray (+ index 1)) ratio)))
  fudgedBufferedImageArray)
(fn ImagesRatioUtil.fudge [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:fudge_j2 ...))
    (do
      (if (= count 3)
        (do
          (self:fudge_j3 ...))
        (do
          (error (.. "No method fudge takes " (.. count " arguments")))
          (values))))))
(set ImagesRatioUtil.fudge__jdispatcher ImagesRatioUtil.fudge)
(set ImagesRatioUtil.instance_f (ImagesRatioUtil.new))
ImagesRatioUtil

