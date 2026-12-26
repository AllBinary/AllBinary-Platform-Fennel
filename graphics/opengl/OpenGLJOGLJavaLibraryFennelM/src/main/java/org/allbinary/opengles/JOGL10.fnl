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
;; package org.allbinary.opengles
(var JOGL10 {})
(tset package.loaded "org.allbinary.opengles.JOGL10" JOGL10)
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
(var GLU (java_lazy "com.jogamp.opengl.glu.GLU"))
(var GL (java_lazy "com.jogamp.opengl.GL"))
(var GL2 (java_lazy "com.jogamp.opengl.GL2"))
(var Buffer (java_lazy "java.nio.Buffer"))
(var FloatBuffer (java_lazy "java.nio.FloatBuffer"))
(var IntBuffer (java_lazy "java.nio.IntBuffer"))
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(set JOGL10.__index JOGL10)
(set JOGL10.className "JOGL10")
(set JOGL10.javaClassName "org.allbinary.opengles.JOGL10")
(set JOGL10.java_implements " GL10 ")
(do
  (set JOGL10.java_interfaces (fn []
      [GL10])))
(fn JOGL10._init_fields [self]
  (set self.RED "red: ")
  (set self.GREEN " green: ")
  (set self.BLUE " blue: ")
  (set self.ALPHA " alpha: ")
  (set self.PNAME "pname: ")
  (set self._PNAME " pname: ")
  (set self.PARAM " param: ")
  (set self.PARAMS " params: ")
  (set self.LIGHT "light: ")
  (set self.FACE "face: ")
  (set self.TARGET "target: ")
  (if (= self.gl10_pJOGL10 nil)
    (do
      (set self.gl10_pJOGL10 nil)))
  (if (= self.glu nil)
    (do
      (set self.glu nil)))
  (if (= self.GL_LINE nil)
    (do
      (set self.GL_LINE 0)))
  (if (= self.GL_QUAD_STRIP nil)
    (do
      (set self.GL_QUAD_STRIP 0))))
(fn JOGL10._jinit [self gl gl2]
  (JOGL10._init_fields self)
  (set self.gl10_pJOGL10 gl2)
  (set self.glu (GLU.createGLU self.gl10_pJOGL10))
  (set self.GL_LINE GL2.GL_LINE)
  (set self.GL_QUAD_STRIP GL2.GL_QUAD_STRIP)
  self)
(fn JOGL10.new [...]
  (var self (setmetatable {} JOGL10))
  (JOGL10._jinit self ...)
  self)
(fn JOGL10.getJOGLGL [self]
  self.gl10_pJOGL10)
(fn JOGL10.glActiveTexture [self texture]
  (self.gl10_pJOGL10:glActiveTexture texture)
  (values))
(fn JOGL10.glAlphaFunc [self func ref]
  (var ref ref)
  (set ref (+ ref 0.0))
  (self.gl10_pJOGL10:glAlphaFunc func ref)
  (values))
(fn JOGL10.glBindTexture [self target texture]
  (self.gl10_pJOGL10:glBindTexture target texture)
  (values))
(fn JOGL10.glBlendFunc [self sfactor dfactor]
  (self.gl10_pJOGL10:glBlendFunc sfactor dfactor)
  (values))
(fn JOGL10.glClear [self mask]
  (self.gl10_pJOGL10:glClear mask)
  (values))
(fn JOGL10.glClearColor [self red green blue alpha]
  (var red red)
  (var green green)
  (var blue blue)
  (var alpha alpha)
  (set red (+ red 0.0))
  (set green (+ green 0.0))
  (set blue (+ blue 0.0))
  (set alpha (+ alpha 0.0))
  (self.gl10_pJOGL10:glClearColor red green blue alpha)
  (values))
(fn JOGL10.glClearDepthf [self depth]
  (var depth depth)
  (set depth (+ depth 0.0))
  (self.gl10_pJOGL10:glClearDepthf depth)
  (values))
(fn JOGL10.glClearStencil [self s]
  (self.gl10_pJOGL10:glClearStencil s)
  (values))
(fn JOGL10.glClientActiveTexture [self texture]
  (self.gl10_pJOGL10:glClientActiveTexture texture)
  (values))
(fn JOGL10.glColor4f [self red green blue alpha]
  (var red red)
  (var green green)
  (var blue blue)
  (var alpha alpha)
  (set red (+ red 0.0))
  (set green (+ green 0.0))
  (set blue (+ blue 0.0))
  (set alpha (+ alpha 0.0))
  (self.gl10_pJOGL10:glColor4f red green blue alpha)
  (values))
(fn JOGL10.glColorMask [self red green blue alpha]
  (self.gl10_pJOGL10:glColorMask red green blue alpha)
  (values))
(fn JOGL10.glColorPointer [self size type stride pointer]
  (self.gl10_pJOGL10:glColorPointer size type stride pointer)
  (values))
(fn JOGL10.glCompressedTexImage2D [self target level internalformat width height border imageSize data]
  (self.gl10_pJOGL10:glCompressedTexImage2D target level internalformat width height border imageSize data)
  (values))
(fn JOGL10.glCompressedTexSubImage2D [self target level xoffset yoffset width height format imageSize data]
  (self.gl10_pJOGL10:glCompressedTexSubImage2D target level xoffset yoffset width height format imageSize data)
  (values))
(fn JOGL10.glCopyTexImage2D [self target level internalformat x y width height border]
  (self.gl10_pJOGL10:glCopyTexImage2D target level internalformat x y width height border)
  (values))
(fn JOGL10.glCopyTexSubImage2D [self target level xoffset yoffset x y width height]
  (self.gl10_pJOGL10:glCopyTexSubImage2D target level xoffset yoffset x y width height)
  (values))
(fn JOGL10.glCullFace [self mode]
  (self.gl10_pJOGL10:glCullFace mode)
  (values))
(fn JOGL10.glDeleteTextures_j3 [self n textures offset]
  (self.gl10_pJOGL10:glDeleteTextures n textures offset)
  (values))
(fn JOGL10.glDeleteTextures_j2 [self n textures]
  (self.gl10_pJOGL10:glDeleteTextures n textures)
  (values))
(fn JOGL10.glDeleteTextures [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glDeleteTextures_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glDeleteTextures_j2 ...))
        (do
          (error (.. "No method glDeleteTextures takes " (.. count " arguments")))
          (values))))))
(set JOGL10.glDeleteTextures__jdispatcher JOGL10.glDeleteTextures)
(fn JOGL10.glDepthFunc [self func]
  (self.gl10_pJOGL10:glDepthFunc func)
  (values))
(fn JOGL10.glDepthMask [self flag]
  (self.gl10_pJOGL10:glDepthMask flag)
  (values))
(fn JOGL10.glDepthRangef [self zNear zFar]
  (var zNear zNear)
  (var zFar zFar)
  (set zNear (+ zNear 0.0))
  (set zFar (+ zFar 0.0))
  (self.gl10_pJOGL10:glDepthRangef zNear zFar)
  (values))
(fn JOGL10.glDisable [self cap]
  (self.gl10_pJOGL10:glDisable cap)
  (values))
(fn JOGL10.glDisableClientState [self array]
  (self.gl10_pJOGL10:glDisableClientState array)
  (values))
(fn JOGL10.glDrawArrays [self mode first count]
  (self.gl10_pJOGL10:glDrawArrays mode first count)
  (values))
(fn JOGL10.glDrawElements [self mode count type indices]
  (self.gl10_pJOGL10:glDrawElements mode count type indices)
  (values))
(fn JOGL10.glEnable [self cap]
  (self.gl10_pJOGL10:glEnable cap)
  (values))
(fn JOGL10.glEnableClientState [self array]
  (self.gl10_pJOGL10:glEnableClientState array)
  (values))
(fn JOGL10.glFinish [self]
  (self.gl10_pJOGL10:glFinish)
  (values))
(fn JOGL10.glFlush [self]
  (self.gl10_pJOGL10:glFlush)
  (values))
(fn JOGL10.glFogf [self pname param]
  (var param param)
  (set param (+ param 0.0))
  (self.gl10_pJOGL10:glFogf pname param)
  (values))
(fn JOGL10.glFogfv_j3 [self pname params offset]
  (self.gl10_pJOGL10:glFogfv pname params offset)
  (values))
(fn JOGL10.glFogfv_j2 [self pname params]
  (self.gl10_pJOGL10:glFogfv pname params)
  (values))
(fn JOGL10.glFogfv [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glFogfv_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glFogfv_j2 ...))
        (do
          (error (.. "No method glFogfv takes " (.. count " arguments")))
          (values))))))
(set JOGL10.glFogfv__jdispatcher JOGL10.glFogfv)
(fn JOGL10.glFrontFace [self mode]
  (self.gl10_pJOGL10:glFrontFace mode)
  (values))
(fn JOGL10.glFrustumf [self left right bottom top zNear zFar]
  (var left left)
  (var right right)
  (var bottom bottom)
  (var top top)
  (var zNear zNear)
  (var zFar zFar)
  (set left (+ left 0.0))
  (set right (+ right 0.0))
  (set bottom (+ bottom 0.0))
  (set top (+ top 0.0))
  (set zNear (+ zNear 0.0))
  (set zFar (+ zFar 0.0))
  (self.gl10_pJOGL10:glFrustumf left right bottom top zNear zFar)
  (values))
(fn JOGL10.glGenTextures_j3 [self n textures offset]
  (self.gl10_pJOGL10:glGenTextures n textures offset)
  (values))
(fn JOGL10.glGenTextures_j2 [self n textures]
  (self.gl10_pJOGL10:glGenTextures n textures)
  (values))
(fn JOGL10.glGenTextures [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glGenTextures_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glGenTextures_j2 ...))
        (do
          (error (.. "No method glGenTextures takes " (.. count " arguments")))
          (values))))))
(set JOGL10.glGenTextures__jdispatcher JOGL10.glGenTextures)
(fn JOGL10.glGetError [self]
  (self.gl10_pJOGL10:glGetError))
(fn JOGL10.glGetIntegerv_j3 [self pname params offset]
  (self.gl10_pJOGL10:glGetIntegerv pname params offset)
  (values))
(fn JOGL10.glGetIntegerv_j2 [self pname params]
  (self.gl10_pJOGL10:glGetIntegerv pname params)
  (values))
(fn JOGL10.glGetIntegerv [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glGetIntegerv_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glGetIntegerv_j2 ...))
        (do
          (error (.. "No method glGetIntegerv takes " (.. count " arguments")))
          (values))))))
(set JOGL10.glGetIntegerv__jdispatcher JOGL10.glGetIntegerv)
(fn JOGL10.glGetString [self name]
  (self.gl10_pJOGL10:glGetString name))
(fn JOGL10.glHint [self target mode]
  (self.gl10_pJOGL10:glHint target mode)
  (values))
(fn JOGL10.glLightModelf [self pname param]
  (var param param)
  (set param (+ param 0.0))
  (self.gl10_pJOGL10:glLightModelf pname param)
  (values))
(fn JOGL10.glLightModelfv_j3 [self pname params offset]
  (self.gl10_pJOGL10:glLightModelfv pname params offset)
  (values))
(fn JOGL10.glLightModelfv_j2 [self pname params]
  (self.gl10_pJOGL10:glLightModelfv pname params)
  (values))
(fn JOGL10.glLightModelfv [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glLightModelfv_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glLightModelfv_j2 ...))
        (do
          (error (.. "No method glLightModelfv takes " (.. count " arguments")))
          (values))))))
(set JOGL10.glLightModelfv__jdispatcher JOGL10.glLightModelfv)
(fn JOGL10.glLightf [self light pname param]
  (var param param)
  (set param (+ param 0.0))
  (self.gl10_pJOGL10:glLightf light pname param)
  (values))
(fn JOGL10.glLightfv_j4 [self light pname params offset]
  (self.gl10_pJOGL10:glLightfv light pname params offset)
  (values))
(fn JOGL10.glLightfv_j3 [self light pname params]
  (self.gl10_pJOGL10:glLightfv light pname params)
  (values))
(fn JOGL10.glLightfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glLightfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glLightfv_j3 ...))
        (do
          (error (.. "No method glLightfv takes " (.. count " arguments")))
          (values))))))
(set JOGL10.glLightfv__jdispatcher JOGL10.glLightfv)
(fn JOGL10.glLineWidth [self width]
  (var width width)
  (set width (+ width 0.0))
  (self.gl10_pJOGL10:glLineWidth width)
  (values))
(fn JOGL10.glLoadIdentity [self]
  (self.gl10_pJOGL10:glLoadIdentity)
  (values))
(fn JOGL10.glLoadMatrixf_j2 [self m offset]
  (self.gl10_pJOGL10:glLoadMatrixf m offset)
  (values))
(fn JOGL10.glLoadMatrixf_j1 [self m]
  (self.gl10_pJOGL10:glLoadMatrixf m)
  (values))
(fn JOGL10.glLoadMatrixf [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:glLoadMatrixf_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:glLoadMatrixf_j1 ...))
        (do
          (error (.. "No method glLoadMatrixf takes " (.. count " arguments")))
          (values))))))
(set JOGL10.glLoadMatrixf__jdispatcher JOGL10.glLoadMatrixf)
(fn JOGL10.glLogicOp [self opcode]
  (self.gl10_pJOGL10:glLogicOp opcode)
  (values))
(fn JOGL10.glMaterialf [self face pname param]
  (var param param)
  (set param (+ param 0.0))
  (self.gl10_pJOGL10:glMaterialf face pname param)
  (values))
(fn JOGL10.glMaterialfv_j4 [self face pname params offset]
  (self.gl10_pJOGL10:glMaterialfv face pname params offset)
  (values))
(fn JOGL10.glMaterialfv_j3 [self face pname params]
  (self.gl10_pJOGL10:glMaterialfv face pname params)
  (values))
(fn JOGL10.glMaterialfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glMaterialfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glMaterialfv_j3 ...))
        (do
          (error (.. "No method glMaterialfv takes " (.. count " arguments")))
          (values))))))
(set JOGL10.glMaterialfv__jdispatcher JOGL10.glMaterialfv)
(fn JOGL10.glMatrixMode [self mode]
  (self.gl10_pJOGL10:glMatrixMode mode)
  (values))
(fn JOGL10.glMultMatrixf_j2 [self m offset]
  (self.gl10_pJOGL10:glMultMatrixf m offset)
  (values))
(fn JOGL10.glMultMatrixf_j1 [self m]
  (self.gl10_pJOGL10:glMultMatrixf m)
  (values))
(fn JOGL10.glMultMatrixf [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:glMultMatrixf_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:glMultMatrixf_j1 ...))
        (do
          (error (.. "No method glMultMatrixf takes " (.. count " arguments")))
          (values))))))
(set JOGL10.glMultMatrixf__jdispatcher JOGL10.glMultMatrixf)
(fn JOGL10.glMultiTexCoord4f [self target s t r q]
  (var s s)
  (var t t)
  (var r r)
  (var q q)
  (set s (+ s 0.0))
  (set t (+ t 0.0))
  (set r (+ r 0.0))
  (set q (+ q 0.0))
  (self.gl10_pJOGL10:glMultiTexCoord4f target s t r q)
  (values))
(fn JOGL10.glNormal3f [self nx ny nz]
  (var nx nx)
  (var ny ny)
  (var nz nz)
  (set nx (+ nx 0.0))
  (set ny (+ ny 0.0))
  (set nz (+ nz 0.0))
  (self.gl10_pJOGL10:glNormal3f nx ny nz)
  (values))
(fn JOGL10.glNormalPointer [self type stride pointer]
  (self.gl10_pJOGL10:glNormalPointer type stride pointer)
  (values))
(fn JOGL10.glOrthof [self left right bottom top zNear zFar]
  (var left left)
  (var right right)
  (var bottom bottom)
  (var top top)
  (var zNear zNear)
  (var zFar zFar)
  (set left (+ left 0.0))
  (set right (+ right 0.0))
  (set bottom (+ bottom 0.0))
  (set top (+ top 0.0))
  (set zNear (+ zNear 0.0))
  (set zFar (+ zFar 0.0))
  (self.gl10_pJOGL10:glOrthof left right bottom top zNear zFar)
  (values))
(fn JOGL10.glPixelStorei [self pname param]
  (self.gl10_pJOGL10:glPixelStorei pname param)
  (values))
(fn JOGL10.glPointSize [self size]
  (var size size)
  (set size (+ size 0.0))
  (self.gl10_pJOGL10:glPointSize size)
  (values))
(fn JOGL10.glPolygonOffset [self factor units]
  (var factor factor)
  (var units units)
  (set factor (+ factor 0.0))
  (set units (+ units 0.0))
  (self.gl10_pJOGL10:glPolygonOffset factor units)
  (values))
(fn JOGL10.glPopMatrix [self]
  (self.gl10_pJOGL10:glPopMatrix)
  (values))
(fn JOGL10.glPushMatrix [self]
  (self.gl10_pJOGL10:glPushMatrix)
  (values))
(fn JOGL10.glReadPixels [self x y width height format type pixels]
  (self.gl10_pJOGL10:glReadPixels x y width height format type pixels)
  (values))
(fn JOGL10.glRotatef [self angle x y z]
  (var angle angle)
  (var x x)
  (var y y)
  (var z z)
  (set angle (+ angle 0.0))
  (set x (+ x 0.0))
  (set y (+ y 0.0))
  (set z (+ z 0.0))
  (self.gl10_pJOGL10:glRotatef angle x y z)
  (values))
(fn JOGL10.glRotatex [self angle x y z]
  (self.gl10_pJOGL10:glRotatef angle x y z)
  (values))
(fn JOGL10.glSampleCoverage [self value invert]
  (var value value)
  (set value (+ value 0.0))
  (self.gl10_pJOGL10:glSampleCoverage value invert)
  (values))
(fn JOGL10.glScalef [self x y z]
  (var x x)
  (var y y)
  (var z z)
  (set x (+ x 0.0))
  (set y (+ y 0.0))
  (set z (+ z 0.0))
  (self.gl10_pJOGL10:glScalef x y z)
  (values))
(fn JOGL10.glScalex [self x y z]
  (self.gl10_pJOGL10:glScalef x y z)
  (values))
(fn JOGL10.glScissor [self x y width height]
  (self.gl10_pJOGL10:glScissor x y width height)
  (values))
(fn JOGL10.glShadeModel [self mode]
  (self.gl10_pJOGL10:glShadeModel mode)
  (values))
(fn JOGL10.glStencilFunc [self func ref mask]
  (self.gl10_pJOGL10:glStencilFunc func ref mask)
  (values))
(fn JOGL10.glStencilMask [self mask]
  (self.gl10_pJOGL10:glStencilMask mask)
  (values))
(fn JOGL10.glStencilOp [self fail zfail zpass]
  (self.gl10_pJOGL10:glStencilOp fail zfail zpass)
  (values))
(fn JOGL10.glTexCoordPointer [self size type stride pointer]
  (self.gl10_pJOGL10:glTexCoordPointer size type stride pointer)
  (values))
(fn JOGL10.glTexEnvf [self target pname param]
  (var param param)
  (set param (+ param 0.0))
  (self.gl10_pJOGL10:glTexEnvf target pname param)
  (values))
(fn JOGL10.glTexEnvfv_j4 [self target pname params offset]
  (self.gl10_pJOGL10:glTexEnvfv target pname params offset)
  (values))
(fn JOGL10.glTexEnvfv_j3 [self target pname params]
  (self.gl10_pJOGL10:glTexEnvfv target pname params)
  (values))
(fn JOGL10.glTexEnvfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glTexEnvfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glTexEnvfv_j3 ...))
        (do
          (error (.. "No method glTexEnvfv takes " (.. count " arguments")))
          (values))))))
(set JOGL10.glTexEnvfv__jdispatcher JOGL10.glTexEnvfv)
(fn JOGL10.glTexImage2D [self target level internalformat width height border format type pixels]
  (self.gl10_pJOGL10:glTexImage2D target level internalformat width height border format type pixels)
  (values))
(fn JOGL10.glTexParameterf [self target pname param]
  (var param param)
  (set param (+ param 0.0))
  (self.gl10_pJOGL10:glTexParameterf target pname param)
  (values))
(fn JOGL10.glTexParameteri [self target pname param]
  (self.gl10_pJOGL10:glTexParameteri target pname param)
  (values))
(fn JOGL10.glTexSubImage2D [self target level xoffset yoffset width height format type pixels]
  (self.gl10_pJOGL10:glTexSubImage2D target level xoffset yoffset width height format type pixels)
  (values))
(fn JOGL10.glTranslatef [self x y z]
  (var x x)
  (var y y)
  (var z z)
  (set x (+ x 0.0))
  (set y (+ y 0.0))
  (set z (+ z 0.0))
  (self.gl10_pJOGL10:glTranslatef x y z)
  (values))
(fn JOGL10.glVertexPointer [self size type stride pointer]
  (self.gl10_pJOGL10:glVertexPointer size type stride pointer)
  (values))
(fn JOGL10.glViewport [self x y width height]
  (self.gl10_pJOGL10:glViewport x y width height)
  (values))
(fn JOGL10.glBegin [self i]
  (self.gl10_pJOGL10:glBegin i)
  (values))
(fn JOGL10.glEnd [self]
  (self.gl10_pJOGL10:glEnd)
  (values))
(fn JOGL10.glVertex3f [self f f2 f3]
  (var f f)
  (var f2 f2)
  (var f3 f3)
  (set f (+ f 0.0))
  (set f2 (+ f2 0.0))
  (set f3 (+ f3 0.0))
  (self.gl10_pJOGL10:glVertex3f f f2 f3)
  (values))
(fn JOGL10.glPolygonMode [self i i1]
  (self.gl10_pJOGL10:glPolygonMode i i1)
  (values))
JOGL10

