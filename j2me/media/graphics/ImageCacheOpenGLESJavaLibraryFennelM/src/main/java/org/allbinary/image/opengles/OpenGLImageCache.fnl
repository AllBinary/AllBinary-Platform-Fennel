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
(var OpenGLImageCache {})
(tset package.loaded "org.allbinary.image.opengles.OpenGLImageCache" OpenGLImageCache)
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
(var InputStream (java_lazy "java.io.InputStream"))
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var NullGL10 (java_lazy "org.allbinary.device.NullGL10"))
(var AllBinaryRendererBase3 (java_lazy "org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ImageCache (require "org.allbinary.image.ImageCache"))
(var ImageCacheFactory (java_lazy "org.allbinary.image.ImageCacheFactory"))
(var PreResourceImageUtil (java_lazy "org.allbinary.image.PreResourceImageUtil"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var OpenGLESImage (java_lazy "org.allbinary.image.opengles.OpenGLESImage"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
        (var jf_ret_20 false)
        (var jf_val_20 nil)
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
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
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
(set OpenGLImageCache.__index OpenGLImageCache)
(set OpenGLImageCache.className "OpenGLImageCache")
(set OpenGLImageCache.javaClassName "org.allbinary.image.opengles.OpenGLImageCache")
(setmetatable OpenGLImageCache {"__index" ImageCache})
(fn OpenGLImageCache._init_fields [self]
  (set self.imageCache_pOpenGLImageCache (ImageCacheFactory.getInstance))
  (set self.preResourceImageUtil_pOpenGLImageCache (PreResourceImageUtil.getInstance))
  (set self.gl_pOpenGLImageCache NullGL10.NULL_GL10)
  (set self.lock_pOpenGLImageCache (SynchObject.new))
  (set self.list_pOpenGLImageCache (BasicArrayListD.new))
  (set self.renderer_pOpenGLImageCache (AllBinaryRendererBase3.new)))
(fn OpenGLImageCache._jinit [self]
  (java_super_init ImageCache self)
  (OpenGLImageCache._init_fields self)
  self)
(fn OpenGLImageCache.new [...]
  (var self (setmetatable {} OpenGLImageCache))
  (OpenGLImageCache._jinit self ...)
  self)
(fn OpenGLImageCache.addListener [self renderer]
  (set self.renderer_pOpenGLImageCache renderer))
(java_overload OpenGLImageCache "addListener" 1 nil "ClassOrInterfaceType:Any")
(fn OpenGLImageCache.update [self gl]
  (set self.gl_pOpenGLImageCache gl)
  (do
    (if (= self.lock_pOpenGLImageCache nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (for [index (- (self.list_pOpenGLImageCache:size) 1) 0 (- 1)]
      (var openGLESImage (. self.list_pOpenGLImageCache.objectArray (+ index 1)))
      (if (not (rawequal openGLESImage OpenGLESImage.NULL_OPENGL_IMAGE))
        (do
          (: openGLESImage "set" gl))))))
(do
  (java_overload OpenGLImageCache "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL10")))) "ClassOrInterfaceType:GL10"))
(fn OpenGLImageCache.createImage [self caller width height]
  (var width width)
  (var height height)
  (var textureSize width)
  (if (> height width)
    (do
      (set textureSize height)))
  (while (not (rawequal (pick-values 1 (java_fmod textureSize 4)) 0))
    (set textureSize (- (band (+ (+ textureSize 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set width textureSize)
  (set height textureSize)
  (var image2 (self.imageCache_pOpenGLImageCache:get caller width height))
  (var image (self.preResourceImageUtil_pOpenGLImageCache:encapsulate image2))
  (do
    (if (= self.lock_pOpenGLImageCache nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not (rawequal image NullImage.NULL_IMAGE))
      (do
        (self.list_pOpenGLImageCache:add image))))
  image)
(do
  (java_overload OpenGLImageCache "createImage" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (= (type java_a2) "number")) (= (type java_a3) "number"))) "ClassOrInterfaceType:String,INT:,INT:"))
(fn OpenGLImageCache.createImageFromInputStream [self key inputStream]
  (var cachedImage (self.imageCache_pOpenGLImageCache:getWithKey key))
  (var image (self.preResourceImageUtil_pOpenGLImageCache:encapsulate cachedImage))
  (do
    (if (= self.lock_pOpenGLImageCache nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not (rawequal image NullImage.NULL_IMAGE))
      (do
        (self.list_pOpenGLImageCache:add image))))
  image)
(do
  (java_overload OpenGLImageCache "createImageFromInputStream" 2 (fn [java_a1 java_a2]
      (and true (or (= java_a2 nil) (java_is java_a2 "InputStream")))) "ClassOrInterfaceType:Any,ClassOrInterfaceType:InputStream"))
(fn OpenGLImageCache.getGlP [self]
  self.gl_pOpenGLImageCache)
(java_overload OpenGLImageCache "getGlP" 0 nil "")
(fn OpenGLImageCache.init [self image]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (if (= self.lock_pOpenGLImageCache nil)
          (do
            (error ((. (require "java.lang.NullPointerException") "new")) 0)))
        (if (self.list_pOpenGLImageCache:contains image)
          (do
            (error ((. (require "java.lang.RuntimeException") "new")) 0)))
        (self.list_pOpenGLImageCache:add image))
      (self.renderer_pOpenGLImageCache:add image)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.INIT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload OpenGLImageCache "init" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Image")))) "ClassOrInterfaceType:Image"))
OpenGLImageCache

