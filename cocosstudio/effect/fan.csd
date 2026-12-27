<GameFile>
  <PropertyGroup Name="fan" Type="Node" ID="22458fae-38dc-5ce6-9295-169f543f5b0d" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="160" Speed="1" ActivedAnimationName="normal">
        <Timeline ActionTag="172185355" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="0.2068" Y="3.1947">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="160" Tween="True" X="0.2068" Y="3.1947">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="172185355" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="160" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="172185355" Property="RotationSkew">
          <ScaleFrame FrameIndex="0" Tween="True" X="-44" Y="-44">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="80" Tween="True" X="-14" Y="-14">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="160" Tween="True" X="-44" Y="-44">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-459382003" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="1.0686001" Y="4.5433998">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="160" Tween="True" X="1.0686001" Y="4.5433998">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-459382003" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="160" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-459382003" Property="RotationSkew">
          <ScaleFrame FrameIndex="0" Tween="True" X="-44" Y="-44">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="80" Tween="True" X="-14" Y="-14">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="160" Tween="True" X="-44" Y="-44">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="160">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="206" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="bg" ActionTag="1486390348" Tag="207" IconVisible="False" LeftMargin="-76" RightMargin="-76" TopMargin="-80.5" BottomMargin="-80.5" ctype="SpriteObjectData">
            <Size X="152" Y="161" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="temp/fan/fan_bg.png" Plist="temp/img_temp.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="pivot" ActionTag="657712769" Tag="210" IconVisible="True" RotationSkewX="0" RotationSkewY="-0.001" LeftMargin="-6.9197001" RightMargin="6.9197001" TopMargin="4.9063001" BottomMargin="-4.9063001" ctype="SingleNodeObjectData">
            <Size X="0" Y="0" />
            <Children>
              <AbstractNodeData Name="h2" ActionTag="172185355" Tag="209" IconVisible="False" RotationSkewX="-44" RotationSkewY="-44" LeftMargin="-30.2376995" RightMargin="-22.7623005" TopMargin="-24.6973" BottomMargin="-28.3027" ctype="SpriteObjectData">
                <Size X="53" Y="53" />
                <AnchorPoint ScaleX="0.5744" ScaleY="0.5943" />
                <Position X="0.2068" Y="3.1947" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="temp/fan/fan_hand2.png" Plist="temp/img_temp.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="h1" ActionTag="-459382003" Tag="208" IconVisible="False" RotationSkewX="-44" RotationSkewY="-44" LeftMargin="-21.5790997" RightMargin="-32.4208984" TopMargin="-36.6230011" BottomMargin="-17.3770008" ctype="SpriteObjectData">
                <Size X="54" Y="54" />
                <AnchorPoint ScaleX="0.4194" ScaleY="0.4059" />
                <Position X="1.0686001" Y="4.5433998" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="temp/fan/fan_hand1.png" Plist="temp/img_temp.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
            </Children>
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="-6.9197001" Y="-4.9063001" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>