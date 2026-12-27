<GameFile>
  <PropertyGroup Name="TutorialHand" Type="Node" ID="4200caeb-a94b-527b-81bf-8ad267294a8f" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="215" Speed="0.5" ActivedAnimationName="click">
        <Timeline ActionTag="-373511122" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="2" />
          </PointFrame>
          <PointFrame FrameIndex="31" Tween="True" X="60" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="33" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="45" Tween="True" X="0" Y="0">
            <EasingData Type="2" />
          </PointFrame>
          <PointFrame FrameIndex="76" Tween="True" X="-60" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="78" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="90" Tween="True" X="0" Y="0">
            <EasingData Type="2" />
          </PointFrame>
          <PointFrame FrameIndex="121" Tween="True" X="0" Y="60">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="123" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="135" Tween="True" X="0" Y="0">
            <EasingData Type="2" />
          </PointFrame>
          <PointFrame FrameIndex="166" Tween="True" X="0" Y="-60">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="168" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="180" Tween="True" X="0" Y="0">
            <EasingData Type="2" />
          </PointFrame>
          <PointFrame FrameIndex="185" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="194" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="195" Tween="True" X="-2.05" Y="-1.98">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="207" Tween="True" X="-2.05" Y="-1.98">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="208" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="215" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-373511122" Property="FileData">
          <TextureFrame FrameIndex="185" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/new/common_shouzhi.png" Plist="images/img_new.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="194" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/new/common_shouzhi.png" Plist="images/img_new.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="195" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/new/common_shouzhi1.png" Plist="images/img_new.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="207" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/new/common_shouzhi1.png" Plist="images/img_new.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="208" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/new/common_shouzhi.png" Plist="images/img_new.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="215" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/new/common_shouzhi.png" Plist="images/img_new.plist" />
          </TextureFrame>
        </Timeline>
        <Timeline ActionTag="-373511122" Property="BlendFunc">
          <BlendFuncFrame FrameIndex="185" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="194" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="195" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="207" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="208" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="215" Tween="False" Src="1" Dst="771" />
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="right" StartIndex="0" EndIndex="45">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="left" StartIndex="45" EndIndex="90">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="up" StartIndex="90" EndIndex="135">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="down" StartIndex="135" EndIndex="180">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="click" StartIndex="185" EndIndex="215">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="48" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="common_shouzhi_1" ActionTag="-373511122" Tag="49" IconVisible="False" LeftMargin="-3.3499999" RightMargin="-63.6500015" TopMargin="-3.5599999" BottomMargin="-85.4400024" ctype="SpriteObjectData">
            <Size X="67" Y="89" />
            <AnchorPoint ScaleX="0.05" ScaleY="0.96" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/new/common_shouzhi.png" Plist="images/img_new.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>