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
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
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
(set ImageUtil.__index ImageUtil)
(set ImageUtil.className "ImageUtil")
(set ImageUtil.javaClassName "org.allbinary.media.image.ImageUtil")
(fn ImageUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.IIOIMAGE_POOL_NAME "IIOIMAGE_POOL_NAME")
  (set self.CREATE_BUFFERED_IMAGE "createBufferedImage"))
(fn ImageUtil.getInstance []
  ImageUtil.instance_f)
(fn ImageUtil._jinit [self]
  (ImageUtil._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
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
    (var newWidth (java_int (/ (* imageData.width percent) 100)))
    (var newHeight (java_int (/ (* imageData.height percent) 100)))
    (tset scaledBufferedImageArray (+ index 1) (self:createBufferedImage5 bufferedImage newWidth newHeight scale)))
  scaledBufferedImageArray)
(fn ImageUtil.createBufferedImage2 [self bufferedImageArray percent scale]
  (var size (or bufferedImageArray.n (length bufferedImageArray)))
  (var scaledBufferedImageArray (java_new_array nil size))
  (var bufferedImage nil)
  (var imageData nil)
  (for [index 0 (- size 1)]
    (set bufferedImage (. bufferedImageArray (+ index 1)))
    (set imageData (bufferedImage:getImageData))
    (var newWidth (java_int (* imageData.width percent)))
    (var newHeight (java_int (* imageData.height percent)))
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
  (var width imageData.width)
  (var height imageData.height)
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
  (self.logUtil:putF (tostring (: (: (: (: (: (: (: (: (: (: (: (StringMaker.new) "appendfloat" width) "append" self.commonSeps.FORWARD_SLASH) "appendfloat" height) "append" self.commonSeps.COLON) "appendint" newWidth) "append" self.commonSeps.FORWARD_SLASH) "appendint" newHeight) "append" self.commonSeps.COLON) "appendfloat" widthRatio) "append" self.commonSeps.FORWARD_SLASH) "appendfloat" heightRatio)) self self.CREATE_BUFFERED_IMAGE)
  (var dx 0.0)
  (var dy 0.0)
  (if (and (not scale) allowTranslate)
    (do
      (set dx (/ (- (+ newWidth 0.0) width) 2.0))
      (set dy (/ (- (+ newHeight 0.0) height) 2.0))
      (self.logUtil:putF (tostring (: (: (: (: (StringMaker.new) "append" "Translate dx: ") "appendfloat" dx) "append" " dy: ") "appendfloat" dy)) self self.CREATE_BUFFERED_IMAGE)))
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
      (and true (or (= java_a1 nil) (java_is java_a1 "PaintEvent")))))
      o)))
  imageCanvas)
(fn ImageUtil.toString [self bufferedImage]
  (var commonLabels (CommonLabels.getInstance))
  (var stringBuffer (StringMaker.new))
  (var imageData (bufferedImage:getImageData))
  (stringBuffer:append " org.eclipse.swt.graphics.Image: ")
  (stringBuffer:append commonLabels.WIDTH_LABEL)
  (stringBuffer:appendint (java_int imageData.width))
  (stringBuffer:append commonLabels.HEIGHT_LABEL)
  (stringBuffer:appendint (java_int imageData.height))
  (stringBuffer:append " Type: ")
  (stringBuffer:appendint (java_int imageData.type))
  (tostring stringBuffer))
(set ImageUtil.instance_f (ImageUtil.new))
ImageUtil

