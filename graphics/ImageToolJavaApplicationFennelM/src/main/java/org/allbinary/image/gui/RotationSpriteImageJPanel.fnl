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
;; package org.allbinary.image.gui
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var RotationSpriteImageJPanel {})
(tset package.loaded "org.allbinary.image.gui.RotationSpriteImageJPanel" RotationSpriteImageJPanel)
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
(var Graphics (java_lazy "java.awt.Graphics"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var RenderedImage (java_lazy "java.awt.image.RenderedImage"))
(var File (java_lazy "java.io.File"))
(var ImageIO (java_lazy "javax.imageio.ImageIO"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ImageJ2SERotationUtil (java_lazy "org.allbinary.media.image.ImageJ2SERotationUtil"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageProcessorInputCompositeInterface (java_lazy "org.allbinary.media.image.ImageProcessorInputCompositeInterface"))
(var ImageStrings (java_lazy "org.allbinary.media.image.ImageStrings"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var DefaultComboBoxModel (java_lazy "javax.swing.DefaultComboBoxModel"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JCheckBox (java_lazy "javax.swing.JCheckBox"))
(var JComboBox (java_lazy "javax.swing.JComboBox"))
(var JLabel (java_lazy "javax.swing.JLabel"))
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
(set RotationSpriteImageJPanel.__index RotationSpriteImageJPanel)
(set RotationSpriteImageJPanel.className "RotationSpriteImageJPanel")
(set RotationSpriteImageJPanel.javaClassName "org.allbinary.image.gui.RotationSpriteImageJPanel")
(setmetatable RotationSpriteImageJPanel {"__index" JPanel})
(set RotationSpriteImageJPanel.java_implements " ImageProcessorInputCompositeInterface ")
(do
  (set RotationSpriteImageJPanel.java_interfaces (fn []
      [ImageProcessorInputCompositeInterface])))
(fn RotationSpriteImageJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.imageStrings (ImageStrings.getInstance))
  (if (= self.imageProcessorInput nil)
    (do
      (set self.imageProcessorInput nil)))
  (if (= self.result nil)
    (do
      (set self.result nil)))
  (if (= self.generateJButton nil)
    (do
      (set self.generateJButton nil)))
  (if (= self.jLabel1 nil)
    (do
      (set self.jLabel1 nil)))
  (if (= self.jLabel2 nil)
    (do
      (set self.jLabel2 nil)))
  (if (= self.jLabel3 nil)
    (do
      (set self.jLabel3 nil)))
  (if (= self.jPanel1 nil)
    (do
      (set self.jPanel1 nil)))
  (if (= self.jPanel2 nil)
    (do
      (set self.jPanel2 nil)))
  (if (= self.jPanel3 nil)
    (do
      (set self.jPanel3 nil)))
  (if (= self.totalAngleJComboBox nil)
    (do
      (set self.totalAngleJComboBox nil)))
  (if (= self.totalFramesJComboBox nil)
    (do
      (set self.totalFramesJComboBox nil)))
  (if (= self.writeOverOriginalJCheckBox nil)
    (do
      (set self.writeOverOriginalJCheckBox nil))))
(fn RotationSpriteImageJPanel._jinit [self imageProcessorInput]
  (java_super_init JPanel self)
  (RotationSpriteImageJPanel._init_fields self)
  (self:initComponents)
  (set self.imageProcessorInput imageProcessorInput)
  self)
(fn RotationSpriteImageJPanel.new [...]
  (var self (setmetatable {} RotationSpriteImageJPanel))
  (RotationSpriteImageJPanel._jinit self ...)
  self)
(fn RotationSpriteImageJPanel.process [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and Thread.new (Thread.new)) (setmetatable {} {"__index" Thread})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var generatedBufferedImageArray nil)
      (var imageProcessorInput (java_outer_self:getImageProcessorInput))
      (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
      (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
        (var totalFrames (tostring (java_outer_self.totalFramesJComboBox:getSelectedItem)))
        (var totalAngle (tostring (java_outer_self.totalAngleJComboBox:getSelectedItem)))
        (set generatedBufferedImageArray (: (ImageJ2SERotationUtil.getInstance) "getRotatedImages" (. bufferedImageArray (+ index 1)) totalFrames totalAngle))
        (set java_outer_self.result (: (ImageJ2SERotationUtil.getInstance) "createSpriteImage" generatedBufferedImageArray))
        (: (java_outer_self:getParent) "repaint")
        (var file (. (imageProcessorInput:getFiles) (+ index 1)))
        (if (not (pick-values 1 (java_outer_self.writeOverOriginalJCheckBox:isSelected)))
          (do
            (var filePath (file:getAbsolutePath))
            (var extensionIndex (- (or (string.find filePath java_outer_self.imageStrings.PNG_EXTENSION 1 true) 0) 1))
            (set filePath (tostring (: (: (: (: (StringMaker.new) "append" (string.sub filePath (+ 0 1) extensionIndex)) "append" (. (CommonSeps.getInstance) "UNDERSCORE")) "append" "sprite") "append" java_outer_self.imageStrings.PNG_EXTENSION)))
            (logUtil:putF (.. ((. (require "allbinary_java") "to_string") "New File Path: ") ((. (require "allbinary_java") "to_string") filePath)) self java_outer_self.commonStrings.RUN)
            (set file (File.new filePath))))
        (var isWritten (ImageIO.write java_outer_self.result java_outer_self.imageStrings.PNG file))
        (logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "File: ") ((. (require "allbinary_java") "to_string") file))) ((. (require "allbinary_java") "to_string") " Wrote: "))) ((. (require "allbinary_java") "to_string") isWritten)) self java_outer_self.commonStrings.RUN)))))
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
(java_overload RotationSpriteImageJPanel "process" 0)
(fn RotationSpriteImageJPanel.initComponents [self]
  (set self.jPanel1 ((fn []
      (var java_outer_self self)
      (var o (or (and JPanel.new (JPanel.new)) (setmetatable {} {"__index" JPanel})))
      (fn o.paint [self graphics]
        (if (not (rawequal java_outer_self.result nil))
          (do
            (graphics:drawImage java_outer_self.result 0 0 (java_outer_self.result:getWidth nil) (java_outer_self.result:getHeight nil) nil))))
      (java_overload o "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))))
      o)))
  (set self.jPanel2 (JPanel.new))
  (set self.totalFramesJComboBox (JComboBox.new))
  (set self.jLabel1 (JLabel.new))
  (set self.generateJButton (JButton.new))
  (set self.totalAngleJComboBox (JComboBox.new))
  (set self.jLabel3 (JLabel.new))
  (set self.writeOverOriginalJCheckBox (JCheckBox.new))
  (set self.jPanel3 (JPanel.new))
  (set self.jLabel2 (JLabel.new))
  (var jPanel1Layout (GroupLayout.new self.jPanel1))
  (self.jPanel1:setLayout jPanel1Layout)
  (jPanel1Layout:setHorizontalGroup (: (jPanel1Layout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" 0 436 (. (require "java.lang.Short") "MAX_VALUE")))
  (jPanel1Layout:setVerticalGroup (: (jPanel1Layout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" 0 227 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.totalFramesJComboBox:setModel (DefaultComboBoxModel.new [(. (CommonPhoneStrings.getInstance) "FOUR") (. (CommonPhoneStrings.getInstance) "NINE") "18" "20" "36"]))
  (self.jLabel1:setText "Total Frames:")
  (self.generateJButton:setText "Generate")
  (self.generateJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateJButtonActionPerformed self) java_outer_self) "generateJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.totalAngleJComboBox:setModel (DefaultComboBoxModel.new ["360" "90"]))
  (self.totalAngleJComboBox:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.totalAngleJComboBoxActionPerformed self) java_outer_self) "totalAngleJComboBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel3:setText "Total Angle:")
  (self.writeOverOriginalJCheckBox:setText "Write Over Original")
  (var jPanel2Layout (GroupLayout.new self.jPanel2))
  (self.jPanel2:setLayout jPanel2Layout)
  (jPanel2Layout:setHorizontalGroup (: (jPanel2Layout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" (: (: (: (: (: (: (: (: (: (: (: (: (: (jPanel2Layout:createSequentialGroup) "add" 8 8 8) "add" self.jLabel1) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "RELATED")) "add" self.totalFramesJComboBox (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE")) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "RELATED")) "add" self.jLabel3) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "RELATED")) "add" self.totalAngleJComboBox (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE")) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "RELATED")) "add" self.writeOverOriginalJCheckBox) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "RELATED")) "add" self.generateJButton) "addContainerGap" (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel2Layout:setVerticalGroup (: (jPanel2Layout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" (: (: (: (: (: (: (jPanel2Layout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "BASELINE")) "add" self.jLabel1) "add" self.totalFramesJComboBox (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE")) "add" self.generateJButton) "add" self.totalAngleJComboBox (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE")) "add" self.jLabel3) "add" self.writeOverOriginalJCheckBox)))
  (self.jLabel2:setText "Results:")
  (var jPanel3Layout (GroupLayout.new self.jPanel3))
  (self.jPanel3:setLayout jPanel3Layout)
  (jPanel3Layout:setHorizontalGroup (: (jPanel3Layout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" (: (: (jPanel3Layout:createSequentialGroup) "add" self.jLabel2) "addContainerGap" 377 (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel3Layout:setVerticalGroup (: (jPanel3Layout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" self.jLabel2))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (: (layout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" (. (require "org.jdesktop.layout.GroupLayout") "TRAILING") self.jPanel2 (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "java.lang.Short") "MAX_VALUE")) "add" (: (: (: (layout:createSequentialGroup) "addContainerGap") "add" self.jPanel3 (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "java.lang.Short") "MAX_VALUE")) "addContainerGap")) "add" self.jPanel1 (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "java.lang.Short") "MAX_VALUE")))
  (layout:setVerticalGroup (: (layout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" (: (: (: (: (: (layout:createSequentialGroup) "add" self.jPanel2 (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE")) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "UNRELATED")) "add" self.jPanel3 (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE")) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "RELATED")) "add" self.jPanel1 (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "java.lang.Short") "MAX_VALUE"))))
  (values))
(java_overload RotationSpriteImageJPanel "initComponents" 0)
(fn RotationSpriteImageJPanel.generateJButtonActionPerformed [self evt]
  (self:process)
  (values))
(do
  (java_overload RotationSpriteImageJPanel "generateJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn RotationSpriteImageJPanel.totalAngleJComboBoxActionPerformed [self evt] nil)
(do
  (java_overload RotationSpriteImageJPanel "totalAngleJComboBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn RotationSpriteImageJPanel.getImageProcessorInput [self]
  self.imageProcessorInput)
(java_overload RotationSpriteImageJPanel "getImageProcessorInput" 0)
(fn RotationSpriteImageJPanel.setImageProcessorInput [self imageProcessorInput]
  (set self.imageProcessorInput imageProcessorInput))
(do
  (java_overload RotationSpriteImageJPanel "setImageProcessorInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageProcessorInput"))))))
RotationSpriteImageJPanel

