# lindenlock
LindenLock™ is the default distributed ARCHIVE for systems running New Entity AI™.

To see about New Entity AI™ view [New Entity AI™](https://NewEntity.ai "New Entity AI™")

## Understanding the ARCHIVE

The basic Directory Definitions within the IPDVC™ take on the following conventions:

* Each of these directories depends on *nix-like access-control definitions
* Each section has a clearly defined canonical purpose

An onverview is provided of each section according toe following format

## Additional Information
* All base level directories are set to be immutable: That means nothing can be added to the first level of the archive and before.
* If you want to alter this, please use:

```shell
chattr -i <INSTANCE> before
```
* THEN, set it back to:

```shell
chattr +i <INSTANCE> afterwards
```

```shell
<DIRECTORY>	    	<PERMISSIONS>	    	<DEFAULT_OWNER>   		<DESCRIPTION>
```

## lindelock structure

```shell

ARCHIVE/
├── ADULT
├── DISTRO
├── ETC
│   ├── archive
│   ├── branch
│   └── perms.slug
├── EXTRA
├── HOME
│   ├── archive
│   ├── branch
│   └── perms.slug
├── LOG
│   ├── DUMP
│   │   ├── CONTACTS
│   │   ├── INFORMATION
│   │   ├── ROUTER
│   │   ├── SECURITY
│   │   ├── SERVER
│   │   ├── SUMMARY
│   │   └── Z_SORT
│   └── KEY
├── MEDIA
│   ├── AUDIO
│   ├── slug.perms
│   └── VISUAL
│       ├── CLIPS
│       ├── ORE
│       │   ├── PRIVATE_REPO
│       │   ├── PRIVATE_USER
│       │   ├── realmleader
│       │   ├── standard
│       │   └── venatio
│       ├── PHONES
│       ├── PICTURES
│       ├── USER
│       └── VIDEOS
├── MUSIC
├── SHARED
│   ├── Capture
│   │   └── vlc
│   ├── Downloads
│   ├── Network
│   ├── phone
│   ├── SHARED
│   ├── Torrent
│   ├── Torrent_Rules
│   ├── Torrents
│   ├── Webcam
│   │   ├── Photo
│   │   └── Video
│   └── Working
├── SRV
│   ├── archive
│   ├── branch
│   └── perms.slug
├── USR
│   ├── archive
│   ├── branch
│   └── perms.slug
├── VAR
│   ├── archive
│   ├── branch
│   └── perms.slug
├── VOIDZONE
│   ├── MALWARE
│   ├── RECOVERY_AREA
│   │   ├── AAA_TOPICS
│   │   ├── RRR_RECOVERY
│   │   └── ZZZ_DEPRECATED
│   └── VIRUS
└── WEBSERVER
    └── PUBLIC
        ├── favicon.ico
        ├── public_adult
        ├── public_audio
        ├── public_fonts
        ├── public_icon_webserver.png
        ├── public_me
        ├── public_meme
        ├── public_oddities
        ├── public_photos
        ├── public_research
        ├── public_videos
        └── public_webpages
```

## Users/Groups (generic)

### Required system groups
adult
http
logger
media
mediarestricted
openpackager
ore
realmleader
root
standard

### Optional system groups
bugger
dj

### Required user accounts
http
nobody
realmleader
root
standard

### Optional user accounts
automatic

## Archive Components

### ARCHIVE - ADULT

|Component|Permissions|Owner|Description|
|---|---|---|---|
|ADULT|3070|nobody:adult|Material intended for end-users over the defined 'ADULT' age. This varies between jurisdictions and the operator is responsible for setting this within New Entity AI™ in config/openpackager.ini. The default ADULT age is set to 18 years old.|

### DISTRO

|Component|Permissions|Owner|Description|
|---|---|---|---|
|DISTRO|770|root:root|Archived System Versions. Versions are numbered from from 0.01+ (ALPHA), to 1.0+ (BETA). Named branches are considered GAMMA branches to signal that they are in production. A production branch is considered a stable-branch. DISTRO holds versions of your complete OS Archive which is activated by the short-command NOVA. Anything labled over 1.0 is considered a "stable" or "production" branch by default.|

### ETC

|Component|Permissions|Owner|Description|
|---|---|---|---|
|ETC|750|root:openpackager|Last resort "/etc" system backups in encrypted '/archive' and unencrypted '/branch' form.|

### HOME

|Component|Permissions|Owner|Description|
|---|---|---|---|
|HOME|750|root:openpackager|Last resort "/home" system backups in encrypted '/archive' and unencrypted '/branch' form.|

### LOG

|Component|Permissions|Owner|Description|
|---|---|---|---|
|LOG|03550|root:logger|Last resort log-key backups and access to the protected DUMP ARCHIVE log-files location|

### MEDIA

|Component|Permissions|Owner|Description|
|---|---|---|---|
|MEDIA|750|root:media|IPDVC™ Media Sorted Filesystem archive. This is directly able to be utilized by OpenPackager™|

### Archive - MUSIC

| Component | Permissions | Owner                | Description                                                                                                                |
| --------- | ----------- | -------------------- | -------------------------------------------------------------------------------------------------------------------------- |
| MUSIC     | 570->>>     | http:mediarestricted | Music archive in a form that is able to be served through the webserver portal on /srv/http or by other professional "dj" enabled system programs. |

### SHARED

| Component | Permissions | Owner                  | Description                                                                  |
| --------- | ----------- | ---------------------- | ---------------------------------------------------------------------------- |
| SHARED    | 03050->>    | nobody:mediarestricted | Mount-bind ready shared folder for default internet import/export data |

### SRV

|Component|Permissions|Owner|Description|
|---|---|---|---|
|SRV|750->>>|root:openpackager|Last resort "/srv" system backups in encrypted '/archive' and unencrypted '/branch' form.|

### USR

|Component|Permissions|Owner|Description|
|---|---|---|---|
|USR|750->>>|root:openpackager|Last resort "/usr" system backups in encrypted '/archive' and unencrypted '/branch' form.|

### VAR

|Component|Permissions|Owner|Description|
|---|---|---|---|
|VAR|750->>>|root:openpackager|Last resort "/var" system backups in encrypted '/archive' and unencrypted '/branch' form.|

### VOIDZONE

| Component | Permissions | Owner             | Description                                                                                                                                                                                                                                                                                     |
| --------- | ----------- | ----------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| VOIDZONE  | 050         | root:openpackager | Anything that could cause damage to a hardware or software sub-system device such as malware, recovery files, or ISO images that are both verified and unverified. This is the folder that contains odd happenings on system-user accounts that need to be stored longer term. This could also be described as a sort of forensic evidence folder. |

### VOIDZONE -> Nested 

|Component|Permissions|Owner|Description|
|----------------|---|---|---|
|-> DISTRIBUTIONS|03070D:060F|root:openpackager|Holds all archived .iso and related distros||
|-> DRIVERS|00070D:060F|bugger:bugger|Holds all add-on drivers for related software to hardware translations|
|-> EXE|00070D:060F|bugger:bugger|Holds all .exe files that can be used by the system|
|-> GIT|03070D:060F|root:openpackager|Holds all unlinked GIT repository slugs. 'ACTIVE' git branches or AUR packages (if you're using arch) should be held within /EXTRA/|
|-> Installed_Software|03070D:060F|root:openpackager|Holds all unbuilt packages currently installed on the system. ACTIVE software from third-party origins should be held within /EXTRA/|
|-> MALWARE|00070D:060F|bugger:bugger|Directory of live webserver malware caches. These take the user owner "bugger" which is essentially an unprivledged user with no group access to keep the slug isolated. The bugger account is provided to hold malware safely.|
|-> RECOVERY_AREA|00070D:060F|bugger:bugger|EntityScript defined AAA_, RRR_, and ZZZ_ recovery specific regions|	
|-> VIRUS|00070D:060F|bugger:bugger|A backup of odd happenings of the "Virus" origin. These files should nto be opened and kept isolated within the bugger account.|

### WEBSERVER

| Component | Permissions | Owner     | Description                                               |
| --------- | ----------- | --------- | --------------------------------------------------------- |
| WEBSERVER | 550         | http:http | Standard bind-ready directory structure for /srv/http/www |

### FILE EXCLUSION SLUGS

|Component|Permissions|Owner|Description|
|---|---|---|---|
|EXCLUDE_*.ds|644|root:root|Define backup exclusion routines


## Archive Information

1. About Directory Permission:
	1. The sticky bit is set to allow various reads/writes root-level ARCHIVE directories. This allows various pre-defined system or automated users to safely write and retireve data from these locations. Sticky-enabled directories should also be used in any 'fully nested' directory structures that will not be changing later to prevent problems.
	2. This permission structure enforces owned file/directory sub-structures that can't be removed easily. Designated accounts must disable or manually modify sticky-directories and files unless you use an automated script and wrappers.dugout to modify them.
	3. nobody:<GROUP> should reflect the status of an absolute shared group directory or a location that is group-bound (unowned) only. While $USER_1-N:<GROUP> should be used for specific functions or for user-bound (owned) locations.

2. About directory modification levels
	1. 3770 permissions are meant to be for shared ARCHIVE directories
	2. 770 permissions are meant for isolated <GROUP> directories 
	3. 700 permissions are meant exclusively for a defined users or functions private data
	4. user_X:user_X is the most common defined user directory
	5. 775 permission are meant to symbolize executable root directories to emulate the root / readable root directories
		1. root:openpackager is the most common isolated group directory followed by root:media
		2. These structures can be at the base of the archive or at the nested functional 'roots' of sub-directories. These sub-directories store 'root-like' directory structure branches.
	6. 644 permissions are meant to be loaded or read/written by other programs
		1. These can be used in coordination with backup scripts, or scripting exts
		2. These should primarily be root:root and used within other root-ran programs
                3. In the event they are not root:root, they should be <USER_1-N>:<USER_1-N-GROUP> to perform specific functions, such as web-delivery
	7. 570 permissions are meant to isolate the operations of a directory to a specific group instead of giving the user-owner write status.
		1. This can also be used to isolate the primary user to that of reading.
	8. 460 permissions are meant for nested read-only user files that can be controlled by the owned-group only. These are explicitly not executable and can be used to playback various media types, or read from non-writable user-accessed slugs.
	9. 070 permissions are meant for restricted shared-user accounts like 'nobody' where they may be subject to other nobody behavior. We can eliminate this users ability to modify or do anything to the groups, in favor of a more specific group assignment, such as media.
	10. 3070 permissions are meant for restricting the share-user directory even more and not allowing for any mangle behavior amongst the group users
	11. 750 permissions should be used for directories that aren't meant to be deleted, but are meant to be used by mulitple system users
	12. 500 are meant to be read by restricted users, but not altered.
	13. 050 are meant to be read by restricted groups, but not altered.
	14. 550 permissions are meant for special access groups root directories, such as http - where the nested folders will have elevated permissions such as 770, or inherited ones - depending on the security needs

3. About Storing files and folders:
	1. You may wish to run system-level malware/virus scans of folders or files before bringing them into your ARCHIVE. The IPDVC™ does not handle this function, but New Entity OS™ does provide the functionality to a basic degree through MAINTAINME.
	2. The ARCHIVE is meant to be for immediately actionable files. This means that stored contents don't need to be vetted before being offloaded back into a fresh installation elsewhere on another system - or accessed by a clean build. They can simply be transfered at will if the permissions structure is adhered to.

4. Configuring system-users for access:
	1. Primary access accounts belong in the following created groups for full control of nested-functional data:
		1. A.) adult
		2. B.) bugger
		3. C.) dj
		4. D.) http
		5. E.) logger
		6. F.) openpackager
		7. G.) database
	2. One or more system-accounts should have access to files in the directories:
		1. A.) /ETC/
		2. B.) /HOME/
		3. C.) /SRV/
		4. D.) /USR/
		5. E.) /VAR/
			1. Each of these directories in ARCHIVE has a perms.slug file.
			2. All the sub-directories of these directories are then owned by the listed initial directory owner i.e. root:openpackager, but whatver definition is set in the perms.slug file defines how subsequent files and directories can be accessed programatically under a valid 'isolated' lookup

5. Special System User Accounts
	1. root:openpackager is used for these directories inside of the ARCHIVE, because they can be used to build a system branch with restricted permissions of 700 dirs and 600 files (ONLY ROOT access when being assessed by a Access Control Program or MAC) without changing the actual nested structure.
		1. Each has a slug-point of /branch or /archive which is then stored according to perms.slug for each specific sub-directory.
			1. This file can be used to define specific sub-directory permissions. An access program isn't provided by default, but the following data should be defined in perms.slug:
				1. ->perms.slug (meta-data header)
				2. 700 (Default directory privs)
				3. 600 (Default file privs)
				4. user:user (Default ownership scaffold)
				5. ->EOF (meta-data EOF)
					1. This would mean that all directories and sub directory files are 700, 600 respectively. The top is the 'PRIMARY NODE' directory, the middle represents 'SECONDARY NODES' and 'ENDPOINTS', and lastly - these structures then repeat until there are no-longer any secondary nodes.

6. Standard User Rule-sets
	1. The system-user and group-owner of standard created-content would be:
		1. user:user
			1. File are owned by <USER>:<USER_GROUP> and have 644 permissions by default. This provides for 'root-like' nested-read opportunities by default. From there, premissions can be modified according to your desired function. When modified, make sure they are correct and able to be used in conjunction with your desired programs.
				1. Anything owned by root:openpackager isn't meant to have contents created manually unless you want the inherited the ownership structure. 3770 permissions are active and able to be modified by multiple users, so they should be sticky-bit enabled if they are static, and be able to be modified if they aren't. If they aren't meant to modified, you can make various tweaks to the directory hierarchy as needed manually, but the basic IPDVC™ structure should be adhered to.

6. Non-standard User Rule-sets
	1. When you get to a specific non-standard user needing access to a nested structure, you get non-standard or protected read/write modes where access is defined and forced by perms.slug if it's available. These are only enforced if you are using MAINTAINME/DUGOUT.
	2. Permissions which are desirable for a private user-directory can be defined as needed.
	3. Directory permissions of 3770 with the owner as nobody:media are true 'shared directories' meant for 'less-vetted' media but vetting should always be done before data populates lindenlock archive-locations.
	4. 3550 Permissions are an extension of the protected operations resource enclave system, where an embedded ../KEY/<ECRYPTED_SLUG> file may reside.
	5. The KEY can be used to sign/encrypt individual directories and files at rest
		1. An example may be in the root:logger directory - where a ../KEY/ directory resides as well as a ../DUMP/ directory, which is symlinked to the system /
		2. The /DUMP directory then follows a nobody:logger 050 structure where each nested directory is 070, and a /KEY directory that is owned by root:logger with 550 permissions for the folder, and then 640 for the /KEY/<ENCRYPTED_SLUG> file
		3. This represents sub-directories that should be modified by root and not by general users. General users should write primarily to /Z_SORT sub-directories system-wide. If you need to follow the 'ENCRYPTED AT REST' methodology - follow the above example exactly. Programs with read access to the key file can read it and handle the unlocking in memory - then access the contents that are 'locked at rest' as needed from there.
		4. BESIDES THIS structure, all /MEDIA/ user directory sub-structures besides the non-standard user should move to:
			1. /MEDIA/USERS/$USER_NAME_HERE/$STRUCTURE
		5. The main user should reside in:
			1. A.) /MEDIA/$STRUCTURE
				1. A1-N.) /SHARED/ and /USERS/ as a sub-structure for additional content
	6. To explicitly clear a 3770 permission - you can unset it like this:
		1. chmod 00770
			1. This will put it back to 770 permissions.
	7. Adult content should be owned by the nobody:adult combination, while general media should be owned by nobody:media. Anything specific to a user should be owned by user:user with 700d/600f permissions, or nobody:user with 070d/060f permissions.
	8. Additional considerations for user:group relationships when managing media .dugout files control most system utility functions, including program management, archiving, OPERATOR definitions, VPNs, and much more.
		1. This means that you will need a dugout group too and your main system user should be added to it. More about dugout can be found in:
			1. /MAINTAINME/DUGOUT_TYPES_HELP.ENTITY
	9. A root:database permission structure should be made to house system-level access points to running on/off-prem database clusters. the /NOVASTORE/ directory is 770, and houses system-level username-based sub-directories that have access to specific virtual-environments. These VEs are able to establish direct connections to running system databases which are backed up as a part of a program-based routine.
	10. Nested /NOVASTORE permissions should be user:user, 700 at the top-level and then inherit the needed virtual-environment permissions upon seting up other groups. Some of these additional considerations are:
		1. A.) mediarestricted (Default shared media group that all user-space users are in)
		2. B.) ore (Default restricted profile account that has access to the operation resource enclave)
			1. If you navigate to /MEDIA/ you'll see these in use. Although these select slugs could be user:user - it's not ideal and considered obsolete in favor of a restricted group type with 070 permissions, and nobody as the file owner.
			2. Nested VOIDZONE and MEDIA content should be nobody:media for standard content, but should reside generally in a nobody:openpackager accounts
			3. Instances take on nested Directory/File attributes defined elsewhere, defaulting to being defined within MAINTAINME/DUGOUT

## New Entity AI™ generic backup-routines result in delivering data to the following locations:

 * backup_etc
  * ARCHIVE/ETC/branch/
 * backup_home
  * ARCHIVE/HOME/branch/
 * backup_usr
  * ARCHIVE/USR/branch/
 * backup_var
  * ARCHIVE/VAR/branch/
