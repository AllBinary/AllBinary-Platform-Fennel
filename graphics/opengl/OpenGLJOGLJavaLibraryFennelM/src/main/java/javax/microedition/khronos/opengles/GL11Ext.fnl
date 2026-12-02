;; Generated Code Do Not Modify
;; package javax.microedition.khronos.opengles
(var GL11Ext {})
(tset package.loaded "javax.microedition.khronos.opengles.GL11Ext" GL11Ext)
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
(var Buffer (java_lazy "java.nio.Buffer"))
(var FloatBuffer (java_lazy "java.nio.FloatBuffer"))
(var IntBuffer (java_lazy "java.nio.IntBuffer"))
(var ShortBuffer (java_lazy "java.nio.ShortBuffer"))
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
(set GL11Ext.__index GL11Ext)
(set GL11Ext.className "GL11Ext")
(set GL11Ext.javaClassName "javax.microedition.khronos.opengles.GL11Ext")
(setmetatable GL11Ext {"__index" GL})
(do
  (set GL11Ext.java_interfaces (fn []
      [GL])))
(fn GL11Ext.glTexParameterfv [self target pname param offset]
  (error "abstract method glTexParameterfv")
  (values))
(fn GL11Ext.glCurrentPaletteMatrixOES [self matrixpaletteindex]
  (error "abstract method glCurrentPaletteMatrixOES")
  (values))
(fn GL11Ext.glDrawTexfOES [self x y z width height]
  (error "abstract method glDrawTexfOES")
  (values))
(fn GL11Ext.glDrawTexfvOES_j2 [self coords offset]
  (error "abstract method glDrawTexfvOES")
  (values))
(fn GL11Ext.glDrawTexfvOES_j1 [self coords]
  (error "abstract method glDrawTexfvOES")
  (values))
(fn GL11Ext.glDrawTexfvOES [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:glDrawTexfvOES_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:glDrawTexfvOES_j1 ...))
        (do
          (var parent (. (getmetatable GL11Ext) "__index"))
          (if parent.glDrawTexfvOES
            (do
              (parent.glDrawTexfvOES self ...))
            (do
              (error (.. "No method glDrawTexfvOES takes " (.. count " arguments")))
              (values))))))))
(set GL11Ext.glDrawTexfvOES__jdispatcher GL11Ext.glDrawTexfvOES)
(fn GL11Ext.glDrawTexiOES [self x y z width height]
  (error "abstract method glDrawTexiOES")
  (values))
(fn GL11Ext.glDrawTexivOES_j2 [self coords offset]
  (error "abstract method glDrawTexivOES")
  (values))
(fn GL11Ext.glDrawTexivOES_j1 [self coords]
  (error "abstract method glDrawTexivOES")
  (values))
(fn GL11Ext.glDrawTexivOES [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:glDrawTexivOES_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:glDrawTexivOES_j1 ...))
        (do
          (var parent (. (getmetatable GL11Ext) "__index"))
          (if parent.glDrawTexivOES
            (do
              (parent.glDrawTexivOES self ...))
            (do
              (error (.. "No method glDrawTexivOES takes " (.. count " arguments")))
              (values))))))))
(set GL11Ext.glDrawTexivOES__jdispatcher GL11Ext.glDrawTexivOES)
(fn GL11Ext.glDrawTexsOES [self x y z width height]
  (error "abstract method glDrawTexsOES")
  (values))
(fn GL11Ext.glDrawTexsvOES_j2 [self coords offset]
  (error "abstract method glDrawTexsvOES")
  (values))
(fn GL11Ext.glDrawTexsvOES_j1 [self coords]
  (error "abstract method glDrawTexsvOES")
  (values))
(fn GL11Ext.glDrawTexsvOES [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:glDrawTexsvOES_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:glDrawTexsvOES_j1 ...))
        (do
          (var parent (. (getmetatable GL11Ext) "__index"))
          (if parent.glDrawTexsvOES
            (do
              (parent.glDrawTexsvOES self ...))
            (do
              (error (.. "No method glDrawTexsvOES takes " (.. count " arguments")))
              (values))))))))
(set GL11Ext.glDrawTexsvOES__jdispatcher GL11Ext.glDrawTexsvOES)
(fn GL11Ext.glDrawTexxOES [self x y z width height]
  (error "abstract method glDrawTexxOES")
  (values))
(fn GL11Ext.glDrawTexxvOES_j2 [self coords offset]
  (error "abstract method glDrawTexxvOES")
  (values))
(fn GL11Ext.glDrawTexxvOES_j1 [self coords]
  (error "abstract method glDrawTexxvOES")
  (values))
(fn GL11Ext.glDrawTexxvOES [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:glDrawTexxvOES_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:glDrawTexxvOES_j1 ...))
        (do
          (var parent (. (getmetatable GL11Ext) "__index"))
          (if parent.glDrawTexxvOES
            (do
              (parent.glDrawTexxvOES self ...))
            (do
              (error (.. "No method glDrawTexxvOES takes " (.. count " arguments")))
              (values))))))))
(set GL11Ext.glDrawTexxvOES__jdispatcher GL11Ext.glDrawTexxvOES)
(fn GL11Ext.glEnable [self cap]
  (error "abstract method glEnable")
  (values))
(fn GL11Ext.glEnableClientState [self array]
  (error "abstract method glEnableClientState")
  (values))
(fn GL11Ext.glLoadPaletteFromModelViewMatrixOES [self]
  (error "abstract method glLoadPaletteFromModelViewMatrixOES")
  (values))
(fn GL11Ext.glMatrixIndexPointerOES_j4_1 [self size type stride pointer]
  (error "abstract method glMatrixIndexPointerOES")
  (values))
(fn GL11Ext.glMatrixIndexPointerOES_j4_2 [self size type stride offset]
  (error "abstract method glMatrixIndexPointerOES")
  (values))
(fn GL11Ext.glMatrixIndexPointerOES [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glMatrixIndexPointerOES_j4 ...))
    (do
      (var parent (. (getmetatable GL11Ext) "__index"))
      (if parent.glMatrixIndexPointerOES
        (do
          (parent.glMatrixIndexPointerOES self ...))
        (do
          (error (.. "No method glMatrixIndexPointerOES takes " (.. count " arguments")))
          (values))))))
(set GL11Ext.glMatrixIndexPointerOES__jdispatcher GL11Ext.glMatrixIndexPointerOES)
(fn GL11Ext.glMatrixIndexPointerOES_j4 [self ...]
  (var (java_a1 java_a2 java_a3 java_a4) ...)
  (if (and (and (and (and true (= (math.type java_a1) "integer")) (= (math.type java_a2) "integer")) (= (math.type java_a3) "integer")) (or (= java_a4 nil) (java_is java_a4 "Buffer")))
    (do
      (GL11Ext.glMatrixIndexPointerOES_j4_1 self ...))
    (do
      (GL11Ext.glMatrixIndexPointerOES_j4_2 self ...))))
(fn GL11Ext.glWeightPointerOES_j4_1 [self size type stride pointer]
  (error "abstract method glWeightPointerOES")
  (values))
(fn GL11Ext.glWeightPointerOES_j4_2 [self size type stride offset]
  (error "abstract method glWeightPointerOES")
  (values))
(fn GL11Ext.glWeightPointerOES [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glWeightPointerOES_j4 ...))
    (do
      (var parent (. (getmetatable GL11Ext) "__index"))
      (if parent.glWeightPointerOES
        (do
          (parent.glWeightPointerOES self ...))
        (do
          (error (.. "No method glWeightPointerOES takes " (.. count " arguments")))
          (values))))))
(set GL11Ext.glWeightPointerOES__jdispatcher GL11Ext.glWeightPointerOES)
(fn GL11Ext.glWeightPointerOES_j4 [self ...]
  (var (java_a1 java_a2 java_a3 java_a4) ...)
  (if (and (and (and (and true (= (math.type java_a1) "integer")) (= (math.type java_a2) "integer")) (= (math.type java_a3) "integer")) (or (= java_a4 nil) (java_is java_a4 "Buffer")))
    (do
      (GL11Ext.glWeightPointerOES_j4_1 self ...))
    (do
      (GL11Ext.glWeightPointerOES_j4_2 self ...))))
(set GL11Ext.GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES 35742)
(set GL11Ext.GL_MATRIX_INDEX_ARRAY_OES 34884)
(set GL11Ext.GL_MATRIX_INDEX_ARRAY_POINTER_OES 34889)
(set GL11Ext.GL_MATRIX_INDEX_ARRAY_SIZE_OES 34886)
(set GL11Ext.GL_MATRIX_INDEX_ARRAY_STRIDE_OES 34888)
(set GL11Ext.GL_MATRIX_INDEX_ARRAY_TYPE_OES 34887)
(set GL11Ext.GL_MATRIX_PALETTE_OES 34880)
(set GL11Ext.GL_MAX_PALETTE_MATRICES_OES 34882)
(set GL11Ext.GL_MAX_VERTEX_UNITS_OES 34468)
(set GL11Ext.GL_TEXTURE_CROP_RECT_OES 35741)
(set GL11Ext.GL_WEIGHT_ARRAY_BUFFER_BINDING_OES 34974)
(set GL11Ext.GL_WEIGHT_ARRAY_OES 34477)
(set GL11Ext.GL_WEIGHT_ARRAY_POINTER_OES 34476)
(set GL11Ext.GL_WEIGHT_ARRAY_SIZE_OES 34475)
(set GL11Ext.GL_WEIGHT_ARRAY_STRIDE_OES 34474)
(set GL11Ext.GL_WEIGHT_ARRAY_TYPE_OES 34473)
GL11Ext

