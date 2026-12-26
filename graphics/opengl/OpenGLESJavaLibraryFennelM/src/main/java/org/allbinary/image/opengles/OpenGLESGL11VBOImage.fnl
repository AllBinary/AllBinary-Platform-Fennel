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
(var OpenGLESGL11VBOImage {})
(tset package.loaded "org.allbinary.image.opengles.OpenGLESGL11VBOImage" OpenGLESGL11VBOImage)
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
(var ByteBuffer (java_lazy "java.nio.ByteBuffer"))
(var ByteOrder (java_lazy "java.nio.ByteOrder"))
(var FloatBuffer (java_lazy "java.nio.FloatBuffer"))
(var GL (java_lazy "javax.microedition.khronos.opengles.GL"))
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var OpenGLLogUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLLogUtil"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var GLUtil (java_lazy "org.allbinary.opengles.GLUtil"))
(var PlatformBitmapBaseFactory (java_lazy "org.allbinary.platform.graphics.PlatformBitmapBaseFactory"))
(var PlatformTextureBaseFactory (java_lazy "org.allbinary.platform.opengles.PlatformTextureBaseFactory"))
(var OpenGLESImage (require "org.allbinary.image.opengles.OpenGLESImage"))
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
      (var jf_brk_24 false)
      (while (and (not jf_brk_24) (= (type current) "table"))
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
            (set jf_brk_24 true)))
        (when (not jf_brk_24)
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
(set OpenGLESGL11VBOImage.__index OpenGLESGL11VBOImage)
(set OpenGLESGL11VBOImage.className "OpenGLESGL11VBOImage")
(set OpenGLESGL11VBOImage.javaClassName "org.allbinary.image.opengles.OpenGLESGL11VBOImage")
(setmetatable OpenGLESGL11VBOImage {"__index" OpenGLESImage})
(fn OpenGLESGL11VBOImage._init_fields [self]
  (set self.glUtil_pOpenGLESGL11VBOImage (GLUtil.getInstance))
  (set self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage (: (: (ByteBuffer.allocateDirect (* (* 4 4) 2)) "order" (ByteOrder.nativeOrder)) "asFloatBuffer"))
  (set self.regionRectangleFloatArray {"jt" "F" 1 0.0 2 0.0 3 0.0 4 0.0 5 0.0 6 0.0 7 0.0 8 0.0 9 0.0 10 0.0 11 0.0 12 0.0})
  (set self.regionRectangleVertexFloatBuffer (: (: (ByteBuffer.allocateDirect (* (* 4 4) 3)) "order" (ByteOrder.nativeOrder)) "asFloatBuffer"))
  (set self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage (java_typed_array "F" (java_new_array 0.0 8)))
  (set self.regionTextureVertexFloatBuffer_pOpenGLESGL11VBOImage (: (: (ByteBuffer.allocateDirect (* (* 4 4) 2)) "order" (ByteOrder.nativeOrder)) "asFloatBuffer")))
(fn OpenGLESGL11VBOImage._jinit [self image bitmapFactory textureFactory]
  (java_super_init OpenGLESImage self image bitmapFactory textureFactory)
  (OpenGLESGL11VBOImage._init_fields self)
  (self:initVertices)
  (self.regionRectangleVertexFloatBuffer:put (FloatBuffer.wrap self.regionRectangleFloatArray))
  (self.regionTextureVertexFloatBuffer_pOpenGLESGL11VBOImage:put (FloatBuffer.wrap self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage))
  self)
(fn OpenGLESGL11VBOImage.new [...]
  (var self (setmetatable {} OpenGLESGL11VBOImage))
  (OpenGLESGL11VBOImage._jinit self ...)
  self)
(fn OpenGLESGL11VBOImage.initVertices [self]
  (self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage:put 0.0)
  (self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage:put 1.0)
  (self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage:put 1.0)
  (self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage:put 1.0)
  (self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage:put 0.0)
  (self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage:put 0.0)
  (self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage:put 1.0)
  (self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage:put 0.0)
  (self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage:rewind)
  (values))
(java_overload OpenGLESGL11VBOImage "initVertices" 0 nil "")
(tset OpenGLESGL11VBOImage "set" (fn [self gl]
  (var gl10 gl)
  (if ((java_super OpenGLESImage "initTexture" 1) self gl10)
    (do
      (self.textureFactory:load gl10 GL10.GL_TEXTURE_2D 0 self 0 true)
      (gl10:glDisable GL10.GL_TEXTURE_2D)
      (: (OpenGLLogUtil.getInstance) "logError" gl10 self)))))
(do
  (java_overload OpenGLESGL11VBOImage "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL")))) "ClassOrInterfaceType:GL"))
(fn OpenGLESGL11VBOImage.drawRegion [self gl viewHeight x_src y_src width height x y z]
  (var x_src x_src)
  (var y_src y_src)
  (var width width)
  (var height height)
  (set x_src (+ x_src 0.0))
  (set y_src (+ y_src 0.0))
  (set width (+ width 0.0))
  (set height (+ height 0.0))
  (tset self.regionRectangleFloatArray 1 (+ x 0.0))
  (tset self.regionRectangleFloatArray 8 (+ (- (band (+ (- viewHeight y) 0x80000000) 0xFFFFFFFF) 0x80000000) 0.0))
  (tset self.regionRectangleFloatArray 2 (- (. self.regionRectangleFloatArray 8) height))
  (tset self.regionRectangleFloatArray 4 (+ (+ x 0.0) width))
  (tset self.regionRectangleFloatArray 5 (. self.regionRectangleFloatArray 2))
  (tset self.regionRectangleFloatArray 7 (+ x 0.0))
  (tset self.regionRectangleFloatArray 10 (. self.regionRectangleFloatArray 4))
  (tset self.regionRectangleFloatArray 11 (. self.regionRectangleFloatArray 8))
  (tset self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage 1 (/ x_src (+ (self:getWidth) 0.0)))
  (tset self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage 2 (/ (+ y_src height) (+ (self:getHeight) 0.0)))
  (tset self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage 3 (/ (+ x_src width) (+ (self:getWidth) 0.0)))
  (tset self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage 4 (. self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage 2))
  (tset self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage 5 (. self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage 1))
  (tset self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage 6 (/ y_src (+ (self:getHeight) 0.0)))
  (tset self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage 7 (. self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage 3))
  (tset self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage 8 (. self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage 6))
  (self.glUtil_pOpenGLESGL11VBOImage:position self.regionRectangleVertexFloatBuffer 0)
  (gl:glVertexPointer 3 GL10.GL_FLOAT 0 self.regionRectangleVertexFloatBuffer)
  (gl:glEnableClientState GL10.GL_VERTEX_ARRAY)
  (gl:glEnable GL10.GL_TEXTURE_2D)
  (gl:glBindTexture GL10.GL_TEXTURE_2D self.openGLESImageProperties.textureID)
  (gl:glEnableClientState GL10.GL_TEXTURE_COORD_ARRAY)
  (self.glUtil_pOpenGLESGL11VBOImage:position self.regionTextureVertexFloatBuffer_pOpenGLESGL11VBOImage 0)
  (gl:glTexCoordPointer 2 GL10.GL_FLOAT 0 self.regionTextureVertexFloatBuffer_pOpenGLESGL11VBOImage)
  (gl:glDrawArrays GL10.GL_TRIANGLE_STRIP 0 4)
  (gl:glDisableClientState GL10.GL_VERTEX_ARRAY)
  (gl:glDisableClientState GL10.GL_TEXTURE_COORD_ARRAY)
  (gl:glDisable GL10.GL_TEXTURE_2D)
  (values))
(do
  (java_overload OpenGLESGL11VBOImage "drawRegion" 9 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6 java_a7 java_a8 java_a9]
      (and (and (and (and (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GL10"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")) (= (type java_a5) "number")) (= (type java_a6) "number")) (= (type java_a7) "number")) (= (type java_a8) "number")) (= (type java_a9) "number"))) "ClassOrInterfaceType:GL10,INT:,FLOAT:,FLOAT:,FLOAT:,FLOAT:,INT:,INT:,INT:"))
(fn OpenGLESGL11VBOImage.draw [self gl x y z]
  (tset self.regionRectangleFloatArray 1 (+ x 0.0))
  (tset self.regionRectangleFloatArray 8 (+ (- (band (+ (- (: (DisplayInfoSingleton.getInstance) "getLastHeight") y) 0x80000000) 0xFFFFFFFF) 0x80000000) 0.0))
  (tset self.regionRectangleFloatArray 2 (- (. self.regionRectangleFloatArray 8) (+ (self:getHeight) 0.0)))
  (tset self.regionRectangleFloatArray 4 (+ (- (band (+ (+ x (self:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) 0.0))
  (tset self.regionRectangleFloatArray 5 (. self.regionRectangleFloatArray 2))
  (tset self.regionRectangleFloatArray 7 (+ x 0.0))
  (tset self.regionRectangleFloatArray 10 (. self.regionRectangleFloatArray 4))
  (tset self.regionRectangleFloatArray 11 (. self.regionRectangleFloatArray 8))
  (self.glUtil_pOpenGLESGL11VBOImage:position self.regionRectangleVertexFloatBuffer 0)
  (gl:glVertexPointer 3 GL10.GL_FLOAT 0 self.regionRectangleVertexFloatBuffer)
  (gl:glEnableClientState GL10.GL_VERTEX_ARRAY)
  (gl:glEnable GL10.GL_TEXTURE_2D)
  (gl:glBindTexture GL10.GL_TEXTURE_2D self.openGLESImageProperties.textureID)
  (gl:glEnableClientState GL10.GL_TEXTURE_COORD_ARRAY)
  (self.glUtil_pOpenGLESGL11VBOImage:position self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage 0)
  (gl:glTexCoordPointer 2 GL10.GL_FLOAT 0 self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage)
  (gl:glDrawArrays GL10.GL_TRIANGLE_STRIP 0 4)
  (gl:glDisableClientState GL10.GL_VERTEX_ARRAY)
  (gl:glDisableClientState GL10.GL_TEXTURE_COORD_ARRAY)
  (gl:glDisable GL10.GL_TEXTURE_2D)
  (values))
(do
  (java_overload OpenGLESGL11VBOImage "draw" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GL10"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))) "ClassOrInterfaceType:GL10,INT:,INT:,INT:"))
OpenGLESGL11VBOImage

