<GameFile>
  <PropertyGroup Name="finger" Type="Node" ID="8d2e2a39-9c17-5d59-9e35-558ca81303d7" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="30" Speed="0.5833">
        <Timeline ActionTag="991204201" Property="RotationSkew">
          <ScaleFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="15" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="991204201" Property="FileData">
          <TextureFrame FrameIndex="0" Tween="False">
            <TextureFile Type="PlistSubImage" Path="pets/ui/common_shouzhi.png" Plist="pets/img_ui.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="15" Tween="False">
            <TextureFile Type="PlistSubImage" Path="pets/ui/common_shouzhi1.png" Plist="pets/img_ui.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="30" Tween="False">
            <TextureFile Type="PlistSubImage" Path="pets/ui/common_shouzhi1.png" Plist="pets/img_ui.plist" />
          </TextureFrame>
        </Timeline>
        <Timeline ActionTag="991204201" Property="BlendFunc">
          <BlendFuncFrame FrameIndex="0" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="15" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="30" Tween="False" Src="1" Dst="771" />
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="animation0" StartIndex="0" EndIndex="30">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="889" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="finger_1" ActionTag="991204201" Tag="890" IconVisible="False" LeftMargin="-17.3756008" RightMargin="-69.6243973" TopMargin="-7.2988" BottomMargin="-79.7012024" ctype="SpriteObjectData">
            <Size X="87" Y="87" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="26.1243992" Y="-36.2011986" />
            <Scale ScaleX="0.85" ScaleY="0.85" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="pets/ui/common_shouzhi.png" Plist="pets/img_ui.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>