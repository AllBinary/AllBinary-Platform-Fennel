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
;; package org.allbinary.image.opengles
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var OpenGLESImage {})
(tset package.loaded "org.allbinary.image.opengles.OpenGLESImage" OpenGLESImage)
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
(var GL (java_lazy "javax.microedition.khronos.opengles.GL"))
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var Image (require "javax.microedition.lcdui.Image"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var OpenGLESPostLoadPlatformImage (java_lazy "javax.microedition.lcdui.OpenGLESPostLoadPlatformImage"))
(var PostLoadImageProcessor (java_lazy "javax.microedition.lcdui.PostLoadImageProcessor"))
(var GraphicsStrings (java_lazy "org.allbinary.graphics.GraphicsStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var PlatformBitmapBase (java_lazy "org.allbinary.platform.graphics.PlatformBitmapBase"))
(var PlatformBitmapBaseFactory (java_lazy "org.allbinary.platform.graphics.PlatformBitmapBaseFactory"))
(var PlatformTextureBaseFactory (java_lazy "org.allbinary.platform.opengles.PlatformTextureBaseFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var OpenGLSurfaceChangedInterface (require "org.allbinary.image.opengles.OpenGLSurfaceChangedInterface"))
(var OpenGLESImageProcessor (java_lazy "org.allbinary.image.opengles.OpenGLESImageProcessor"))
(var OpenGLESImageProperties (java_lazy "org.allbinary.image.opengles.OpenGLESImageProperties"))
(var OpenGLESImageTranslate (java_lazy "org.allbinary.image.opengles.OpenGLESImageTranslate"))
(var OpenGLImageCacheFactory (java_lazy "org.allbinary.image.opengles.OpenGLImageCacheFactory"))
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
  (var jf_ret_15 false)
  (var jf_val_15 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (while (and (not jf_ret_17) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))
      (when (not jf_ret_17)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_17 true) (set jf_val_17 true))))))
        (when (not jf_ret_17)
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
  (if jf_ret_17 jf_val_17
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
(fn java_super_init [base self ...]
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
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
        (var jf_ret_24 false)
        (var jf_val_24 nil)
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
                (var jf_brk_25 false)
                (while (and (not (or jf_brk_25 jf_ret_24)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_24 true) (set jf_val_24 false)))
                      (when (not jf_ret_24)
                        (set jf_brk_25 true))))
                  (when (not (or jf_brk_25 jf_ret_24))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_24 jf_val_24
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_29 false)
      (while (and (not jf_brk_29) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_29 true)))
        (when (not jf_brk_29)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set OpenGLESImage.__index OpenGLESImage)
(set OpenGLESImage.className "OpenGLESImage")
(set OpenGLESImage.javaClassName "org.allbinary.image.opengles.OpenGLESImage")
(setmetatable OpenGLESImage {"__index" Image})
(set OpenGLESImage.java_implements " OpenGLSurfaceChangedInterface ")
(do
  (set OpenGLESImage.java_interfaces (fn []
      [OpenGLSurfaceChangedInterface])))
(fn OpenGLESImage._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.textureFactory nil)
    (do
      (set self.textureFactory nil)))
  (if (= self.openGLBitmap nil)
    (do
      (set self.openGLBitmap nil)))
  (set self.imageProcessor (OpenGLESImageProcessor.getInstance))
  (set self.openGLESImageTranslate (OpenGLESImageTranslate.getInstance))
  (set self.openGLESImageProperties (OpenGLESImageProperties.new)))
(fn OpenGLESImage._jinit [self image bitmapFactory textureFactory]
  (java_super_init Image self (image:getName) PostLoadImageProcessor.NULL_POST_LOAD_IMAGE_PROCESSOR)
  (OpenGLESImage._init_fields self)
  (set self.openGLBitmap (bitmapFactory:createBitmap image))
  (set self.textureFactory textureFactory)
  (: (OpenGLImageCacheFactory.getInstance) "init" self)
  (set self.platformImage (OpenGLESPostLoadPlatformImage.getInstance))
  self)
(fn OpenGLESImage.new [...]
  (var self (setmetatable {} OpenGLESImage))
  (OpenGLESImage._jinit self ...)
  self)
(fn OpenGLESImage.getHeight [self]
  (java_int (* (self.openGLBitmap:getHeight) self.openGLESImageProperties.scaleY2)))
(java_overload OpenGLESImage "getHeight" 0 nil "")
(fn OpenGLESImage.getWidth [self]
  (java_int (* (self.openGLBitmap:getWidth) self.openGLESImageProperties.scaleX2)))
(java_overload OpenGLESImage "getWidth" 0 nil "")
(tset OpenGLESImage "set" (fn [self gl]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values)))
(do
  (java_overload OpenGLESImage "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL")))) "ClassOrInterfaceType:GL"))
(fn OpenGLESImage.initTexture [self gl]
  (if (not (pick-values 1 (OpenGLESImage.texture2dList:contains self)))
    (do
      (OpenGLESImage.texture2dList:add self)
      (var textures (java_typed_array "I" (java_new_array 0 1)))
      (gl:glEnable GL10.GL_TEXTURE_2D)
      (if (not (rawequal self.openGLESImageProperties.textureID (- 1)))
        (do
          (tset textures 1 self.openGLESImageProperties.textureID)
          (gl:glDeleteTextures 1 textures 0)))
      (gl:glGenTextures 1 textures 0)
      (set self.openGLESImageProperties.textureID (. textures 1))
      (gl:glBindTexture GL10.GL_TEXTURE_2D self.openGLESImageProperties.textureID)
      (gl:glTexParameterf GL10.GL_TEXTURE_2D GL10.GL_TEXTURE_MIN_FILTER GL10.GL_NEAREST)
      (gl:glTexParameterf GL10.GL_TEXTURE_2D GL10.GL_TEXTURE_WRAP_S GL10.GL_CLAMP_TO_EDGE)
      (gl:glTexParameterf GL10.GL_TEXTURE_2D GL10.GL_TEXTURE_WRAP_T GL10.GL_CLAMP_TO_EDGE)
      true)
    (do
      false)))
(do
  (java_overload OpenGLESImage "initTexture" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL10")))) "ClassOrInterfaceType:GL10"))
(fn OpenGLESImage.drawRegion [self gl viewHeight x_src y_src width height x y z]
  (var x_src x_src)
  (var y_src y_src)
  (var width width)
  (var height height)
  (set x_src (+ x_src 0.0))
  (set y_src (+ y_src 0.0))
  (set width (+ width 0.0))
  (set height (+ height 0.0)))
(do
  (java_overload OpenGLESImage "drawRegion" 9 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6 java_a7 java_a8 java_a9]
      (and (and (and (and (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GL10"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")) (= (type java_a5) "number")) (= (type java_a6) "number")) (= (type java_a7) "number")) (= (type java_a8) "number")) (= (type java_a9) "number"))) "ClassOrInterfaceType:GL10,INT:,FLOAT:,FLOAT:,FLOAT:,FLOAT:,INT:,INT:,INT:"))
(fn OpenGLESImage.draw [self gl x y z] nil)
(do
  (java_overload OpenGLESImage "draw" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GL10"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))) "ClassOrInterfaceType:GL10,INT:,INT:,INT:"))
(fn OpenGLESImage.getType [self]
  OpenGLESImage.TYPE)
(java_overload OpenGLESImage "getType" 0 nil "")
(fn OpenGLESImage.toString [self]
  (var graphicsStrings (GraphicsStrings.getInstance))
  ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" (self:getName)) "append" (tostring Image)) "append" graphicsStrings.OPACITY) "appendfloat" self.openGLESImageProperties.alphaf)))
(java_overload OpenGLESImage "toString" 0 nil "")
(do
  (set OpenGLESImage.__tostring (fn [self]
      (self:toString))))
(set OpenGLESImage.NULL_OPENGL_IMAGE (OpenGLESImage.new NullImage.NULL_IMAGE PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY))
(set OpenGLESImage.texture2dList (BasicArrayListD.new))
(set OpenGLESImage.TYPE 4)
OpenGLESImage

