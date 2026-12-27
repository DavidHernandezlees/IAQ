<GameFile>
  <PropertyGroup Name="ani_mark_top" Type="Node" ID="08d5c905-845d-5b82-869a-0139de1074e7" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="60" Speed="1">
        <Timeline ActionTag="-211024397" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="0" Y="55">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="30" Tween="True" X="0" Y="70">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="60" Tween="True" X="0" Y="55">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-211024397" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="0.7" Y="0.7">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="0.7" Y="0.7">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="60" Tween="True" X="0.7" Y="0.7">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-211024397" Property="RotationSkew">
          <ScaleFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="60" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="animation0" StartIndex="0" EndIndex="60">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="49" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="level_indicator_1" ActionTag="-211024397" Tag="50" IconVisible="False" LeftMargin="-76" RightMargin="-76" TopMargin="-156" BottomMargin="-46" ctype="SpriteObjectData">
            <Size X="152" Y="202" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="55" />
            <Scale ScaleX="0.7" ScaleY="0.7" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/map/level_indicator.png" Plist="images/plist/map.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>