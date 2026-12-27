<GameFile>
  <PropertyGroup Name="explode_bookshelf" Type="Node" ID="cf20331a-85e5-5fbb-8672-f622801f9861" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="20" Speed="1">
        <Timeline ActionTag="10115185" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="20" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="10115185" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="0.8" Y="0.8">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="20" Tween="True" X="0.8" Y="0.8">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="10115185" Property="RotationSkew">
          <ScaleFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="20" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-17407639" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="-1" Y="1">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="20" Tween="True" X="-1" Y="1">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-17407639" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="20" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-17407639" Property="RotationSkew">
          <ScaleFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="20" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1898306132" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="-2" Y="-2">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="20" Tween="True" X="-2" Y="-2">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-1898306132" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="20" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1898306132" Property="RotationSkew">
          <ScaleFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="20" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1898306132" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="True" />
          <BoolFrame FrameIndex="20" Tween="False" Value="False" />
        </Timeline>
      </Animation>
      <ObjectData Name="Node" Tag="50" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="Node_1" ActionTag="-1898306132" Tag="56" IconVisible="True" LeftMargin="-2" RightMargin="2" TopMargin="2" BottomMargin="-2" ctype="SingleNodeObjectData">
            <Size X="0" Y="0" />
            <Children>
              <AbstractNodeData Name="Particle_2" ActionTag="10115185" Tag="54" IconVisible="True" ctype="ParticleObjectData">
                <Size X="0" Y="0" />
                <AnchorPoint ScaleX="0" ScaleY="0" />
                <Position X="0" Y="0" />
                <Scale ScaleX="0.8" ScaleY="0.8" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="Normal" Path="effect/particle/bookshelf_explosing.plist" Plist="" />
                <BlendFunc Src="770" Dst="772" />
              </AbstractNodeData>
              <AbstractNodeData Name="Particle_3" ActionTag="-17407639" Tag="55" IconVisible="True" LeftMargin="-1" RightMargin="1" TopMargin="-1" BottomMargin="1" ctype="ParticleObjectData">
                <Size X="0" Y="0" />
                <AnchorPoint ScaleX="0" ScaleY="0" />
                <Position X="-1" Y="1" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="Normal" Path="effect/particle/bookshelf_explosing_atlas.plist" Plist="" />
                <BlendFunc Src="770" Dst="772" />
              </AbstractNodeData>
            </Children>
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="-2" Y="-2" />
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