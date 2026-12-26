;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.device
(var NullGL10 {})
(tset package.loaded "org.allbinary.device.NullGL10" NullGL10)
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
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var Buffer (java_lazy "java.nio.Buffer"))
(var FloatBuffer (java_lazy "java.nio.FloatBuffer"))
(var IntBuffer (java_lazy "java.nio.IntBuffer"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set NullGL10.__index NullGL10)
(set NullGL10.className "NullGL10")
(set NullGL10.javaClassName "org.allbinary.device.NullGL10")
(set NullGL10.java_implements " GL10 ")
(do
  (set NullGL10.java_interfaces (fn []
      [GL10])))
(fn NullGL10._jinit [self]
  self)
(fn NullGL10.new []
  (NullGL10._jinit (setmetatable {} NullGL10)))
(fn NullGL10.glActiveTexture [self texture]
  (values))
(fn NullGL10.glAlphaFunc [self func ref]
  (var ref ref)
  (set ref (+ ref 0.0))
  (values))
(fn NullGL10.glAlphaFuncx [self func ref] nil)
(fn NullGL10.glBindTexture [self target texture]
  (values))
(fn NullGL10.glBlendFunc [self sfactor dfactor]
  (values))
(fn NullGL10.glClear [self mask]
  (values))
(fn NullGL10.glClearColor [self red green blue alpha]
  (var red red)
  (var green green)
  (var blue blue)
  (var alpha alpha)
  (set red (+ red 0.0))
  (set green (+ green 0.0))
  (set blue (+ blue 0.0))
  (set alpha (+ alpha 0.0))
  (values))
(fn NullGL10.glClearColorx [self red green blue alpha] nil)
(fn NullGL10.glClearDepthf [self depth]
  (var depth depth)
  (set depth (+ depth 0.0))
  (values))
(fn NullGL10.glClearDepthx [self depth] nil)
(fn NullGL10.glClearStencil [self s]
  (values))
(fn NullGL10.glClientActiveTexture [self texture]
  (values))
(fn NullGL10.glColor4f [self red green blue alpha]
  (var red red)
  (var green green)
  (var blue blue)
  (var alpha alpha)
  (set red (+ red 0.0))
  (set green (+ green 0.0))
  (set blue (+ blue 0.0))
  (set alpha (+ alpha 0.0))
  (values))
(fn NullGL10.glColor4x [self red green blue alpha] nil)
(fn NullGL10.glColorMask [self red green blue alpha]
  (values))
(fn NullGL10.glColorPointer [self size type stride pointer]
  (values))
(fn NullGL10.glCompressedTexImage2D [self target level internalformat width height border imageSize data]
  (values))
(fn NullGL10.glCompressedTexSubImage2D [self target level xoffset yoffset width height format imageSize data]
  (values))
(fn NullGL10.glCopyTexImage2D [self target level internalformat x y width height border]
  (values))
(fn NullGL10.glCopyTexSubImage2D [self target level xoffset yoffset x y width height]
  (values))
(fn NullGL10.glCullFace [self mode]
  (values))
(fn NullGL10.glDeleteTextures_j3 [self n textures offset]
  (values))
(fn NullGL10.glDeleteTextures_j2 [self n textures]
  (values))
(fn NullGL10.glDeleteTextures [self ...]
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
(set NullGL10.glDeleteTextures__jdispatcher NullGL10.glDeleteTextures)
(fn NullGL10.glDepthFunc [self func]
  (values))
(fn NullGL10.glDepthMask [self flag]
  (values))
(fn NullGL10.glDepthRangef [self zNear zFar]
  (var zNear zNear)
  (var zFar zFar)
  (set zNear (+ zNear 0.0))
  (set zFar (+ zFar 0.0))
  (values))
(fn NullGL10.glDepthRangex [self zNear zFar] nil)
(fn NullGL10.glDisable [self cap]
  (values))
(fn NullGL10.glDisableClientState [self array]
  (values))
(fn NullGL10.glDrawArrays [self mode first count]
  (values))
(fn NullGL10.glDrawElements [self mode count type indices]
  (values))
(fn NullGL10.glEnable [self cap]
  (values))
(fn NullGL10.glEnableClientState [self array]
  (values))
(fn NullGL10.glFinish [self]
  (values))
(fn NullGL10.glFlush [self]
  (values))
(fn NullGL10.glFogf [self pname param]
  (var param param)
  (set param (+ param 0.0))
  (values))
(fn NullGL10.glFogfv_j3 [self pname params offset]
  (values))
(fn NullGL10.glFogfv_j2 [self pname params]
  (values))
(fn NullGL10.glFogfv [self ...]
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
(set NullGL10.glFogfv__jdispatcher NullGL10.glFogfv)
(fn NullGL10.glFogx [self pname param] nil)
(fn NullGL10.glFogxv_j3 [self pname params offset] nil)
(fn NullGL10.glFogxv_j2 [self pname params] nil)
(fn NullGL10.glFogxv [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glFogxv_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glFogxv_j2 ...))
        (do
          (error (.. "No method glFogxv takes " (.. count " arguments")))
          (values))))))
(set NullGL10.glFogxv__jdispatcher NullGL10.glFogxv)
(fn NullGL10.glFrontFace [self mode]
  (values))
(fn NullGL10.glFrustumf [self left right bottom top zNear zFar]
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
  (values))
(fn NullGL10.glFrustumx [self left right bottom top zNear zFar] nil)
(fn NullGL10.glGenTextures_j3 [self n textures offset]
  (values))
(fn NullGL10.glGenTextures_j2 [self n textures]
  (values))
(fn NullGL10.glGenTextures [self ...]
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
(set NullGL10.glGenTextures__jdispatcher NullGL10.glGenTextures)
(fn NullGL10.glGetError [self]
  0)
(fn NullGL10.glGetIntegerv_j3 [self pname params offset]
  (values))
(fn NullGL10.glGetIntegerv_j2 [self pname params]
  (values))
(fn NullGL10.glGetIntegerv [self ...]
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
(set NullGL10.glGetIntegerv__jdispatcher NullGL10.glGetIntegerv)
(fn NullGL10.glGetString [self name]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn NullGL10.glHint [self target mode]
  (values))
(fn NullGL10.glLightModelf [self pname param]
  (var param param)
  (set param (+ param 0.0))
  (values))
(fn NullGL10.glLightModelfv_j3 [self pname params offset]
  (values))
(fn NullGL10.glLightModelfv_j2 [self pname params]
  (values))
(fn NullGL10.glLightModelfv [self ...]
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
(set NullGL10.glLightModelfv__jdispatcher NullGL10.glLightModelfv)
(fn NullGL10.glLightModelx [self pname param] nil)
(fn NullGL10.glLightModelxv_j3 [self pname params offset] nil)
(fn NullGL10.glLightModelxv_j2 [self pname params] nil)
(fn NullGL10.glLightModelxv [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glLightModelxv_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glLightModelxv_j2 ...))
        (do
          (error (.. "No method glLightModelxv takes " (.. count " arguments")))
          (values))))))
(set NullGL10.glLightModelxv__jdispatcher NullGL10.glLightModelxv)
(fn NullGL10.glLightf [self light pname param]
  (var param param)
  (set param (+ param 0.0))
  (values))
(fn NullGL10.glLightfv_j4 [self light pname params offset]
  (values))
(fn NullGL10.glLightfv_j3 [self light pname params]
  (values))
(fn NullGL10.glLightfv [self ...]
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
(set NullGL10.glLightfv__jdispatcher NullGL10.glLightfv)
(fn NullGL10.glLightx [self light pname param] nil)
(fn NullGL10.glLightxv_j4 [self light pname params offset] nil)
(fn NullGL10.glLightxv_j3 [self light pname params] nil)
(fn NullGL10.glLightxv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glLightxv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glLightxv_j3 ...))
        (do
          (error (.. "No method glLightxv takes " (.. count " arguments")))
          (values))))))
(set NullGL10.glLightxv__jdispatcher NullGL10.glLightxv)
(fn NullGL10.glLineWidth [self width]
  (var width width)
  (set width (+ width 0.0))
  (values))
(fn NullGL10.glLineWidthx [self width] nil)
(fn NullGL10.glLoadIdentity [self]
  (values))
(fn NullGL10.glLoadMatrixf_j2 [self m offset]
  (values))
(fn NullGL10.glLoadMatrixf_j1 [self m]
  (values))
(fn NullGL10.glLoadMatrixf [self ...]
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
(set NullGL10.glLoadMatrixf__jdispatcher NullGL10.glLoadMatrixf)
(fn NullGL10.glLoadMatrixx_j2 [self m offset] nil)
(fn NullGL10.glLoadMatrixx_j1 [self m] nil)
(fn NullGL10.glLoadMatrixx [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:glLoadMatrixx_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:glLoadMatrixx_j1 ...))
        (do
          (error (.. "No method glLoadMatrixx takes " (.. count " arguments")))
          (values))))))
(set NullGL10.glLoadMatrixx__jdispatcher NullGL10.glLoadMatrixx)
(fn NullGL10.glLogicOp [self opcode]
  (values))
(fn NullGL10.glMaterialf [self face pname param]
  (var param param)
  (set param (+ param 0.0))
  (values))
(fn NullGL10.glMaterialfv_j4 [self face pname params offset]
  (values))
(fn NullGL10.glMaterialfv_j3 [self face pname params]
  (values))
(fn NullGL10.glMaterialfv [self ...]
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
(set NullGL10.glMaterialfv__jdispatcher NullGL10.glMaterialfv)
(fn NullGL10.glMaterialx [self face pname param] nil)
(fn NullGL10.glMaterialxv_j4 [self face pname params offset] nil)
(fn NullGL10.glMaterialxv_j3 [self face pname params] nil)
(fn NullGL10.glMaterialxv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glMaterialxv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glMaterialxv_j3 ...))
        (do
          (error (.. "No method glMaterialxv takes " (.. count " arguments")))
          (values))))))
(set NullGL10.glMaterialxv__jdispatcher NullGL10.glMaterialxv)
(fn NullGL10.glMatrixMode [self mode]
  (values))
(fn NullGL10.glMultMatrixf_j2 [self m offset]
  (values))
(fn NullGL10.glMultMatrixf_j1 [self m]
  (values))
(fn NullGL10.glMultMatrixf [self ...]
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
(set NullGL10.glMultMatrixf__jdispatcher NullGL10.glMultMatrixf)
(fn NullGL10.glMultMatrixx_j2 [self m offset] nil)
(fn NullGL10.glMultMatrixx_j1 [self m] nil)
(fn NullGL10.glMultMatrixx [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:glMultMatrixx_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:glMultMatrixx_j1 ...))
        (do
          (error (.. "No method glMultMatrixx takes " (.. count " arguments")))
          (values))))))
(set NullGL10.glMultMatrixx__jdispatcher NullGL10.glMultMatrixx)
(fn NullGL10.glMultiTexCoord4f [self target s t r q]
  (var s s)
  (var t t)
  (var r r)
  (var q q)
  (set s (+ s 0.0))
  (set t (+ t 0.0))
  (set r (+ r 0.0))
  (set q (+ q 0.0))
  (values))
(fn NullGL10.glMultiTexCoord4x [self target s t r q] nil)
(fn NullGL10.glNormal3f [self nx ny nz]
  (var nx nx)
  (var ny ny)
  (var nz nz)
  (set nx (+ nx 0.0))
  (set ny (+ ny 0.0))
  (set nz (+ nz 0.0))
  (values))
(fn NullGL10.glNormal3x [self nx ny nz] nil)
(fn NullGL10.glNormalPointer [self type stride pointer]
  (values))
(fn NullGL10.glOrthof [self left right bottom top zNear zFar]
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
  (values))
(fn NullGL10.glOrthox [self left right bottom top zNear zFar] nil)
(fn NullGL10.glPixelStorei [self pname param]
  (values))
(fn NullGL10.glPointSize [self size]
  (var size size)
  (set size (+ size 0.0))
  (values))
(fn NullGL10.glPointSizex [self size] nil)
(fn NullGL10.glPolygonOffset [self factor units]
  (var factor factor)
  (var units units)
  (set factor (+ factor 0.0))
  (set units (+ units 0.0))
  (values))
(fn NullGL10.glPolygonOffsetx [self factor units] nil)
(fn NullGL10.glPopMatrix [self]
  (values))
(fn NullGL10.glPushMatrix [self]
  (values))
(fn NullGL10.glReadPixels [self x y width height format type pixels]
  (values))
(fn NullGL10.glRotatef [self angle x y z]
  (var angle angle)
  (var x x)
  (var y y)
  (var z z)
  (set angle (+ angle 0.0))
  (set x (+ x 0.0))
  (set y (+ y 0.0))
  (set z (+ z 0.0))
  (values))
(fn NullGL10.glRotatex [self angle x y z]
  (values))
(fn NullGL10.glSampleCoverage [self value invert]
  (var value value)
  (set value (+ value 0.0))
  (values))
(fn NullGL10.glSampleCoveragex [self value invert] nil)
(fn NullGL10.glScalef [self x y z]
  (var x x)
  (var y y)
  (var z z)
  (set x (+ x 0.0))
  (set y (+ y 0.0))
  (set z (+ z 0.0))
  (values))
(fn NullGL10.glScalex [self x y z]
  (values))
(fn NullGL10.glScissor [self x y width height]
  (values))
(fn NullGL10.glShadeModel [self mode]
  (values))
(fn NullGL10.glStencilFunc [self func ref mask]
  (values))
(fn NullGL10.glStencilMask [self mask]
  (values))
(fn NullGL10.glStencilOp [self fail zfail zpass]
  (values))
(fn NullGL10.glTexCoordPointer [self size type stride pointer]
  (values))
(fn NullGL10.glTexEnvf [self target pname param]
  (var param param)
  (set param (+ param 0.0))
  (values))
(fn NullGL10.glTexEnvfv_j4 [self target pname params offset]
  (values))
(fn NullGL10.glTexEnvfv_j3 [self target pname params]
  (values))
(fn NullGL10.glTexEnvfv [self ...]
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
(set NullGL10.glTexEnvfv__jdispatcher NullGL10.glTexEnvfv)
(fn NullGL10.glTexEnvx [self target pname param] nil)
(fn NullGL10.glTexEnvxv_j4 [self target pname params offset] nil)
(fn NullGL10.glTexEnvxv_j3 [self target pname params] nil)
(fn NullGL10.glTexEnvxv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glTexEnvxv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glTexEnvxv_j3 ...))
        (do
          (error (.. "No method glTexEnvxv takes " (.. count " arguments")))
          (values))))))
(set NullGL10.glTexEnvxv__jdispatcher NullGL10.glTexEnvxv)
(fn NullGL10.glTexImage2D [self target level internalformat width height border format type pixels]
  (values))
(fn NullGL10.glTexParameterf [self target pname param]
  (var param param)
  (set param (+ param 0.0))
  (values))
(fn NullGL10.glTexParameterx [self target pname param] nil)
(fn NullGL10.glTexSubImage2D [self target level xoffset yoffset width height format type pixels]
  (values))
(fn NullGL10.glTranslatef [self x y z]
  (var x x)
  (var y y)
  (var z z)
  (set x (+ x 0.0))
  (set y (+ y 0.0))
  (set z (+ z 0.0))
  (values))
(fn NullGL10.glTranslatex [self x y z] nil)
(fn NullGL10.glVertexPointer [self size type stride pointer]
  (values))
(fn NullGL10.glViewport [self x y width height]
  (values))
(set NullGL10.NULL_GL10 (NullGL10.new))
NullGL10

