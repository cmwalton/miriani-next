# Miriani-Next Enhanced Gag System - Migration Plan

## Overview

This document outlines the comprehensive plan to migrate from the current binary "gag flavor text" system to a multi-level gag system with 4 progressive levels: **Beginner**, **Intermediate**, **Advanced**, and **Expert**.

## Categorization Principles

### BEGINNER (Pure Flavor Only)
**Philosophy**: New players learning the game mechanics
**Gag**: Only pure atmospheric flavor that adds no functional information
**Show**: All confirmations, results, and functional feedback

### INTERMEDIATE (Routine Confirmations)
**Philosophy**: Players comfortable with basic mechanics
**Gag**: Flavor + routine action confirmations (you know what you just did)
**Show**: Results, status updates, and important events

### ADVANCED (Operational Feedback)
**Philosophy**: Experienced players who know the systems well
**Gag**: Most operational feedback except critical results
**Show**: Only important results and alerts

### EXPERT (Sound-Only / VIPMUD-style)
**Philosophy**: Expert players relying primarily on audio
**Gag**: Even results (trust the sounds)
**Show**: ONLY critical safety alerts and errors

---

## LEVEL 1: BEGINNER GAGS (Pure Atmospheric Flavor)

### Ship Movement Flavor (30 triggers)

**Wormhole/Jumpgate Visual & Physical Effects:**
- ✓ `A bright flash of blue light floods the room as the starship travels through the wormhole.`
- ✓ `There is a brilliant flash of blue light as the ship emerges on the other side of the wormhole.`
- ✓ `The bright light vanishes as the starship emerges at the other side of the wormhole.`
- ✓ `The windows automatically dim as gate after gate becomes visible, each causing a brilliant flash...`
- ✓ `The starship vibrates violently as it nears the wormhole's event horizon.`
- ✓ `The starship vibrates violently as it nears the natural wormhole's event horizon.`
- ✓ `You hear the sounds of strained metal as the starship travels through the wormhole.`
- ✓ `The starship shakes violently as it continues through the wormhole.`
- ✓ `You are suddenly jarred as the ship begins rapid deceleration.`
- ✓ `You feel the sudden pull of acceleration as the starship's relativity drive kicks in...`
- ✓ `You feel a mild vibration as the ship nears the active jumpgate.`

**Drive Sound Effects (duplicating audio):**
- ✓ `You hear a gentle pulsing sound as the starship begins a wavewarp/wormhole/subwarp/slip.`
- ✓ `You hear a high pitched whine as the starship's bias drive spools up.`
- ✓ `The sound of the relativity drive echoes through the room as it propels the ship towards space.`
- ✓ `The sounds of the relativity drive calm as the starship completes its final maneuver into space.`
- ✓ `The deck beneath you vibrates slightly as the relativity drive begins accelerating...` (ALREADY GAGGED)
- ✓ `The sounds of the relativity drive slowly cease as the starship comes to a halt.` (ALREADY GAGGED)
- ✓ `With a sharp lurch, the starship completes its intrasector slip/wavewarp.`
- ✓ `The vibration diminishes as the starship completes its subwarp.`
- ✓ `You feel mild acceleration as the ship descends/moves toward...`
- ✓ `The mild vibration of acceleration eases off and is replaced by the firm pull of...` (landing)
- ✓ `The experience abruptly ends as the starship exits from the companion jumpgate...`

**Bias Drive Nausea:**
- ✓ `A wave of nausea comes over you as gravity around the ship is twisted and bent.`
- ✓ `The feeling of nausea passes as the starship moves rapidly.`

**Power/System Hums:**
- ✓ `You notice a faint hum begin to emanate from nowhere in particular as the starship's systems begin to power up.`
- ✓ `You suddenly become aware of a decrease in noise as the ship's systems shut down...`

**Solar Panels:**
- ✓ `You hear a mechanical whine as the ship's solar panels orient themselves toward a star/return to previous positions.` (ALREADY GAGGED)

**Hull Stress:**
- ✓ `The starship vibrating/shudders violently as the hum picks up in intensity...` (hull stress)
- ✓ `You hear several clinking/booming/buzzing/screeching/zapping sounds...` (repair sounds)

**Salvaging Flavor:**
- ✓ `You hear a thunk as a salvaging line is deployed into space. You watch as the line slowly winds its way...` (ALREADY GAGGED)
- ✓ `You watch as the salvage lines slowly wind their way to what might be several pieces of debris...` (NEW - from gag_levels.lua)
- ✓ `You detect a faint thrumming as the ship reorients itself.` (NEW - from gag_levels.lua)
- ✓ `The gentle hum of the ship's engines momentarily amplifies...` (NEW - from gag_levels.lua)
- ✓ `You hear the occasional ping of objects impacting the hull...` (NEW - from gag_levels.lua)

### Combat Flavor (5 triggers)

**Weapon System Hums:**
- ✓ `You hear a gentle hum begin to fade as the weapons power up/down.`

**Laser Reflector:**
- ✓ `You hear a mechanical whine as the laser reflectors reorient themselves.`

**Visual Effects:**
- ✓ `The room is filled with a light as the laser turrets are fired.` (PART of combo trigger)
- ✓ `The room is bathed in brilliant light as the ship's laser turrets fire alternating patterns of festive color.`

**Weapon Sounds:**
- ✓ `You hear a thunk as a chunk of charged weapons-grade bardenium is fired from the ship's cannons.`

### Vehicle/Atmospheric Flavor (10 triggers)

**Movement Sensations:**
- ✓ `You feel a floating sensation as the craft moves through the water.`
- ✓ `The craft comes to a halt, a plume of bubbles surrounding it before dissipating.`
- ✓ `The vehicle shudders violently as it makes contact with the topmost gas clouds.`
- ✓ `The craft manages to stabilize itself and break free from the whirlpool.`
- ✓ `A bubble in the vicinity bursts and you hear the engines strain to keep the craft on course.`
- ✓ `The craft makes a tremendous splash as it lands in the planet's watery atmosphere...`
- ✓ `You feel the pull of acceleration as the craft navigates/begins descending through the atmosphere.`
- ✓ `The pull of acceleration eases off as the craft completes its maneuvering/descent.`
- ✓ `You hear a sharp whine as the vehicle accelerates through the...`
- ✓ `You are thrown back against your seat as the craft hits an air pocket in the atmosphere...`
- ✓ `The heavy vibration of the running engine ceases as the vehicle glides out of the top levels...`

**Weapon Recoil:**
- ✓ `The room shudders violently from the recoil as the automatic weapons begin/continue firing.`

### Miscellaneous Flavor (4 triggers)

**Lore Computer:**
- ✓ `LoreTech Personal Lore Computer - [header]`

**Peering:**
- ✓ `You peer [direction] and see...` (ellipsis)

**Horizontal Lines:**
- ✓ `-------` (separator lines)

**Keep-Alive:**
- ✓ `#$#keep_alive` and `#$#hjelp` (protocol messages)

**BEGINNER TOTAL: ~50 triggers**

---

## LEVEL 2: INTERMEDIATE GAGS (Routine Confirmations)

### Ship Operations Confirmations (15 triggers)

**Airlock/Entry:**
- ✓ `A chime sounds, indicating that somebody has entered the airlock.`
- ✓ `The hatch acknowledges your key and unlocks, allowing you to... through.`

**Blast Doors:**
- ✓ `A mechanical groan permeates the room as a heavy blast door begins to slide/move...` (ALREADY GAGGED)
- ✓ `A mechanical groan gradually subsides as the blast door locking mechanisms click...` (ALREADY GAGGED)

**Duct Access:**
- ✓ `You lift a small panel and crawl through the resulting opening, emerging in the starship's network of ducts...`

**Navigation:**
- ✓ `A destination appears on the ship's navigation controls: [destination].` (ALREADY GAGGED - from ship.lua line 885)
- ✓ `You instruct the computer to calculate the distance between your current galactic coordinates...`

**Salvaging Actions:**
- ✓ `You instruct the computer to begin scanning for debris.` (NEW - from gag_levels.lua)
- ✓ `The computer announces, "Salvage line energy emitters linked. Beginning salvage sweep..."` (NEW - from gag_levels.lua)
- ✓ `You hear [X] thunks as salvage lines are simultaneously deployed into space.` (ALREADY GAGGED)
- ✓ `The computer reports the starship is headed for [location]. The computer estimates...` (NEW - from gag_levels.lua)
- ✓ `You hear the sounds of the atmospheric scoop activating.`

**Cargo Transfer:**
- ✓ `You hear several loud thuds as cargo is transferred from the ship.`
- ✓ `The noises coming from the storage room gradually cease...` (transfer completion)
- ✓ `You hear the bustle of activity from the ship's cargo hold...` (various transfer sounds)

**Ship Being Hauled:**
- ✓ `You hear a loud clang as robotic arms seize the ship and transport it to the...`

### Movement Confirmations (3 triggers)

- ✓ `You hitch up [clothing] and begin laboriously walking toward [room]...` (NEW - from gag_levels.lua)
- ✓ `You stride/walk/run/hurry/etc [direction] to [room].` (NEW - from gag_levels.lua)
- ✓ `You've arrived at [room].` (NEW - from gag_levels.lua)

### Communication Confirmations (7 triggers)

**PA System:**
- ✓ `You press a small button mounted on the wall and [speak]...` (your PA announcements)
- ✓ `[Name]'s voice comes over the intercom, [action], "[message]"` (others' PA)
- ✓ `[Name] [emote] over the intercom.`
- ✓ `[Action] into a small microphone mounted on the wall.`
- ✓ `You [emote] into a small microphone and listen as it is played through the ship's external PA.`

**Shouts:**
- ✓ `[Name/You] shout/yell/holler, "[message]"` (gagged, replaced with sound)

**Meta Frequency Transmissions:**
- ✓ `[Frequency X.XX | Name] [Name] transmits, "[message]"` (gagged, replaced with sound)

### Vehicle Operations (3 triggers)

- ✓ `You flip a conveniently placed switch, powering up/down the vehicle's systems.`
- ✓ `You hear scrapes and scratching coming from the storage compartment as debris is transferred.`
- ✓ `A series of drones lift canisters of atmospheric debris and cart them off.`

### Archaeology (1 trigger)

- ✓ `You press a small button on the side of [scanner] and begin directing it toward several likely locations.`

### Miscellaneous (1 trigger)

- ✓ `You make a selection on a [X] Lore computer.`

**INTERMEDIATE TOTAL: ~30 triggers**

---

## LEVEL 3: ADVANCED GAGS (Operational Feedback)

### Combat Notifications (8 triggers)

**Other Ships Fighting:**
- ✓ `[Ship A] has fired at [Ship B].` (sector combat - not involving you)

**Laser Turret Firing:**
- ✓ `The ship jerks slightly as its turrets are fired.` (your ship - you already gave the command)

**Weapon Reloading:**
- ✓ `You hear several scraping sounds as bardenium is transferred from the ship's storage to the cannons.`

**Special Weapons:**
- ✓ `You hear an oscillating discordant sound... as an energy packet is fired from the starship's CDP launcher.`
- ✓ `You hear a crackling burst of sound as an immobilization pulse builds up...`
- ✓ `You hear a loud popping sound as a disarmament pulse is fired.`

**Weapon Status Check:**
- ✓ `You take a quick glance at [weapon], noting that the effective stun power is [X]...` (weapon check output)

**Enemy Coordinates Display:**
- ✓ `[Target]: (X, Y, Z)` (coordinate display for focused/locked targets)

### Computer Messages (4 triggers)

**Computer Announcements:**
- ✓ `The computer announces/reports "..." ` (most computer announcements - keep critical ones!)

**Invalid Input:**
- ✓ `Invalid coordinates. Range: (1, 1, 1) to (20, 20, 20)...`

**Scan Headers:**
- ✓ `Objects    Direction    Lightyears    Coordinates` (long-range scan header)

### Communication (7 triggers)

**Admin Messages:**
- ✓ `[Admin Message]: [message]` (private admin messages - keep visible for moderation)

**Auction Service:**
- ✓ `[Private | Auction Service] Auction Service transmits, "[Name] has bid [X] credits on auction [ID]..."` (auction notifications)

**Private Messages:**
- ✓ `[Private | Name] [message]` (private messages - replaced with sound, can read from buffer)

**Public Channels:**
- ✓ `[Newbie/Chatter/Design/OOC/General/Short-range]: [message]` (public channels - replaced with sound)

**ROOC/SOOC:**
- ✓ `[ [Name] shatters immersion [scope] and "[message]" ]`

**Long-range/Sector Communication:**
- ✓ `Via general sector communication, [message]`
- ✓ `Via long-range communication, [Name] broadcasts: "[message]"`

**Starship Relay:**
- ✓ `[Starship | Ship Name] [message]`

### Archaeology (3 triggers)

- ✓ `A level [X] archaeological dig site scanner indicates/reports that you should move to/there is an object [direction].` (with calculations)
- ✓ `A level [X] archaeological dig site scanner indicates that nothing is buried nearby.` (negative result)
- ✓ `A level [X] archaeological dig site scanner indicates that there is an artifact buried approximately [X] feet beneath the surface.`

### Asteroid Mining (1 trigger)

- ✓ `You pull a cord out of a bulky diagnostic device and plug it into an available port on [equipment].`

### Airlock Cycling (2 triggers)

- ✓ `A small light on the airlock control panel turns from red to yellow. The faint hiss of air can be heard entering/exiting the airlock.`
- ✓ `The hiss of air slowly fades away into nothingness, and the yellow light becomes green.`

**ADVANCED TOTAL: ~25 triggers**

---

## LEVEL 4: EXPERT GAGS (Sound-Only Mode)

### Salvaging Results

- ✓ `The computer announces, "[X] pieces of debris salvaged. Scans reveal the debris to be..."` (NEW - from gag_levels.lua)
- ✓ `no nearby debris.` (NEW - from gag_levels.lua)

### Combat Results

**Being Hit:**
- ✓ `This starship has been hit by [weapon/ship].` (you hear the impact sound)

**Enemy Lock Warning:**
- ✓ `[Ship/Entity] has a lock on this starship.` (you hear the lock sound)

### Alarm/Alert Lights

- ✓ `A loud klaxon sounds as [color] lights flash overhead.` (you hear the klaxon)

**EXPERT TOTAL: ~5 triggers**

---

## CRITICAL ALERTS - NEVER GAGGED (At Any Level)

These messages should ALWAYS remain visible because they require immediate player action:

### Life-Threatening Combat

- ✓ `An insectoid creature crouches low to the ground and hisses, expelling a large quantity of acidic compound at YOU.` (praelor acid attack on YOU)
- ✓ `You hear a strange shrieking sound from the [location].` (praelor nearby - if within same room)
- ✓ `You hear a worryingly wet sounding explosion from [location].` (praelor death nearby)

### Ship Critical Status

- ✓ `The overhead lights dim for a moment before returning to normal.` (fuzzy damage - ALREADY has trigger that plays sound)
- ✓ Hull breach warnings (if any exist)
- ✓ Power failure warnings (if any exist)

### External PA Relay

- ✓ `A [message] from [location] is piped through the ship's intercom from the external PA.` (keep for docking/spaceport announcements)
- ✓ `From a large speaker on [location], you hear [message]` (planet/station announcements)

---

## Migration Strategy

### Phase 1: File Reorganization
1. Create new categorized files:
   - `gag_level_1_beginner.lua` (50 triggers)
   - `gag_level_2_intermediate.lua` (30 triggers)
   - `gag_level_3_advanced.lua` (25 triggers)
   - `gag_level_4_expert.lua` (5 triggers)

2. Move triggers from existing files into new categorized files
3. Update each trigger's `group` attribute to match its level

### Phase 2: Function Updates
1. Modify `set_gag_level()` function to handle cumulative enabling
2. Ensure backwards compatibility with existing "gag flavor text" option
3. Add migration code to convert old setting to new system

### Phase 3: Config Menu Integration
1. Update options.lua to add gag_level enum (DONE)
2. Update config menu help text
3. Add informational message on first load explaining new system

### Phase 4: Documentation
1. Update GAG_LEVELS_GUIDE.txt with comprehensive examples
2. Create MIGRATION_NOTES.txt for users upgrading
3. Add in-game help command: `next:gag help`

### Phase 5: Testing
1. Test each level independently
2. Test level transitions
3. Test with all activity types (combat, salvaging, mining, archaeology)
4. Verify critical alerts never gag

---

## Backwards Compatibility

**Option A: Deprecate Old System**
- Remove "Reduce spam by gagging flavored text" option
- Auto-migrate users: "yes" → "intermediate", "no" → "off"

**Option B: Dual System (Recommended)**
- Keep "Reduce spam by gagging flavored text" as master switch
- If set to "no", force gag_level to "off" and disable level selection
- If set to "yes", allow level selection
- This provides gradual migration path

---

## Implementation Checklist

- [ ] Create 4 new gag level Lua files
- [ ] Move/copy triggers from existing files with proper group assignments
- [ ] Update init.lua to load new files
- [ ] Modify set_gag_level() for cumulative enabling
- [ ] Add backwards compatibility logic
- [ ] Update config menu with detailed descriptions
- [ ] Create user documentation
- [ ] Test all 4 levels across all activities
- [ ] Create in-game help command
- [ ] Add migration notice on first load

---

## Estimated Impact

**Total Triggers Managed**: 110+
**Files Modified**: 8 core Lua files
**New Files Created**: 4 gag level files + 2 documentation files
**User-Visible Changes**:
- New "Output Gag Level" config option with 5 choices
- New `next:gag [level]` command
- Improved granularity over what gets gagged
- Better experience for both new and veteran players

---

## Questions for Review

1. **Categorization**: Do the level assignments make sense? Should anything move between levels?
2. **Critical Alerts**: Are there other messages that should NEVER be gagged?
3. **Backwards Compatibility**: Should we deprecate the old system or run dual systems?
4. **Default Level**: What should the default be for new users? (Currently: "off")
5. **Admin/OOC Messages**: Should admin messages and OOC be gagged at Advanced level, or kept visible?

---

## Next Steps

After review and approval:
1. Implement file reorganization
2. Test each level thoroughly
3. Deploy to Enhanced version
4. Gather user feedback
5. Iterate based on feedback
