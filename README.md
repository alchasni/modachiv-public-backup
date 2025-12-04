# Level-and-Achievements-System
Dont Starve Together Mod

1. BIN to SCML
2. ...\projects\dst modding\DSTmodutils\ktools> $ .\krane anim.bin build.bin output_dir
3. SCML to XML
4. common\Don't Starve Mod Tools\mod_tools> $ .\scml.exe "<scml file>" "<scml dir>\compiled"
5. PNG to TEX
6. \common\Don't Starve Mod Tools\mod_tools> $ .\png.exe "<png file>" "<png dir>\compiled"
7. XML to BIN (inside python)
8. "C:\Program Files (x86)\Steam\steamapps\common\Don't Starve Mod Tools\mod_tools\tools\scripts\buildanimation.py" "<xml zip>"
9. ONIFILE
10. ".\kanimal-cli.exe scml balloon_babypip_egg_0.png balloon_anim_anim.bytes balloon_babypip_egg_build.bytes"

add new
1. achievementdata
2. main_strings
3. achievfunctions
4. uidata
5. allachivevent / main_achivpostinits

add perk
1. perkdata
2. main_strings
3. balance ?
4. perkfunctions
5. rpc ?
6. uidata
7. main_initialize ?
8. allachivcoin / main_perkpostInits