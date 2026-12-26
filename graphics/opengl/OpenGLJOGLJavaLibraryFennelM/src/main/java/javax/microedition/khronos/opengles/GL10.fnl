;; Generated Code Do Not Modify
;; package javax.microedition.khronos.opengles
(var GL10 {})
(tset package.loaded "javax.microedition.khronos.opengles.GL10" GL10)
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
(var Buffer (java_lazy "java.nio.Buffer"))
(var FloatBuffer (java_lazy "java.nio.FloatBuffer"))
(var IntBuffer (java_lazy "java.nio.IntBuffer"))
(var GL (require "javax.microedition.khronos.opengles.GL"))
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
(set GL10.__index GL10)
(set GL10.className "GL10")
(set GL10.javaClassName "javax.microedition.khronos.opengles.GL10")
(setmetatable GL10 {"__index" GL})
(do
  (set GL10.java_interfaces (fn []
      [GL])))
(fn GL10.glActiveTexture [self texture]
  (error "abstract method glActiveTexture")
  (values))
(fn GL10.glAlphaFunc [self func ref]
  (error "abstract method glAlphaFunc")
  (values))
(fn GL10.glBindTexture [self target texture]
  (error "abstract method glBindTexture")
  (values))
(fn GL10.glBlendFunc [self sfactor dfactor]
  (error "abstract method glBlendFunc")
  (values))
(fn GL10.glClear [self mask]
  (error "abstract method glClear")
  (values))
(fn GL10.glClearColor [self red green blue alpha]
  (error "abstract method glClearColor")
  (values))
(fn GL10.glClearDepthf [self depth]
  (error "abstract method glClearDepthf")
  (values))
(fn GL10.glClearStencil [self s]
  (error "abstract method glClearStencil")
  (values))
(fn GL10.glClientActiveTexture [self texture]
  (error "abstract method glClientActiveTexture")
  (values))
(fn GL10.glColor4f [self red green blue alpha]
  (error "abstract method glColor4f")
  (values))
(fn GL10.glColorMask [self red green blue alpha]
  (error "abstract method glColorMask")
  (values))
(fn GL10.glColorPointer [self size type stride pointer]
  (error "abstract method glColorPointer")
  (values))
(fn GL10.glCompressedTexImage2D [self target level internalformat width height border imageSize data]
  (error "abstract method glCompressedTexImage2D")
  (values))
(fn GL10.glCompressedTexSubImage2D [self target level xoffset yoffset width height format imageSize data]
  (error "abstract method glCompressedTexSubImage2D")
  (values))
(fn GL10.glCopyTexImage2D [self target level internalformat x y width height border]
  (error "abstract method glCopyTexImage2D")
  (values))
(fn GL10.glCopyTexSubImage2D [self target level xoffset yoffset x y width height]
  (error "abstract method glCopyTexSubImage2D")
  (values))
(fn GL10.glCullFace [self mode]
  (error "abstract method glCullFace")
  (values))
(fn GL10.glDeleteTextures_j3 [self n textures offset]
  (error "abstract method glDeleteTextures")
  (values))
(fn GL10.glDeleteTextures_j2 [self n textures]
  (error "abstract method glDeleteTextures")
  (values))
(fn GL10.glDeleteTextures [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glDeleteTextures_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glDeleteTextures_j2 ...))
        (do
          (var parent (. (getmetatable GL10) "__index"))
          (if parent.glDeleteTextures
            (do
              (parent.glDeleteTextures self ...))
            (do
              (error (.. "No method glDeleteTextures takes " (.. count " arguments")))
              (values))))))))
(set GL10.glDeleteTextures__jdispatcher GL10.glDeleteTextures)
(fn GL10.glDepthFunc [self func]
  (error "abstract method glDepthFunc")
  (values))
(fn GL10.glDepthMask [self flag]
  (error "abstract method glDepthMask")
  (values))
(fn GL10.glDepthRangef [self zNear zFar]
  (error "abstract method glDepthRangef")
  (values))
(fn GL10.glDisable [self cap]
  (error "abstract method glDisable")
  (values))
(fn GL10.glDisableClientState [self array]
  (error "abstract method glDisableClientState")
  (values))
(fn GL10.glDrawArrays [self mode first count]
  (error "abstract method glDrawArrays")
  (values))
(fn GL10.glDrawElements [self mode count type indices]
  (error "abstract method glDrawElements")
  (values))
(fn GL10.glEnable [self cap]
  (error "abstract method glEnable")
  (values))
(fn GL10.glEnableClientState [self array]
  (error "abstract method glEnableClientState")
  (values))
(fn GL10.glFinish [self]
  (error "abstract method glFinish")
  (values))
(fn GL10.glFlush [self]
  (error "abstract method glFlush")
  (values))
(fn GL10.glFogf [self pname param]
  (error "abstract method glFogf")
  (values))
(fn GL10.glFogfv_j3 [self pname params offset]
  (error "abstract method glFogfv")
  (values))
(fn GL10.glFogfv_j2 [self pname params]
  (error "abstract method glFogfv")
  (values))
(fn GL10.glFogfv [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glFogfv_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glFogfv_j2 ...))
        (do
          (var parent (. (getmetatable GL10) "__index"))
          (if parent.glFogfv
            (do
              (parent.glFogfv self ...))
            (do
              (error (.. "No method glFogfv takes " (.. count " arguments")))
              (values))))))))
(set GL10.glFogfv__jdispatcher GL10.glFogfv)
(fn GL10.glFrontFace [self mode]
  (error "abstract method glFrontFace")
  (values))
(fn GL10.glFrustumf [self left right bottom top zNear zFar]
  (error "abstract method glFrustumf")
  (values))
(fn GL10.glGenTextures_j3 [self n textures offset]
  (error "abstract method glGenTextures")
  (values))
(fn GL10.glGenTextures_j2 [self n textures]
  (error "abstract method glGenTextures")
  (values))
(fn GL10.glGenTextures [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glGenTextures_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glGenTextures_j2 ...))
        (do
          (var parent (. (getmetatable GL10) "__index"))
          (if parent.glGenTextures
            (do
              (parent.glGenTextures self ...))
            (do
              (error (.. "No method glGenTextures takes " (.. count " arguments")))
              (values))))))))
(set GL10.glGenTextures__jdispatcher GL10.glGenTextures)
(fn GL10.glGetError [self]
  (error "abstract method glGetError")
  (values))
(fn GL10.glGetIntegerv_j3 [self pname params offset]
  (error "abstract method glGetIntegerv")
  (values))
(fn GL10.glGetIntegerv_j2 [self pname params]
  (error "abstract method glGetIntegerv")
  (values))
(fn GL10.glGetIntegerv [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glGetIntegerv_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glGetIntegerv_j2 ...))
        (do
          (var parent (. (getmetatable GL10) "__index"))
          (if parent.glGetIntegerv
            (do
              (parent.glGetIntegerv self ...))
            (do
              (error (.. "No method glGetIntegerv takes " (.. count " arguments")))
              (values))))))))
(set GL10.glGetIntegerv__jdispatcher GL10.glGetIntegerv)
(fn GL10.glGetString [self name]
  (error "abstract method glGetString")
  (values))
(fn GL10.glHint [self target mode]
  (error "abstract method glHint")
  (values))
(fn GL10.glLightModelf [self pname param]
  (error "abstract method glLightModelf")
  (values))
(fn GL10.glLightModelfv_j3 [self pname params offset]
  (error "abstract method glLightModelfv")
  (values))
(fn GL10.glLightModelfv_j2 [self pname params]
  (error "abstract method glLightModelfv")
  (values))
(fn GL10.glLightModelfv [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glLightModelfv_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glLightModelfv_j2 ...))
        (do
          (var parent (. (getmetatable GL10) "__index"))
          (if parent.glLightModelfv
            (do
              (parent.glLightModelfv self ...))
            (do
              (error (.. "No method glLightModelfv takes " (.. count " arguments")))
              (values))))))))
(set GL10.glLightModelfv__jdispatcher GL10.glLightModelfv)
(fn GL10.glLightf [self light pname param]
  (error "abstract method glLightf")
  (values))
(fn GL10.glLightfv_j4 [self light pname params offset]
  (error "abstract method glLightfv")
  (values))
(fn GL10.glLightfv_j3 [self light pname params]
  (error "abstract method glLightfv")
  (values))
(fn GL10.glLightfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glLightfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glLightfv_j3 ...))
        (do
          (var parent (. (getmetatable GL10) "__index"))
          (if parent.glLightfv
            (do
              (parent.glLightfv self ...))
            (do
              (error (.. "No method glLightfv takes " (.. count " arguments")))
              (values))))))))
(set GL10.glLightfv__jdispatcher GL10.glLightfv)
(fn GL10.glLineWidth [self width]
  (error "abstract method glLineWidth")
  (values))
(fn GL10.glLoadIdentity [self]
  (error "abstract method glLoadIdentity")
  (values))
(fn GL10.glLoadMatrixf_j2 [self m offset]
  (error "abstract method glLoadMatrixf")
  (values))
(fn GL10.glLoadMatrixf_j1 [self m]
  (error "abstract method glLoadMatrixf")
  (values))
(fn GL10.glLoadMatrixf [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:glLoadMatrixf_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:glLoadMatrixf_j1 ...))
        (do
          (var parent (. (getmetatable GL10) "__index"))
          (if parent.glLoadMatrixf
            (do
              (parent.glLoadMatrixf self ...))
            (do
              (error (.. "No method glLoadMatrixf takes " (.. count " arguments")))
              (values))))))))
(set GL10.glLoadMatrixf__jdispatcher GL10.glLoadMatrixf)
(fn GL10.glLogicOp [self opcode]
  (error "abstract method glLogicOp")
  (values))
(fn GL10.glMaterialf [self face pname param]
  (error "abstract method glMaterialf")
  (values))
(fn GL10.glMaterialfv_j4 [self face pname params offset]
  (error "abstract method glMaterialfv")
  (values))
(fn GL10.glMaterialfv_j3 [self face pname params]
  (error "abstract method glMaterialfv")
  (values))
(fn GL10.glMaterialfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glMaterialfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glMaterialfv_j3 ...))
        (do
          (var parent (. (getmetatable GL10) "__index"))
          (if parent.glMaterialfv
            (do
              (parent.glMaterialfv self ...))
            (do
              (error (.. "No method glMaterialfv takes " (.. count " arguments")))
              (values))))))))
(set GL10.glMaterialfv__jdispatcher GL10.glMaterialfv)
(fn GL10.glMatrixMode [self mode]
  (error "abstract method glMatrixMode")
  (values))
(fn GL10.glMultMatrixf_j2 [self m offset]
  (error "abstract method glMultMatrixf")
  (values))
(fn GL10.glMultMatrixf_j1 [self m]
  (error "abstract method glMultMatrixf")
  (values))
(fn GL10.glMultMatrixf [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:glMultMatrixf_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:glMultMatrixf_j1 ...))
        (do
          (var parent (. (getmetatable GL10) "__index"))
          (if parent.glMultMatrixf
            (do
              (parent.glMultMatrixf self ...))
            (do
              (error (.. "No method glMultMatrixf takes " (.. count " arguments")))
              (values))))))))
(set GL10.glMultMatrixf__jdispatcher GL10.glMultMatrixf)
(fn GL10.glMultiTexCoord4f [self target s t r q]
  (error "abstract method glMultiTexCoord4f")
  (values))
(fn GL10.glNormal3f [self nx ny nz]
  (error "abstract method glNormal3f")
  (values))
(fn GL10.glNormalPointer [self type stride pointer]
  (error "abstract method glNormalPointer")
  (values))
(fn GL10.glOrthof [self left right bottom top zNear zFar]
  (error "abstract method glOrthof")
  (values))
(fn GL10.glPixelStorei [self pname param]
  (error "abstract method glPixelStorei")
  (values))
(fn GL10.glPointSize [self size]
  (error "abstract method glPointSize")
  (values))
(fn GL10.glPolygonOffset [self factor units]
  (error "abstract method glPolygonOffset")
  (values))
(fn GL10.glPopMatrix [self]
  (error "abstract method glPopMatrix")
  (values))
(fn GL10.glPushMatrix [self]
  (error "abstract method glPushMatrix")
  (values))
(fn GL10.glReadPixels [self x y width height format type pixels]
  (error "abstract method glReadPixels")
  (values))
(fn GL10.glRotatef [self angle x y z]
  (error "abstract method glRotatef")
  (values))
(fn GL10.glRotatex [self angle x y z]
  (error "abstract method glRotatex")
  (values))
(fn GL10.glSampleCoverage [self value invert]
  (error "abstract method glSampleCoverage")
  (values))
(fn GL10.glScalef [self x y z]
  (error "abstract method glScalef")
  (values))
(fn GL10.glScalex [self x y z]
  (error "abstract method glScalex")
  (values))
(fn GL10.glScissor [self x y width height]
  (error "abstract method glScissor")
  (values))
(fn GL10.glShadeModel [self mode]
  (error "abstract method glShadeModel")
  (values))
(fn GL10.glStencilFunc [self func ref mask]
  (error "abstract method glStencilFunc")
  (values))
(fn GL10.glStencilMask [self mask]
  (error "abstract method glStencilMask")
  (values))
(fn GL10.glStencilOp [self fail zfail zpass]
  (error "abstract method glStencilOp")
  (values))
(fn GL10.glTexCoordPointer [self size type stride pointer]
  (error "abstract method glTexCoordPointer")
  (values))
(fn GL10.glTexEnvf [self target pname param]
  (error "abstract method glTexEnvf")
  (values))
(fn GL10.glTexEnvfv_j4 [self target pname params offset]
  (error "abstract method glTexEnvfv")
  (values))
(fn GL10.glTexEnvfv_j3 [self target pname params]
  (error "abstract method glTexEnvfv")
  (values))
(fn GL10.glTexEnvfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glTexEnvfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glTexEnvfv_j3 ...))
        (do
          (var parent (. (getmetatable GL10) "__index"))
          (if parent.glTexEnvfv
            (do
              (parent.glTexEnvfv self ...))
            (do
              (error (.. "No method glTexEnvfv takes " (.. count " arguments")))
              (values))))))))
(set GL10.glTexEnvfv__jdispatcher GL10.glTexEnvfv)
(fn GL10.glTexImage2D [self target level internalformat width height border format type pixels]
  (error "abstract method glTexImage2D")
  (values))
(fn GL10.glTexParameterf [self target pname param]
  (error "abstract method glTexParameterf")
  (values))
(fn GL10.glTexParameteri [self target pname param]
  (error "abstract method glTexParameteri")
  (values))
(fn GL10.glTexSubImage2D [self target level xoffset yoffset width height format type pixels]
  (error "abstract method glTexSubImage2D")
  (values))
(fn GL10.glTranslatef [self x y z]
  (error "abstract method glTranslatef")
  (values))
(fn GL10.glVertexPointer [self size type stride pointer]
  (error "abstract method glVertexPointer")
  (values))
(fn GL10.glViewport [self x y width height]
  (error "abstract method glViewport")
  (values))
(fn GL10.glBegin [self i]
  (error "abstract method glBegin")
  (values))
(fn GL10.glEnd [self]
  (error "abstract method glEnd")
  (values))
(fn GL10.glVertex3f [self f f2 f3]
  (error "abstract method glVertex3f")
  (values))
(fn GL10.glPolygonMode [self i i1]
  (error "abstract method glPolygonMode")
  (values))
(set GL10.GL_ADD 260)
(set GL10.GL_ALIASED_LINE_WIDTH_RANGE 33902)
(set GL10.GL_ALIASED_POINT_SIZE_RANGE 33901)
(set GL10.GL_ALPHA 6406)
(set GL10.GL_ALPHA_BITS 3413)
(set GL10.GL_ALPHA_TEST 3008)
(set GL10.GL_ALWAYS 519)
(set GL10.GL_AMBIENT 4608)
(set GL10.GL_AMBIENT_AND_DIFFUSE 5634)
(set GL10.GL_AND 5377)
(set GL10.GL_AND_INVERTED 5380)
(set GL10.GL_AND_REVERSE 5378)
(set GL10.GL_BACK 1029)
(set GL10.GL_BLEND 3042)
(set GL10.GL_BLUE_BITS 3412)
(set GL10.GL_BYTE 5120)
(set GL10.GL_CCW 2305)
(set GL10.GL_CLAMP_TO_EDGE 33071)
(set GL10.GL_CLEAR 5376)
(set GL10.GL_COLOR_ARRAY 32886)
(set GL10.GL_COLOR_BUFFER_BIT 16384)
(set GL10.GL_COLOR_LOGIC_OP 3058)
(set GL10.GL_COLOR_MATERIAL 2903)
(set GL10.GL_COMPRESSED_TEXTURE_FORMATS 34467)
(set GL10.GL_CONSTANT_ATTENUATION 4615)
(set GL10.GL_COPY 5379)
(set GL10.GL_COPY_INVERTED 5388)
(set GL10.GL_CULL_FACE 2884)
(set GL10.GL_CW 2304)
(set GL10.GL_DECAL 8449)
(set GL10.GL_DECR 7683)
(set GL10.GL_DEPTH_BITS 3414)
(set GL10.GL_DEPTH_BUFFER_BIT 256)
(set GL10.GL_DEPTH_TEST 2929)
(set GL10.GL_DIFFUSE 4609)
(set GL10.GL_DITHER 3024)
(set GL10.GL_DONT_CARE 4352)
(set GL10.GL_DST_ALPHA 772)
(set GL10.GL_DST_COLOR 774)
(set GL10.GL_EMISSION 5632)
(set GL10.GL_EQUAL 514)
(set GL10.GL_EQUIV 5385)
(set GL10.GL_EXP 2048)
(set GL10.GL_EXP2 2049)
(set GL10.GL_EXTENSIONS 7939)
(set GL10.GL_FALSE 0)
(set GL10.GL_FASTEST 4353)
(set GL10.GL_FIXED 5132)
(set GL10.GL_FLAT 7424)
(set GL10.GL_FLOAT 5126)
(set GL10.GL_FOG 2912)
(set GL10.GL_FOG_COLOR 2918)
(set GL10.GL_FOG_DENSITY 2914)
(set GL10.GL_FOG_END 2916)
(set GL10.GL_FOG_HINT 3156)
(set GL10.GL_FOG_MODE 2917)
(set GL10.GL_FOG_START 2915)
(set GL10.GL_FRONT 1028)
(set GL10.GL_FRONT_AND_BACK 1032)
(set GL10.GL_GEQUAL 518)
(set GL10.GL_GREATER 516)
(set GL10.GL_GREEN_BITS 3411)
(set GL10.GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES 35739)
(set GL10.GL_IMPLEMENTATION_COLOR_READ_TYPE_OES 35738)
(set GL10.GL_INCR 7682)
(set GL10.GL_INVALID_ENUM 1280)
(set GL10.GL_INVALID_OPERATION 1282)
(set GL10.GL_INVALID_VALUE 1281)
(set GL10.GL_INVERT 5386)
(set GL10.GL_KEEP 7680)
(set GL10.GL_LEQUAL 515)
(set GL10.GL_LESS 513)
(set GL10.GL_LIGHT_MODEL_AMBIENT 2899)
(set GL10.GL_LIGHT_MODEL_TWO_SIDE 2898)
(set GL10.GL_LIGHT0 16384)
(set GL10.GL_LIGHT1 16385)
(set GL10.GL_LIGHT2 16386)
(set GL10.GL_LIGHT3 16387)
(set GL10.GL_LIGHT4 16388)
(set GL10.GL_LIGHT5 16389)
(set GL10.GL_LIGHT6 16390)
(set GL10.GL_LIGHT7 16391)
(set GL10.GL_LIGHTING 2896)
(set GL10.GL_LINE_LOOP 2)
(set GL10.GL_LINE_SMOOTH 2848)
(set GL10.GL_LINE_SMOOTH_HINT 3154)
(set GL10.GL_LINE_STRIP 3)
(set GL10.GL_LINEAR 9729)
(set GL10.GL_LINEAR_ATTENUATION 4616)
(set GL10.GL_LINEAR_MIPMAP_LINEAR 9987)
(set GL10.GL_LINEAR_MIPMAP_NEAREST 9985)
(set GL10.GL_LINES 1)
(set GL10.GL_LUMINANCE 6409)
(set GL10.GL_LUMINANCE_ALPHA 6410)
(set GL10.GL_MAX_ELEMENTS_INDICES 33001)
(set GL10.GL_MAX_ELEMENTS_VERTICES 33000)
(set GL10.GL_MAX_LIGHTS 3377)
(set GL10.GL_MAX_MODELVIEW_STACK_DEPTH 3382)
(set GL10.GL_MAX_PROJECTION_STACK_DEPTH 3384)
(set GL10.GL_MAX_TEXTURE_SIZE 3379)
(set GL10.GL_MAX_TEXTURE_STACK_DEPTH 3385)
(set GL10.GL_MAX_TEXTURE_UNITS 34018)
(set GL10.GL_MAX_VIEWPORT_DIMS 3386)
(set GL10.GL_MODELVIEW 5888)
(set GL10.GL_MODULATE 8448)
(set GL10.GL_MULTISAMPLE 32925)
(set GL10.GL_NAND 5390)
(set GL10.GL_NEAREST 9728)
(set GL10.GL_NEAREST_MIPMAP_LINEAR 9986)
(set GL10.GL_NEAREST_MIPMAP_NEAREST 9984)
(set GL10.GL_NEVER 512)
(set GL10.GL_NICEST 4354)
(set GL10.GL_NO_ERROR 0)
(set GL10.GL_NOOP 5381)
(set GL10.GL_NOR 5384)
(set GL10.GL_NORMAL_ARRAY 32885)
(set GL10.GL_NORMALIZE 2977)
(set GL10.GL_NOTEQUAL 517)
(set GL10.GL_NUM_COMPRESSED_TEXTURE_FORMATS 34466)
(set GL10.GL_ONE 1)
(set GL10.GL_ONE_MINUS_DST_ALPHA 773)
(set GL10.GL_ONE_MINUS_DST_COLOR 775)
(set GL10.GL_ONE_MINUS_SRC_ALPHA 771)
(set GL10.GL_ONE_MINUS_SRC_COLOR 769)
(set GL10.GL_OR 5383)
(set GL10.GL_OR_INVERTED 5389)
(set GL10.GL_OR_REVERSE 5387)
(set GL10.GL_OUT_OF_MEMORY 1285)
(set GL10.GL_PACK_ALIGNMENT 3333)
(set GL10.GL_PALETTE4_R5_G6_B5_OES 35730)
(set GL10.GL_PALETTE4_RGB5_A1_OES 35732)
(set GL10.GL_PALETTE4_RGB8_OES 35728)
(set GL10.GL_PALETTE4_RGBA4_OES 35731)
(set GL10.GL_PALETTE4_RGBA8_OES 35729)
(set GL10.GL_PALETTE8_R5_G6_B5_OES 35735)
(set GL10.GL_PALETTE8_RGB5_A1_OES 35737)
(set GL10.GL_PALETTE8_RGB8_OES 35733)
(set GL10.GL_PALETTE8_RGBA4_OES 35736)
(set GL10.GL_PALETTE8_RGBA8_OES 35734)
(set GL10.GL_PERSPECTIVE_CORRECTION_HINT 3152)
(set GL10.GL_POINT_SMOOTH 2832)
(set GL10.GL_POINT_SMOOTH_HINT 3153)
(set GL10.GL_POINTS 0)
(set GL10.GL_POINT_FADE_THRESHOLD_SIZE 33064)
(set GL10.GL_POINT_SIZE 2833)
(set GL10.GL_POLYGON_OFFSET_FILL 32823)
(set GL10.GL_POLYGON_SMOOTH_HINT 3155)
(set GL10.GL_POSITION 4611)
(set GL10.GL_PROJECTION 5889)
(set GL10.GL_QUADRATIC_ATTENUATION 4617)
(set GL10.GL_RED_BITS 3410)
(set GL10.GL_RENDERER 7937)
(set GL10.GL_REPEAT 10497)
(set GL10.GL_REPLACE 7681)
(set GL10.GL_RESCALE_NORMAL 32826)
(set GL10.GL_RGB 6407)
(set GL10.GL_RGBA 6408)
(set GL10.GL_SAMPLE_ALPHA_TO_COVERAGE 32926)
(set GL10.GL_SAMPLE_ALPHA_TO_ONE 32927)
(set GL10.GL_SAMPLE_COVERAGE 32928)
(set GL10.GL_SCISSOR_TEST 3089)
(set GL10.GL_SET 5391)
(set GL10.GL_SHININESS 5633)
(set GL10.GL_SHORT 5122)
(set GL10.GL_SMOOTH 7425)
(set GL10.GL_SMOOTH_LINE_WIDTH_RANGE 2850)
(set GL10.GL_SMOOTH_POINT_SIZE_RANGE 2834)
(set GL10.GL_SPECULAR 4610)
(set GL10.GL_SPOT_CUTOFF 4614)
(set GL10.GL_SPOT_DIRECTION 4612)
(set GL10.GL_SPOT_EXPONENT 4613)
(set GL10.GL_SRC_ALPHA 770)
(set GL10.GL_SRC_ALPHA_SATURATE 776)
(set GL10.GL_SRC_COLOR 768)
(set GL10.GL_STACK_OVERFLOW 1283)
(set GL10.GL_STACK_UNDERFLOW 1284)
(set GL10.GL_STENCIL_BITS 3415)
(set GL10.GL_STENCIL_BUFFER_BIT 1024)
(set GL10.GL_STENCIL_TEST 2960)
(set GL10.GL_SUBPIXEL_BITS 3408)
(set GL10.GL_TEXTURE 5890)
(set GL10.GL_TEXTURE_2D 3553)
(set GL10.GL_TEXTURE_COORD_ARRAY 32888)
(set GL10.GL_TEXTURE_ENV 8960)
(set GL10.GL_TEXTURE_ENV_COLOR 8705)
(set GL10.GL_TEXTURE_ENV_MODE 8704)
(set GL10.GL_TEXTURE_MAG_FILTER 10240)
(set GL10.GL_TEXTURE_MIN_FILTER 10241)
(set GL10.GL_TEXTURE_WRAP_S 10242)
(set GL10.GL_TEXTURE_WRAP_T 10243)
(set GL10.GL_TEXTURE0 33984)
(set GL10.GL_TEXTURE1 33985)
(set GL10.GL_TEXTURE2 33986)
(set GL10.GL_TEXTURE3 33987)
(set GL10.GL_TEXTURE4 33988)
(set GL10.GL_TEXTURE5 33989)
(set GL10.GL_TEXTURE6 33990)
(set GL10.GL_TEXTURE7 33991)
(set GL10.GL_TEXTURE8 33992)
(set GL10.GL_TEXTURE9 33993)
(set GL10.GL_TEXTURE10 33994)
(set GL10.GL_TEXTURE11 33995)
(set GL10.GL_TEXTURE12 33996)
(set GL10.GL_TEXTURE13 33997)
(set GL10.GL_TEXTURE14 33998)
(set GL10.GL_TEXTURE15 33999)
(set GL10.GL_TEXTURE16 34000)
(set GL10.GL_TEXTURE17 34001)
(set GL10.GL_TEXTURE18 34002)
(set GL10.GL_TEXTURE19 34003)
(set GL10.GL_TEXTURE20 34004)
(set GL10.GL_TEXTURE21 34005)
(set GL10.GL_TEXTURE22 34006)
(set GL10.GL_TEXTURE23 34007)
(set GL10.GL_TEXTURE24 34008)
(set GL10.GL_TEXTURE25 34009)
(set GL10.GL_TEXTURE26 34010)
(set GL10.GL_TEXTURE27 34011)
(set GL10.GL_TEXTURE28 34012)
(set GL10.GL_TEXTURE29 34013)
(set GL10.GL_TEXTURE30 34014)
(set GL10.GL_TEXTURE31 34015)
(set GL10.GL_TRIANGLE_FAN 6)
(set GL10.GL_TRIANGLE_STRIP 5)
(set GL10.GL_TRIANGLES 4)
(set GL10.GL_TRUE 1)
(set GL10.GL_UNPACK_ALIGNMENT 3317)
(set GL10.GL_UNSIGNED_BYTE 5121)
(set GL10.GL_UNSIGNED_SHORT 5123)
(set GL10.GL_UNSIGNED_SHORT_4_4_4_4 32819)
(set GL10.GL_UNSIGNED_SHORT_5_5_5_1 32820)
(set GL10.GL_UNSIGNED_SHORT_5_6_5 33635)
(set GL10.GL_VENDOR 7936)
(set GL10.GL_VERSION 7938)
(set GL10.GL_VERTEX_ARRAY 32884)
(set GL10.GL_XOR 5382)
(set GL10.GL_ZERO 0)
GL10

