<GameFile>
  <PropertyGroup Name="bomb_0" Type="Node" ID="15ab361c-638c-5b63-91d6-7595077d4321" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="130" Speed="1">
        <Timeline ActionTag="-1718470780" Property="Position">
          <PointFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="70" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="130" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-1718470780" Property="Scale">
          <ScaleFrame FrameIndex="10" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="70" Tween="True" X="1.03" Y="1.03">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="130" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1718470780" Property="RotationSkew">
          <ScaleFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="70" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="130" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1718470780" Property="Alpha">
          <IntFrame FrameIndex="10" Tween="True" Value="255">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="70" Tween="True" Value="255">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="130" Tween="True" Value="255">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
        <Timeline ActionTag="-719281730" Property="Position">
          <PointFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-719281730" Property="Scale">
          <ScaleFrame FrameIndex="10" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="70" Tween="True" X="1.05" Y="1.05">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="130" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-719281730" Property="RotationSkew">
          <ScaleFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="130" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-719281730" Property="Alpha">
          <IntFrame FrameIndex="10" Tween="True" Value="0">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="70" Tween="True" Value="81">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="130" Tween="True" Value="0">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
        <Timeline ActionTag="-1494469400" Property="Position">
          <PointFrame FrameIndex="10" Tween="True" X="20" Y="12">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-1494469400" Property="BlendFunc">
          <BlendFuncFrame FrameIndex="10" Tween="False" Src="770" Dst="1" />
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="10" EndIndex="130">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="35" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="block_bomb_1" ActionTag="-1718470780" Tag="161" IconVisible="False" LeftMargin="-35" RightMargin="-35" TopMargin="-35" BottomMargin="-35" ctype="SpriteObjectData">
            <Size X="70" Y="70" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/block_bomb_0.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="Sprite_2" ActionTag="-719281730" Tag="162" IconVisible="False" Alpha="0" LeftMargin="-35" RightMargin="-35" TopMargin="-35" BottomMargin="-35" ctype="SpriteObjectData">
            <Size X="70" Y="70" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/block_bomb_0.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="1" />
          </AbstractNodeData>
          <AbstractNodeData Name="Particle_1" ActionTag="-1494469400" Tag="163" IconVisible="True" LeftMargin="20" RightMargin="-20" TopMargin="-12" BottomMargin="12" ctype="ParticleObjectData">
            <Size X="0" Y="0" />
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="20" Y="12" />
            <Scale ScaleX="1.5" ScaleY="1.5" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="Normal" Path="effect/particle/bomb_init_left_corner.plist" Plist="" />
            <BlendFunc Src="1" Dst="1" />
          </AbstractNodeData>
          <AbstractNodeData Name="Particle_2" ActionTag="-1326741902" Tag="24" IconVisible="True" TopMargin="25" BottomMargin="-25" ctype="ParticleObjectData">
            <Size X="0" Y="0" />
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="0" Y="-25" />
            <Scale ScaleX="1" ScaleY="0.64" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="Normal" Path="effect/particle/particle_init_bomb_bg.plist" Plist="" />
            <BlendFunc Src="770" Dst="1" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>