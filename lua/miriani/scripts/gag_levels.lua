-- Enhanced Gag Levels System for Miriani-Next
-- Provides beginner/intermediate/advanced/expert gagging levels
-- Author: Enhanced by Claude for better debris salvaging experience

-- This file defines triggers organized into 4 gag level groups:
-- gag_beginner: Only hides pure flavor text (most visible)
-- gag_intermediate: Hides flavor + routine confirmations
-- gag_advanced: Hides almost everything except results
-- gag_expert: Hides everything except critical alerts (VIPMUD-style)

ImportXML([=[
<triggers>

<!-- ============================================ -->
<!-- BEGINNER LEVEL GAGS (Pure Flavor Text Only) -->
<!-- ============================================ -->

  <!-- Ship Movement Flavor -->
  <trigger
   enabled="y"
   group="gag_beginner"
   match="^You detect a faint thrumming as the ship reorients itself\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

  <trigger
   enabled="y"
   group="gag_beginner"
   match="^The gentle hum of the ship's engines momentarily amplifies as the starship moves through space\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

  <trigger
   enabled="y"
   group="gag_beginner"
   match="^You hear the occasional ping of objects impacting the hull as the starship moves through space\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

  <!-- Salvaging Flavor Text -->
  <trigger
   enabled="y"
   group="gag_beginner"
   match="^You watch as the salvage lines slowly wind their way to what might be several pieces of debris, projecting an energy net around them before carefully making their way back to the ship\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

<!-- ===================================================== -->
<!-- INTERMEDIATE LEVEL GAGS (Routine Confirmations) -->
<!-- ===================================================== -->

  <!-- Debris Salvaging Confirmations -->
  <trigger
   enabled="y"
   group="gag_intermediate"
   match="^You instruct the computer to begin scanning for debris\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

  <trigger
   enabled="y"
   group="gag_intermediate"
   match="^The computer announces, \"Salvage line energy emitters linked\. Beginning salvage sweep\.\.\.\"\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

  <!-- Ship Navigation Announcements -->
  <trigger
   enabled="y"
   group="gag_intermediate"
   match="^A destination appears on the ship's navigation controls: .+\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

  <trigger
   enabled="y"
   group="gag_intermediate"
   match="^The computer reports the starship is headed for .+ \(.+\)\. The computer estimates approximately \d+ seconds? until arrival at the destination at current relativity drive speed\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

  <!-- Movement Flavor Text -->
  <trigger
   enabled="y"
   group="gag_intermediate"
   match="^You hitch up .+ and begin laboriously walking toward .+\.\.\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

  <trigger
   enabled="y"
   group="gag_intermediate"
   match="^You (?:stride|walk|run|hurry|rush|amble|saunter|march) \w+ to .+\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

  <trigger
   enabled="y"
   group="gag_intermediate"
   match="^You've arrived at .+\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

<!-- ============================================== -->
<!-- ADVANCED LEVEL GAGS (Hide Most Output) -->
<!-- ============================================== -->

  <!-- Currently Advanced keeps results visible, so no triggers here yet -->
  <!-- Results like "Seven pieces of debris salvaged..." stay visible -->
  <!-- Edge cases like "no nearby debris" stay visible -->

<!-- ================================================== -->
<!-- EXPERT LEVEL GAGS (Sound-Only, VIPMUD-style) -->
<!-- ================================================== -->

  <!-- Gag even the results at expert level -->
  <trigger
   enabled="y"
   group="gag_expert"
   match="^The computer announces, \".+ pieces? of debris salvaged\. Scans reveal the debris to be .+\.\"\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

  <trigger
   enabled="y"
   group="gag_expert"
   match="^no nearby debris\.$"
   regexp="y"
   omit_from_output="y"
   sequence="100"
  >
  </trigger>

</triggers>
]=])
