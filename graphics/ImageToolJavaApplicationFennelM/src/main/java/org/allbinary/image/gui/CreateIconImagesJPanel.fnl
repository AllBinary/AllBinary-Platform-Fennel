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
;; package org.allbinary.image.gui
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CreateIconImagesJPanel {})
(tset package.loaded "org.allbinary.image.gui.CreateIconImagesJPanel" CreateIconImagesJPanel)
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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var Raster (java_lazy "java.awt.image.Raster"))
(var File (java_lazy "java.io.File"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ImagePersistanceUtil (java_lazy "org.allbinary.media.image.ImagePersistanceUtil"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageProcessorInputCompositeInterface (java_lazy "org.allbinary.media.image.ImageProcessorInputCompositeInterface"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JPanel (java_lazy "javax.swing.JPanel"))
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
(fn java_super_init [base self ...]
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
(set CreateIconImagesJPanel.__index CreateIconImagesJPanel)
(set CreateIconImagesJPanel.className "CreateIconImagesJPanel")
(set CreateIconImagesJPanel.javaClassName "org.allbinary.image.gui.CreateIconImagesJPanel")
(setmetatable CreateIconImagesJPanel {"__index" JPanel})
(set CreateIconImagesJPanel.java_implements " ImageProcessorInputCompositeInterface ")
(do
  (set CreateIconImagesJPanel.java_interfaces (fn []
      [ImageProcessorInputCompositeInterface])))
(fn CreateIconImagesJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.imageProcessorInput nil)
    (do
      (set self.imageProcessorInput nil)))
  (if (= self.aboveJButton nil)
    (do
      (set self.aboveJButton nil))))
(fn CreateIconImagesJPanel._jinit [self imageProcessorInput]
  (java_super_init JPanel self)
  (CreateIconImagesJPanel._init_fields self)
  (self:initComponents)
  (set self.imageProcessorInput imageProcessorInput)
  (var numberStringArray (java_new_array nil 101))
  (tset numberStringArray 1 (tostring (- 1)))
  (for [index 1 (- 100 1)]
    (tset numberStringArray (+ index 1) (tostring index)))
  (var araster (: (. (self.imageProcessorInput:getBufferedImageArray) 1) "getAlphaRaster"))
  (if (rawequal araster nil)
    (do
      (print "there is no Alpha channel!!!!!!!!!"))
    (do
      (print "Alpha channel found !")))
  self)
(fn CreateIconImagesJPanel.new [...]
  (var self (setmetatable {} CreateIconImagesJPanel))
  (CreateIconImagesJPanel._jinit self ...)
  self)
(fn CreateIconImagesJPanel.process [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and Thread.new (Thread.new)) (setmetatable {} {"__index" Thread})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var imageUtil (ImageUtil.getInstance))
      (var stringMaker (StringMaker.new))
      (var imageProcessorInput (java_outer_self:getImageProcessorInput))
      (var files (imageProcessorInput:getFiles))
      (var iconWidthList (BasicArrayListD.new))
      (var iconHeightList (BasicArrayListD.new))
      (iconWidthList:add 864)
      (iconHeightList:add 864)
      (var ANDROID "android-icon-")
      (var IOS "ios-icon-")
      (var size (iconWidthList:size))
      (var width 0)
      (var height 0)
      (for [index2 0 (- size 1)]
        (set width ((. (require "allbinary_java") "number_value") (pick-values 1 (iconWidthList:get index2)) "intValue"))
        (set height ((. (require "allbinary_java") "number_value") (pick-values 1 (iconHeightList:get index2)) "intValue"))
        (var generatedBufferedImageArray (imageUtil:createBufferedImage3 (imageProcessorInput:getBufferedImageArray) width height true))
        (var imagePersistanceUtil (ImagePersistanceUtil.getInstance))
        (for [index 0 (- (or generatedBufferedImageArray.n (length generatedBufferedImageArray)) 1)]
          (var filePath (: (. files (+ index 1)) "getAbsolutePath"))
          (var endIndex (filePath:lastIndexOf "\\"))
          (var path (string.sub filePath (+ 0 1) (+ endIndex 1)))
          (stringMaker:delete 0 (: stringMaker "length"))
          (: (: (: (stringMaker:append path) "append" ANDROID) "appendint" width) "append" (. (CanvasStrings.getInstance) "_PNG"))
          (var newFilePath (tostring stringMaker))
          (imagePersistanceUtil:saveWithBatik (AbFile.createAbFile newFilePath) (. generatedBufferedImageArray (+ index 1)))
          (stringMaker:delete 0 (: stringMaker "length"))
          (: (: (: (stringMaker:append path) "append" IOS) "appendint" width) "append" (. (CanvasStrings.getInstance) "_PNG"))
          (set newFilePath (tostring stringMaker))
          (imagePersistanceUtil:saveWithBatik (AbFile.createAbFile newFilePath) (. generatedBufferedImageArray (+ index 1)))))
      (: (java_outer_self:getParent) "repaint")
      (values))))
        (if (not try_ok)
          (do
            (var e try_error)
            (if (not= (type e) "table")
              (do
                (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
            (logUtil:put java_outer_self.commonStrings.EXCEPTION self java_outer_self.commonStrings.RUN e))))
      (java_overload o "run" 0)
      o)) "start")
  (values))
(java_overload CreateIconImagesJPanel "process" 0)
(fn CreateIconImagesJPanel.getImageProcessorInput [self]
  self.imageProcessorInput)
(java_overload CreateIconImagesJPanel "getImageProcessorInput" 0)
(fn CreateIconImagesJPanel.setImageProcessorInput [self imageProcessorInput]
  (set self.imageProcessorInput imageProcessorInput))
(do
  (java_overload CreateIconImagesJPanel "setImageProcessorInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageProcessorInput"))))))
(fn CreateIconImagesJPanel.initComponents [self]
  (set self.aboveJButton (JButton.new))
  (self.aboveJButton:setText "Process")
  (self.aboveJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.aboveJButtonActionPerformed self) java_outer_self) "aboveJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createSequentialGroup) "addComponent" self.aboveJButton) "addGap" 0 335 (. (require "java.lang.Short") "MAX_VALUE"))))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addContainerGap") "addComponent" self.aboveJButton) "addContainerGap" 286 (. (require "java.lang.Short") "MAX_VALUE"))))
  (values))
(java_overload CreateIconImagesJPanel "initComponents" 0)
(fn CreateIconImagesJPanel.aboveJButtonActionPerformed [self evt]
  (self:process)
  (values))
(do
  (java_overload CreateIconImagesJPanel "aboveJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
CreateIconImagesJPanel

