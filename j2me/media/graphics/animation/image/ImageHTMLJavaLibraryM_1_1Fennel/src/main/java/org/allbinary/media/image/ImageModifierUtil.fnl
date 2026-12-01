;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var ImageModifierUtil {})
(tset package.loaded "org.allbinary.media.image.ImageModifierUtil" ImageModifierUtil)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var PlaynImage (java_lazy "org.microemu.device.playn.PlaynImage"))
(var ResourceCallbackStrings (java_lazy "org.microemu.device.ResourceCallbackStrings"))
(var Canvas (java_lazy "playn.core.Canvas"))
(var CanvasImage (java_lazy "playn.core.CanvasImage"))
(var Callback (java_lazy "playn.core.util.Callback"))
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
(set ImageModifierUtil.__index ImageModifierUtil)
(set ImageModifierUtil.className "ImageModifierUtil")
(set ImageModifierUtil.javaClassName "org.allbinary.media.image.ImageModifierUtil")
(fn ImageModifierUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.resourceCallbackStrings (ResourceCallbackStrings.getInstance))
  (if (= self.alphaArray nil)
    (do
      (set self.alphaArray nil))))
(fn ImageModifierUtil._jinit [self]
  (ImageModifierUtil._init_fields self)
  self)
(fn ImageModifierUtil.new []
  (ImageModifierUtil._jinit (setmetatable {} ImageModifierUtil)))
(fn ImageModifierUtil.getInstanceOrCreate []
  (ImageModifierUtil.new))
(fn ImageModifierUtil.setColor [self unusedOriginalImage image imageIndex basicColor] nil)
(fn ImageModifierUtil.changeColor [self unusedOriginalImage image imageIndex basicColor] nil)
(fn ImageModifierUtil.setAlpha [self originalImage image imageIndex alpha]
  (var alphaF (+ alpha 0.0))
  (var alphaFloat (/ alphaF 255.0))
  (self:setAlphaF originalImage image imageIndex alphaFloat)
  (values))
(fn ImageModifierUtil.setAlphaF [self originalImage image imageIndex alpha]
  (if (. self.alphaArray (+ imageIndex 1))
    (do
      (tset self.alphaArray (+ imageIndex 1) false)
      (self:setAlpha2 originalImage image imageIndex alpha))))
(fn ImageModifierUtil.setAlpha2 [self originalImage image imageIndex alpha]
  (var htmlImage image)
  (var canvasImage (htmlImage:getImage))
  (var originalPlaynImage (: originalImage "getImage"))
  (var canvas (canvasImage:canvas))
  (canvas:clear)
  (canvas:setAlpha alpha)
  (canvas:drawImage originalPlaynImage 0 0)
  (values))
(fn ImageModifierUtil.setAlpha3 [self image alpha]
  (var alphaF alpha)
  (var alphaFloat (/ alphaF 255.0))
  (var htmlImage image)
  (var canvasImage (htmlImage:getImage))
  (var canvas (canvasImage:canvas))
  (canvas:setAlpha alphaFloat)
  (values))
(fn ImageModifierUtil.getImageArray [self originalImageArray]
  (var size (or originalImageArray.n (length originalImageArray)))
  (set self.alphaArray (java_new_array false size))
  (var imageArray (java_new_array nil size))
  (for [index 0 (- size 1)]
    (tset imageArray (+ index 1) (. originalImageArray (+ index 1)))
    (self:handleImage imageArray index (. originalImageArray (+ index 1))))
  imageArray)
(fn ImageModifierUtil.handleImage [self imageArray index image]
  (var image3 (: image "getImage"))
  (if (not (rawequal image3 nil))
    (do
      (if (or (or (image3:isReady) (<= (+ (image3:width) (image3:height)) 0)) (rawequal (image:getName) self.resourceCallbackStrings.FROM_DATA))
        (do
          (self:copy imageArray index image image3))
        (do
          (var callback ((fn []
      (var java_outer_self self)
      (var o (or (and Callback.new (Callback.new)) (setmetatable {} {"__index" Callback})))
      (fn o.onSuccess [self resource]
        (var logUtil (LogUtil.getInstance))
        (logUtil:putF (.. ((. (require "allbinary_java") "to_string") java_outer_self.resourceCallbackStrings.DONE) ((. (require "allbinary_java") "to_string") (image:getName))) self java_outer_self.resourceCallbackStrings.HANDLE_IMAGE)
        (: (or (and self.copy self) java_outer_self) "copy" imageArray index image image3)
        (values))
      (java_overload o "onSuccess" 1)
      (fn o.onFailure [self e]
        (var logUtil (LogUtil.getInstance))
        (logUtil:putF (tostring (: (: (: (StringMaker.new) "append" java_outer_self.commonStrings.EXCEPTION_LABEL) "append" java_outer_self.resourceCallbackStrings.ERROR) "append" (image:getName))) self java_outer_self.resourceCallbackStrings.HANDLE_IMAGE)
        (values))
      (java_overload o "onFailure" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Throwable")))))
      o)))
          (image3:addCallback callback))))
    (do
      (self.logUtil:putF (+ self.resourceCallbackStrings.NULL (image:isMutable)) self self.resourceCallbackStrings.HANDLE_IMAGE))))
(fn ImageModifierUtil.copy [self imageArray index image image3]
  (var (try_ok try_error try_value) (pcall (fn []
      (var image2 (Image.createImage (image3:width) (image3:height)))
      (var graphics (image2:getGraphics))
      (graphics:drawImage image 0 0 Anchor.TOP_LEFT)
      (tset imageArray (+ index 1) image2))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:putF (+ self.commonStrings.EXCEPTION_LABEL self.resourceCallbackStrings.DONE) self self.resourceCallbackStrings.HANDLE_IMAGE))))
(fn ImageModifierUtil.reset [self]
  (var size (or self.alphaArray.n (length self.alphaArray)))
  (for [index 0 (- size 1)]
    (tset self.alphaArray (+ index 1) true)))
ImageModifierUtil

