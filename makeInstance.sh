#!/bin/sh
###############################################################################
## COPYRIGHT (C) 2020-2026 NEW ENTITY OPERATIONS INC. ALL RIGHTS RESERVED
## INSTANCE: makeInstance.sh
## OVERVIEW: Set the instance to default New Entity AI contexts
## License: MIT
###############################################################################

## Default path
PATH_LINDENLOCK="/run/virtual/local/lindenlock/ARCHIVE"

## Provide generic perms
p1=750
p2=3070
p3=3550
p4=070
p5=3050
p6=770
p7=700
p8=570
p9=755
p10=644
p11=070
p12=050
p13=550

## Groups
GROUP_ADULT=adult
GROUP_HTTP=http
GROUP_LOGGER=logger
GROUP_MEDIA=media
GROUP_MEDIA_RESTRICTED=mediarestricted
GROUP_OPENPACKAGER=openpackager
GROUP_ORE=ore
GROUP_REALMLEADER=realmleader
GROUP_ROOT=root
GROUP_STANDARD=standard

## Users
USER_HTTP=http
USER_NOBODY=nobody
USER_REALMLEADER=realmleader
USER_ROOT=root
USER_STANDARD=standard

## Generic scaffold (as root)
## 1=premissions, 2=user, 3=group, 4=path
scaffoldBuild() {
 ## generic chown
 chown {1} "{4}"
 ## generic chmod
 chmod "{2}":"{3}" "{4}"
}

## Stack
stackMake() {
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}"
 scaffoldBuild ${p2} "${USER_NOBODY}" "${GROUP_ADULT}" "${PATH_LINDENLOCK}/ADULT"
 scaffoldBuild ${p3} "${USER_ROOT}" "${GROUP_LOGGER}" "${PATH_LINDENLOCK}/LOG"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_LOGGER}" "${PATH_LINDENLOCK}/LOG/DUMP"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_LOGGER}" "${PATH_LINDENLOCK}/LOG/DUMP/SERVER"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_LOGGER}" "${PATH_LINDENLOCK}/LOG/DUMP/CONTACTS"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_LOGGER}" "${PATH_LINDENLOCK}/LOG/DUMP/INFORMATION"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_LOGGER}" "${PATH_LINDENLOCK}/LOG/DUMP/SECURITY"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_LOGGER}" "${PATH_LINDENLOCK}/LOG/DUMP/Z_SORT"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_LOGGER}" "${PATH_LINDENLOCK}/LOG/DUMP/SUMMARY"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_LOGGER}" "${PATH_LINDENLOCK}/LOG/DUMP/ROUTER"
 scaffoldBuild ${p9} "${USER_ROOT}" "${GROUP_LOGGER}" "${PATH_LINDENLOCK}/LOG/KEY"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/SRV"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/SRV/branch"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/SRV/archive"
 scaffoldBuild ${p10} "${USER_ROOT}" "${GROUP_ROOT}" "${PATH_LINDENLOCK}/SRV/perms.slug"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/USR"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/USR/branch"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/USR/archive"
 scaffoldBuild ${p10} "${USER_ROOT}" "${GROUP_ROOT}" "${PATH_LINDENLOCK}/USR/perms.slug"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/VAR"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/VAR/branch"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/VAR/archive"
 scaffoldBuild ${p10} "${USER_ROOT}" "${GROUP_ROOT}" "${PATH_LINDENLOCK}/VAR/perms.slug"
 scaffoldBuild ${p12} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/VOIDZONE"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/VOIDZONE/MALWARE"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/VOIDZONE/VIRUS"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/VOIDZONE/RECOVERY_AREA"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/VOIDZONE/RECOVERY_AREA/AAA_TOPICS"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/VOIDZONE/RECOVERY_AREA/RRR_RECOVERY"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/VOIDZONE/RECOVERY_AREA/ZZZ_DEPRECATED"
 scaffoldBuild ${p6} "${USER_ROOT}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/MUSIC"
 scaffoldBuild ${p5} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED"
 scaffoldBuild ${p5} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Webcam"
 scaffoldBuild ${p11} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Webcam/Photo"
 scaffoldBuild ${p11} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Webcam/Video"
 scaffoldBuild ${p5} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Torrent_Rules"
 scaffoldBuild ${p5} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Torrents"
 scaffoldBuild ${p5} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/phone"
 scaffoldBuild ${p5} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Downloads"
 scaffoldBuild ${p5} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Capture"
 scaffoldBuild ${p11} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Capture/vlc"
 scaffoldBuild ${p5} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/SHARED"
 scaffoldBuild ${p5} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Network"
 scaffoldBuild ${p5} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Torrent"
 scaffoldBuild ${p5} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Working"
 scaffoldBuild ${p11} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Working/darktable"
 scaffoldBuild ${p11} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/SHARED/Working/darktable/cache"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/HOME"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/HOME/branch"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/HOME/archive"
 scaffoldBuild ${p10} "${USER_ROOT}" "${GROUP_ROOT}" "${PATH_LINDENLOCK}/HOME/perms.slug"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/ETC"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/ETC/branch"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_OPENPACKAGER}" "${PATH_LINDENLOCK}/ETC/archive"
 scaffoldBuild ${p10} "${USER_ROOT}" "${GROUP_ROOT}" "${PATH_LINDENLOCK}/ETC/perms.slug"
 scaffoldBuild ${p13} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_celeb"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_fonts"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_research"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_webpages"
 scaffoldBuild ${p10} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/favicon.ico"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_photos"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_meme"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_audio"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_me"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_oddities"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_adult"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_adult/WEBSITES"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_adult/AUDIO"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_adult/PEOPLE"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_adult/RESEARCH"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_adult/PICTURES"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_adult/VIDEOS"
 scaffoldBuild ${p10} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_icon_webserver.png"
 scaffoldBuild ${p6} "${USER_HTTP}" "${GROUP_HTTP}" "${PATH_LINDENLOCK}/WEBSERVER/PUBLIC/public_videos"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_MEDIA}" "${PATH_LINDENLOCK}/MEDIA"
 scaffoldBuild ${p11} "${USER_ROOT}" "${GROUP_MEDIA}" "${PATH_LINDENLOCK}/MEDIA/AUDIO"
 scaffoldBuild ${p1} "${USER_ROOT}" "${GROUP_MEDIA}" "${PATH_LINDENLOCK}/MEDIA/VISUAL"
 scaffoldBuild ${p2} "${USER_NOBODY}" "${GROUP_MEDIA}" "${PATH_LINDENLOCK}/MEDIA/VISUAL/CLIPS"
 scaffoldBuild ${p12} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/MEDIA/VISUAL/USER"
 scaffoldBuild ${p7} "${USER_REALMLEADER}" "${GROUP_REALMLEADER}" "${PATH_LINDENLOCK}/MEDIA/VISUAL/PHONES"
 scaffoldBuild ${p12} "${USER_NOBODY}" "${GROUP_ORE}" "${PATH_LINDENLOCK}/MEDIA/VISUAL/ORE"
 scaffoldBuild ${p8} "${USER_REALMLEADER}" "${GROUP_REALMLEADER}" "${PATH_LINDENLOCK}/MEDIA/VISUAL/ORE/realmleader"
 scaffoldBuild ${p8} "${USER_REALMLEADER}" "${GROUP_REALMLEADER}" "${PATH_LINDENLOCK}/MEDIA/VISUAL/ORE/PRIVATE_USER"
 scaffoldBuild ${p8} "${USER_STANDARD}" "${GROUP_STANDARD}" "${PATH_LINDENLOCK}/MEDIA/VISUAL/ORE/standard"
 scaffoldBuild ${p8} "${USER_REALMLEADER}" "${GROUP_REALMLEADER}" "${PATH_LINDENLOCK}/MEDIA/VISUAL/ORE/PRIVATE_REPO"
 scaffoldBuild ${p12} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/MEDIA/VISUAL/PICTURES"
 scaffoldBuild ${p12} "${USER_NOBODY}" "${GROUP_MEDIA_RESTRICTED}" "${PATH_LINDENLOCK}/MEDIA/VISUAL/VIDEOS"
 scaffoldBuild ${p10} "${USER_ROOT}" "${GROUP_ROOT}" "${PATH_LINDENLOCK}/MEDIA/slug.perms"
 scaffoldBuild ${p6} "${USER_ROOT}" "${GROUP_ROOT}" "${PATH_LINDENLOCK}/DISTRO"
 scaffoldBuild ${p9} "${USER_ROOT}" "${GROUP_ROOT}" "${PATH_LINDENLOCK}/EXTRA"
}

## Runner
stackMake
