;; Generated Code Do Not Modify
;; package javax.microedition.khronos.opengles
(var GL11 {})
(tset package.loaded "javax.microedition.khronos.opengles.GL11" GL11)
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
(var GL10 (require "javax.microedition.khronos.opengles.GL10"))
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
(set GL11.__index GL11)
(set GL11.className "GL11")
(set GL11.javaClassName "javax.microedition.khronos.opengles.GL11")
(setmetatable GL11 {"__index" GL10})
(do
  (set GL11.java_interfaces (fn []
      [GL10])))
(fn GL11.glBindBuffer [self target buffer]
  (error "abstract method glBindBuffer")
  (values))
(fn GL11.glBufferData [self target size data usage]
  (error "abstract method glBufferData")
  (values))
(fn GL11.glBufferSubData [self target offset size data]
  (error "abstract method glBufferSubData")
  (values))
(fn GL11.glClipPlanef_j3 [self plane equation offset]
  (error "abstract method glClipPlanef")
  (values))
(fn GL11.glClipPlanef_j2 [self plane equation]
  (error "abstract method glClipPlanef")
  (values))
(fn GL11.glClipPlanef [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glClipPlanef_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glClipPlanef_j2 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glClipPlanef
            (do
              (parent.glClipPlanef self ...))
            (do
              (error (.. "No method glClipPlanef takes " (.. count " arguments")))
              (values))))))))
(set GL11.glClipPlanef__jdispatcher GL11.glClipPlanef)
(fn GL11.glColor4ub [self red green blue alpha]
  (error "abstract method glColor4ub")
  (values))
(fn GL11.glColorPointer [self size type stride offset]
  (error "abstract method glColorPointer")
  (values))
(fn GL11.glDeleteBuffers_j3 [self n buffers offset]
  (error "abstract method glDeleteBuffers")
  (values))
(fn GL11.glDeleteBuffers_j2 [self n buffers]
  (error "abstract method glDeleteBuffers")
  (values))
(fn GL11.glDeleteBuffers [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glDeleteBuffers_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glDeleteBuffers_j2 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glDeleteBuffers
            (do
              (parent.glDeleteBuffers self ...))
            (do
              (error (.. "No method glDeleteBuffers takes " (.. count " arguments")))
              (values))))))))
(set GL11.glDeleteBuffers__jdispatcher GL11.glDeleteBuffers)
(fn GL11.glDrawElements [self mode count type offset]
  (error "abstract method glDrawElements")
  (values))
(fn GL11.glGenBuffers_j3 [self n buffers offset]
  (error "abstract method glGenBuffers")
  (values))
(fn GL11.glGenBuffers_j2 [self n buffers]
  (error "abstract method glGenBuffers")
  (values))
(fn GL11.glGenBuffers [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glGenBuffers_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glGenBuffers_j2 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glGenBuffers
            (do
              (parent.glGenBuffers self ...))
            (do
              (error (.. "No method glGenBuffers takes " (.. count " arguments")))
              (values))))))))
(set GL11.glGenBuffers__jdispatcher GL11.glGenBuffers)
(fn GL11.glGetBufferParameteriv_j4 [self target pname params offset]
  (error "abstract method glGetBufferParameteriv")
  (values))
(fn GL11.glGetBufferParameteriv_j3 [self target pname params]
  (error "abstract method glGetBufferParameteriv")
  (values))
(fn GL11.glGetBufferParameteriv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glGetBufferParameteriv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glGetBufferParameteriv_j3 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glGetBufferParameteriv
            (do
              (parent.glGetBufferParameteriv self ...))
            (do
              (error (.. "No method glGetBufferParameteriv takes " (.. count " arguments")))
              (values))))))))
(set GL11.glGetBufferParameteriv__jdispatcher GL11.glGetBufferParameteriv)
(fn GL11.glGetClipPlanef_j3 [self pname eqn offset]
  (error "abstract method glGetClipPlanef")
  (values))
(fn GL11.glGetClipPlanef_j2 [self pname eqn]
  (error "abstract method glGetClipPlanef")
  (values))
(fn GL11.glGetClipPlanef [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glGetClipPlanef_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glGetClipPlanef_j2 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glGetClipPlanef
            (do
              (parent.glGetClipPlanef self ...))
            (do
              (error (.. "No method glGetClipPlanef takes " (.. count " arguments")))
              (values))))))))
(set GL11.glGetClipPlanef__jdispatcher GL11.glGetClipPlanef)
(fn GL11.glGetFloatv_j3 [self pname params offset]
  (error "abstract method glGetFloatv")
  (values))
(fn GL11.glGetFloatv_j2 [self pname params]
  (error "abstract method glGetFloatv")
  (values))
(fn GL11.glGetFloatv [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glGetFloatv_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glGetFloatv_j2 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glGetFloatv
            (do
              (parent.glGetFloatv self ...))
            (do
              (error (.. "No method glGetFloatv takes " (.. count " arguments")))
              (values))))))))
(set GL11.glGetFloatv__jdispatcher GL11.glGetFloatv)
(fn GL11.glGetLightfv_j4 [self light pname params offset]
  (error "abstract method glGetLightfv")
  (values))
(fn GL11.glGetLightfv_j3 [self light pname params]
  (error "abstract method glGetLightfv")
  (values))
(fn GL11.glGetLightfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glGetLightfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glGetLightfv_j3 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glGetLightfv
            (do
              (parent.glGetLightfv self ...))
            (do
              (error (.. "No method glGetLightfv takes " (.. count " arguments")))
              (values))))))))
(set GL11.glGetLightfv__jdispatcher GL11.glGetLightfv)
(fn GL11.glGetMaterialfv_j4 [self face pname params offset]
  (error "abstract method glGetMaterialfv")
  (values))
(fn GL11.glGetMaterialfv_j3 [self face pname params]
  (error "abstract method glGetMaterialfv")
  (values))
(fn GL11.glGetMaterialfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glGetMaterialfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glGetMaterialfv_j3 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glGetMaterialfv
            (do
              (parent.glGetMaterialfv self ...))
            (do
              (error (.. "No method glGetMaterialfv takes " (.. count " arguments")))
              (values))))))))
(set GL11.glGetMaterialfv__jdispatcher GL11.glGetMaterialfv)
(fn GL11.glGetTexEnviv_j4 [self env pname params offset]
  (error "abstract method glGetTexEnviv")
  (values))
(fn GL11.glGetTexEnviv_j3 [self env pname params]
  (error "abstract method glGetTexEnviv")
  (values))
(fn GL11.glGetTexEnviv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glGetTexEnviv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glGetTexEnviv_j3 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glGetTexEnviv
            (do
              (parent.glGetTexEnviv self ...))
            (do
              (error (.. "No method glGetTexEnviv takes " (.. count " arguments")))
              (values))))))))
(set GL11.glGetTexEnviv__jdispatcher GL11.glGetTexEnviv)
(fn GL11.glGetTexParameterfv_j4 [self target pname params offset]
  (error "abstract method glGetTexParameterfv")
  (values))
(fn GL11.glGetTexParameterfv_j3 [self target pname params]
  (error "abstract method glGetTexParameterfv")
  (values))
(fn GL11.glGetTexParameterfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glGetTexParameterfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glGetTexParameterfv_j3 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glGetTexParameterfv
            (do
              (parent.glGetTexParameterfv self ...))
            (do
              (error (.. "No method glGetTexParameterfv takes " (.. count " arguments")))
              (values))))))))
(set GL11.glGetTexParameterfv__jdispatcher GL11.glGetTexParameterfv)
(fn GL11.glGetTexParameteriv_j4 [self target pname params offset]
  (error "abstract method glGetTexParameteriv")
  (values))
(fn GL11.glGetTexParameteriv_j3 [self target pname params]
  (error "abstract method glGetTexParameteriv")
  (values))
(fn GL11.glGetTexParameteriv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glGetTexParameteriv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glGetTexParameteriv_j3 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glGetTexParameteriv
            (do
              (parent.glGetTexParameteriv self ...))
            (do
              (error (.. "No method glGetTexParameteriv takes " (.. count " arguments")))
              (values))))))))
(set GL11.glGetTexParameteriv__jdispatcher GL11.glGetTexParameteriv)
(fn GL11.glIsBuffer [self buffer]
  (error "abstract method glIsBuffer")
  (values))
(fn GL11.glIsEnabled [self cap]
  (error "abstract method glIsEnabled")
  (values))
(fn GL11.glIsTexture [self texture]
  (error "abstract method glIsTexture")
  (values))
(fn GL11.glNormalPointer [self type stride offset]
  (error "abstract method glNormalPointer")
  (values))
(fn GL11.glPointParameterf [self pname param]
  (error "abstract method glPointParameterf")
  (values))
(fn GL11.glPointParameterfv_j3 [self pname params offset]
  (error "abstract method glPointParameterfv")
  (values))
(fn GL11.glPointParameterfv_j2 [self pname params]
  (error "abstract method glPointParameterfv")
  (values))
(fn GL11.glPointParameterfv [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glPointParameterfv_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glPointParameterfv_j2 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glPointParameterfv
            (do
              (parent.glPointParameterfv self ...))
            (do
              (error (.. "No method glPointParameterfv takes " (.. count " arguments")))
              (values))))))))
(set GL11.glPointParameterfv__jdispatcher GL11.glPointParameterfv)
(fn GL11.glTexCoordPointer [self size type stride offset]
  (error "abstract method glTexCoordPointer")
  (values))
(fn GL11.glTexEnvi [self target pname param]
  (error "abstract method glTexEnvi")
  (values))
(fn GL11.glTexEnviv_j4 [self target pname params offset]
  (error "abstract method glTexEnviv")
  (values))
(fn GL11.glTexEnviv_j3 [self target pname params]
  (error "abstract method glTexEnviv")
  (values))
(fn GL11.glTexEnviv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glTexEnviv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glTexEnviv_j3 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glTexEnviv
            (do
              (parent.glTexEnviv self ...))
            (do
              (error (.. "No method glTexEnviv takes " (.. count " arguments")))
              (values))))))))
(set GL11.glTexEnviv__jdispatcher GL11.glTexEnviv)
(fn GL11.glTexParameterfv_j4 [self target pname params offset]
  (error "abstract method glTexParameterfv")
  (values))
(fn GL11.glTexParameterfv_j3 [self target pname params]
  (error "abstract method glTexParameterfv")
  (values))
(fn GL11.glTexParameterfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glTexParameterfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glTexParameterfv_j3 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glTexParameterfv
            (do
              (parent.glTexParameterfv self ...))
            (do
              (error (.. "No method glTexParameterfv takes " (.. count " arguments")))
              (values))))))))
(set GL11.glTexParameterfv__jdispatcher GL11.glTexParameterfv)
(fn GL11.glTexParameteri [self target pname param]
  (error "abstract method glTexParameteri")
  (values))
(fn GL11.glTexParameteriv_j4 [self target pname params offset]
  (error "abstract method glTexParameteriv")
  (values))
(fn GL11.glTexParameteriv_j3 [self target pname params]
  (error "abstract method glTexParameteriv")
  (values))
(fn GL11.glTexParameteriv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glTexParameteriv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glTexParameteriv_j3 ...))
        (do
          (var parent (. (getmetatable GL11) "__index"))
          (if parent.glTexParameteriv
            (do
              (parent.glTexParameteriv self ...))
            (do
              (error (.. "No method glTexParameteriv takes " (.. count " arguments")))
              (values))))))))
(set GL11.glTexParameteriv__jdispatcher GL11.glTexParameteriv)
(fn GL11.glVertexPointer [self size type stride offset]
  (error "abstract method glVertexPointer")
  (values))
(set GL11.GL_ACTIVE_TEXTURE 34016)
(set GL11.GL_ADD_SIGNED 34164)
(set GL11.GL_ALPHA_SCALE 3356)
(set GL11.GL_ALPHA_TEST_FUNC 3009)
(set GL11.GL_ALPHA_TEST_REF 3010)
(set GL11.GL_ARRAY_BUFFER 34962)
(set GL11.GL_ARRAY_BUFFER_BINDING 34964)
(set GL11.GL_BLEND_DST 3040)
(set GL11.GL_BLEND_SRC 3041)
(set GL11.GL_BUFFER_ACCESS 35003)
(set GL11.GL_BUFFER_SIZE 34660)
(set GL11.GL_BUFFER_USAGE 34661)
(set GL11.GL_CLIENT_ACTIVE_TEXTURE 34017)
(set GL11.GL_CLIP_PLANE0 12288)
(set GL11.GL_CLIP_PLANE1 12289)
(set GL11.GL_CLIP_PLANE2 12290)
(set GL11.GL_CLIP_PLANE3 12291)
(set GL11.GL_CLIP_PLANE4 12292)
(set GL11.GL_CLIP_PLANE5 12293)
(set GL11.GL_COLOR_ARRAY_BUFFER_BINDING 34968)
(set GL11.GL_COLOR_ARRAY_POINTER 32912)
(set GL11.GL_COLOR_ARRAY_SIZE 32897)
(set GL11.GL_COLOR_ARRAY_STRIDE 32899)
(set GL11.GL_COLOR_ARRAY_TYPE 32898)
(set GL11.GL_COLOR_CLEAR_VALUE 3106)
(set GL11.GL_COLOR_WRITEMASK 3107)
(set GL11.GL_COMBINE 34160)
(set GL11.GL_COMBINE_ALPHA 34162)
(set GL11.GL_COMBINE_RGB 34161)
(set GL11.GL_CONSTANT 34166)
(set GL11.GL_COORD_REPLACE_OES 34914)
(set GL11.GL_CULL_FACE_MODE 2885)
(set GL11.GL_CURRENT_COLOR 2816)
(set GL11.GL_CURRENT_NORMAL 2818)
(set GL11.GL_CURRENT_TEXTURE_COORDS 2819)
(set GL11.GL_DEPTH_CLEAR_VALUE 2931)
(set GL11.GL_DEPTH_FUNC 2932)
(set GL11.GL_DEPTH_RANGE 2928)
(set GL11.GL_DEPTH_WRITEMASK 2930)
(set GL11.GL_DOT3_RGB 34478)
(set GL11.GL_DOT3_RGBA 34479)
(set GL11.GL_DYNAMIC_DRAW 35048)
(set GL11.GL_ELEMENT_ARRAY_BUFFER 34963)
(set GL11.GL_ELEMENT_ARRAY_BUFFER_BINDING 34965)
(set GL11.GL_FRONT_FACE 2886)
(set GL11.GL_GENERATE_MIPMAP 33169)
(set GL11.GL_GENERATE_MIPMAP_HINT 33170)
(set GL11.GL_INTERPOLATE 34165)
(set GL11.GL_LINE_WIDTH 2849)
(set GL11.GL_LOGIC_OP_MODE 3056)
(set GL11.GL_MATRIX_MODE 2976)
(set GL11.GL_MAX_CLIP_PLANES 3378)
(set GL11.GL_MODELVIEW_MATRIX 2982)
(set GL11.GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES 35213)
(set GL11.GL_MODELVIEW_STACK_DEPTH 2979)
(set GL11.GL_NORMAL_ARRAY_BUFFER_BINDING 34967)
(set GL11.GL_NORMAL_ARRAY_POINTER 32911)
(set GL11.GL_NORMAL_ARRAY_STRIDE 32895)
(set GL11.GL_NORMAL_ARRAY_TYPE 32894)
(set GL11.GL_OPERAND0_ALPHA 34200)
(set GL11.GL_OPERAND0_RGB 34192)
(set GL11.GL_OPERAND1_ALPHA 34201)
(set GL11.GL_OPERAND1_RGB 34193)
(set GL11.GL_OPERAND2_ALPHA 34202)
(set GL11.GL_OPERAND2_RGB 34194)
(set GL11.GL_POINT_DISTANCE_ATTENUATION 33065)
(set GL11.GL_POINT_FADE_THRESHOLD_SIZE 33064)
(set GL11.GL_POINT_SIZE 2833)
(set GL11.GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES 35743)
(set GL11.GL_POINT_SIZE_ARRAY_OES 35740)
(set GL11.GL_POINT_SIZE_ARRAY_POINTER_OES 35212)
(set GL11.GL_POINT_SIZE_ARRAY_STRIDE_OES 35211)
(set GL11.GL_POINT_SIZE_ARRAY_TYPE_OES 35210)
(set GL11.GL_POINT_SIZE_MAX 33063)
(set GL11.GL_POINT_SIZE_MIN 33062)
(set GL11.GL_POINT_SPRITE_OES 34913)
(set GL11.GL_POLYGON_OFFSET_FACTOR 32824)
(set GL11.GL_POLYGON_OFFSET_UNITS 10752)
(set GL11.GL_PREVIOUS 34168)
(set GL11.GL_PRIMARY_COLOR 34167)
(set GL11.GL_PROJECTION_MATRIX 2983)
(set GL11.GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES 35214)
(set GL11.GL_PROJECTION_STACK_DEPTH 2980)
(set GL11.GL_RGB_SCALE 34163)
(set GL11.GL_SAMPLE_BUFFERS 32936)
(set GL11.GL_SAMPLE_COVERAGE_INVERT 32939)
(set GL11.GL_SAMPLE_COVERAGE_VALUE 32938)
(set GL11.GL_SAMPLES 32937)
(set GL11.GL_SCISSOR_BOX 3088)
(set GL11.GL_SHADE_MODEL 2900)
(set GL11.GL_SRC0_ALPHA 34184)
(set GL11.GL_SRC0_RGB 34176)
(set GL11.GL_SRC1_ALPHA 34185)
(set GL11.GL_SRC1_RGB 34177)
(set GL11.GL_SRC2_ALPHA 34186)
(set GL11.GL_SRC2_RGB 34178)
(set GL11.GL_STATIC_DRAW 35044)
(set GL11.GL_STENCIL_CLEAR_VALUE 2961)
(set GL11.GL_STENCIL_FAIL 2964)
(set GL11.GL_STENCIL_FUNC 2962)
(set GL11.GL_STENCIL_PASS_DEPTH_FAIL 2965)
(set GL11.GL_STENCIL_PASS_DEPTH_PASS 2966)
(set GL11.GL_STENCIL_REF 2967)
(set GL11.GL_STENCIL_VALUE_MASK 2963)
(set GL11.GL_STENCIL_WRITEMASK 2968)
(set GL11.GL_SUBTRACT 34023)
(set GL11.GL_TEXTURE_BINDING_2D 32873)
(set GL11.GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING 34970)
(set GL11.GL_TEXTURE_COORD_ARRAY_POINTER 32914)
(set GL11.GL_TEXTURE_COORD_ARRAY_SIZE 32904)
(set GL11.GL_TEXTURE_COORD_ARRAY_STRIDE 32906)
(set GL11.GL_TEXTURE_COORD_ARRAY_TYPE 32905)
(set GL11.GL_TEXTURE_MATRIX 2984)
(set GL11.GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES 35215)
(set GL11.GL_TEXTURE_STACK_DEPTH 2981)
(set GL11.GL_VERTEX_ARRAY_BUFFER_BINDING 34966)
(set GL11.GL_VERTEX_ARRAY_POINTER 32910)
(set GL11.GL_VERTEX_ARRAY_SIZE 32890)
(set GL11.GL_VERTEX_ARRAY_STRIDE 32892)
(set GL11.GL_VERTEX_ARRAY_TYPE 32891)
(set GL11.GL_VIEWPORT 2978)
(set GL11.GL_WRITE_ONLY 35001)
GL11

