<GameFile>
  <PropertyGroup Name="lamp" Type="Node" ID="6f37a4fc-056b-5e07-89de-cc3cf25732c8" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="20" Speed="1" ActivedAnimationName="turn_on">
        <Timeline ActionTag="-2022009744" Property="FileData">
          <TextureFrame FrameIndex="0" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_candy/lamp_off.png" Plist="images/plist/img_candy.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="20" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_candy/lamp.png" Plist="images/plist/img_candy.plist" />
          </TextureFrame>
        </Timeline>
        <Timeline ActionTag="-2022009744" Property="BlendFunc">
          <BlendFuncFrame FrameIndex="0" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="20" Tween="False" Src="1" Dst="771" />
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="turn_on" StartIndex="20" EndIndex="50">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="112" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="lamp" ActionTag="-2022009744" Tag="152" IconVisible="False" LeftMargin="-37" RightMargin="-37" TopMargin="-38.5" BottomMargin="-38.5" ctype="SpriteObjectData">
            <Size X="74" Y="77" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/lamp_off.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>