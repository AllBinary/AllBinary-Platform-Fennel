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
(var ImageUtil {})
(tset package.loaded "org.allbinary.media.image.ImageUtil" ImageUtil)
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
(var SWT (java_lazy "org.eclipse.swt.SWT"))
(var Canvas (java_lazy "org.eclipse.swt.widgets.Canvas"))
(var Composite (java_lazy "org.eclipse.swt.widgets.Composite"))
(var GC (java_lazy "org.eclipse.swt.graphics.GC"))
(var ImageData (java_lazy "org.eclipse.swt.graphics.ImageData"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var PaintEvent (java_lazy "org.eclipse.swt.events.PaintEvent"))
(var PaintListener (java_lazy "org.eclipse.swt.events.PaintListener"))
(var Transform (java_lazy "org.eclipse.swt.graphics.Transform"))
(var Display (java_lazy "org.eclipse.swt.widgets.Display"))
(var BareMain (java_lazy "org.microemu.app.BareMain"))
(var Image (java_lazy "org.eclipse.swt.graphics.Image"))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_17 false)
        (var jf_val_17 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_18 false)
                (while (and (not (or jf_brk_18 jf_ret_17)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_17 true) (set jf_val_17 false)))
                      (when (not jf_ret_17)
                        (set jf_brk_18 true))))
                  (when (not (or jf_brk_18 jf_ret_17))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_17 jf_val_17
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set ImageUtil.__index ImageUtil)
(set ImageUtil.className "ImageUtil")
(set ImageUtil.javaClassName "org.allbinary.media.image.ImageUtil")
(fn ImageUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pImageUtil (CommonStrings.getInstance))
  (set self.commonSeps_pImageUtil (CommonSeps.getInstance))
  (set self.IIOIMAGE_POOL_NAME_pImageUtil "IIOIMAGE_POOL_NAME")
  (set self.CREATE_BUFFERED_IMAGE_pImageUtil "createBufferedImage"))
(fn ImageUtil.getInstance []
  ImageUtil.instance_f)
(fn ImageUtil._jinit [self]
  (ImageUtil._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings_pImageUtil.START self self.commonStrings_pImageUtil.CONSTRUCTOR)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageUtil.EXCEPTION self self.commonStrings_pImageUtil.CONSTRUCTOR e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn ImageUtil.new [...]
  (var self (setmetatable {} ImageUtil))
  (ImageUtil._jinit self ...)
  self)
(fn ImageUtil.create [self width height]
  (var display (BareMain.shell:getDisplay))
  (Image.new display width height))
(fn ImageUtil.createBufferedImage [self bufferedImageArray percent scale]
  (var size (or bufferedImageArray.n (length bufferedImageArray)))
  (var scaledBufferedImageArray (java_new_array nil size))
  (var bufferedImage nil)
  (var imageData nil)
  (for [index 0 (- size 1)]
    (set bufferedImage (. bufferedImageArray (+ index 1)))
    (set imageData (bufferedImage:getImageData))
    (var newWidth (pick-values 1 (java_idiv (- (band (+ (* imageData.width percent) 0x80000000) 0xFFFFFFFF) 0x80000000) 100)))
    (var newHeight (pick-values 1 (java_idiv (- (band (+ (* imageData.height percent) 0x80000000) 0xFFFFFFFF) 0x80000000) 100)))
    (tset scaledBufferedImageArray (+ index 1) (self:createBufferedImage5 bufferedImage newWidth newHeight scale)))
  scaledBufferedImageArray)
(fn ImageUtil.createBufferedImage2 [self bufferedImageArray percent scale]
  (var percent percent)
  (set percent (+ percent 0.0))
  (var size (or bufferedImageArray.n (length bufferedImageArray)))
  (var scaledBufferedImageArray (java_new_array nil size))
  (var bufferedImage nil)
  (var imageData nil)
  (for [index 0 (- size 1)]
    (set bufferedImage (. bufferedImageArray (+ index 1)))
    (set imageData (bufferedImage:getImageData))
    (var newWidth (java_int (* (+ imageData.width 0.0) percent)))
    (var newHeight (java_int (* (+ imageData.height 0.0) percent)))
    (tset scaledBufferedImageArray (+ index 1) (self:createBufferedImage5 bufferedImage newWidth newHeight scale)))
  scaledBufferedImageArray)
(fn ImageUtil.createBufferedImage3 [self bufferedImageArray width height scale]
  (var size (or bufferedImageArray.n (length bufferedImageArray)))
  (var scaledBufferedImageArray (java_new_array nil size))
  (for [index 0 (- size 1)]
    (tset scaledBufferedImageArray (+ index 1) (self:createBufferedImage5 (. bufferedImageArray (+ index 1)) width height scale)))
  scaledBufferedImageArray)
(fn ImageUtil.createBufferedImage4 [self bufferedImage newWidth newHeight]
  (self:createBufferedImage5 bufferedImage newWidth newHeight true))
(fn ImageUtil.createBufferedImage5 [self bufferedImage newWidth newHeight scale]
  (self:createBufferedImage6 bufferedImage newWidth newHeight scale false))
(fn ImageUtil.createBufferedImage6 [self bufferedImage newWidth newHeight scale allowTranslate]
  (var imageData (bufferedImage:getImageData))
  (var width (+ imageData.width 0.0))
  (var height (+ imageData.height 0.0))
  (var d_newWidth (+ newWidth 0.0))
  (var d_newHeight (+ newHeight 0.0))
  (var widthRatio (/ d_newWidth width))
  (var heightRatio (/ d_newHeight height))
  (var ratioX 1.0)
  (var ratioY 1.0)
  (if scale
    (do
      (set ratioX widthRatio)
      (set ratioY heightRatio)))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (: (: (: (: (: (StringMaker.new) "appendfloat" width) "append" self.commonSeps_pImageUtil.FORWARD_SLASH) "appendfloat" height) "append" self.commonSeps_pImageUtil.COLON) "appendint" newWidth) "append" self.commonSeps_pImageUtil.FORWARD_SLASH) "appendint" newHeight) "append" self.commonSeps_pImageUtil.COLON) "appendfloat" widthRatio) "append" self.commonSeps_pImageUtil.FORWARD_SLASH) "appendfloat" heightRatio)) self self.CREATE_BUFFERED_IMAGE_pImageUtil)
  (var dx 0.0)
  (var dy 0.0)
  (if (and (not scale) allowTranslate)
    (do
      (set dx (/ (- (+ newWidth 0.0) width) 2.0))
      (set dy (/ (- (+ newHeight 0.0) height) 2.0))
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "Translate dx: ") "appendfloat" dx) "append" " dy: ") "appendfloat" dy)) self self.CREATE_BUFFERED_IMAGE_pImageUtil)))
  (var newBufferedImage (Image.new (BareMain.shell:getDisplay) newWidth newHeight))
  (var gc (GC.new newBufferedImage))
  (var affineTransform (Transform.new (gc:getDevice)))
  (affineTransform:scale ratioX ratioY)
  (affineTransform:translate dx dy)
  (gc:setTransform affineTransform)
  (gc:setAntialias SWT.ON)
  (gc:setInterpolation SWT.HIGH)
  (gc:drawImage bufferedImage 0 0 (. (bufferedImage:getBounds) "width") (. (bufferedImage:getBounds) "height") 0 0 newWidth newHeight)
  (gc:dispose)
  newBufferedImage)
(fn ImageUtil.drawTransformedImage [self image parent dx dy width height]
  (var imageCanvas (Canvas.new parent SWT.NONE))
  (imageCanvas:addPaintListener ((fn []
      (var o (or (and PaintListener.new (PaintListener.new)) (setmetatable {} {"__index" PaintListener})))
      (fn o.paintControl [self event]
        (var gc event.gc)
        (var affineTransform (Transform.new (gc:getDevice)))
        (affineTransform:translate dx dy)
        (gc:setAntialias SWT.ON)
        (gc:setInterpolation SWT.HIGH)
        (gc:drawImage image 0 0 (. (image:getBounds) "width") (. (image:getBounds) "height") 0 0 width height)
        (values))
      (java_overload o "paintControl" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PaintEvent")))) "ClassOrInterfaceType:PaintEvent")
      o)))
  imageCanvas)
(fn ImageUtil.toString [self bufferedImage]
  (var commonLabels (CommonLabels.getInstance))
  (var stringBuffer (StringMaker.new))
  (var imageData (bufferedImage:getImageData))
  (stringBuffer:append " org.eclipse.swt.graphics.Image: ")
  (stringBuffer:append commonLabels.WIDTH_LABEL)
  (stringBuffer:appendint imageData.width)
  (stringBuffer:append commonLabels.HEIGHT_LABEL)
  (stringBuffer:appendint imageData.height)
  (stringBuffer:append " Type: ")
  (stringBuffer:appendint imageData.type)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(set ImageUtil.instance_f (ImageUtil.new))
ImageUtil

