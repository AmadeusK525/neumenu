### neumenu - ein neues dynamic menu
neumenu is an efficient dynamic menu for wayland (wld).  
neumenu is a fork of Michael Forneys [dmenu](https://github.com/michaelforney/dmenu).  
**Only works on [swc](https://git.sr.ht/~shrub900/neuswc)**

### Requirements
To build neumenu you need:
- wayland-client
- xkbcommon
- wld
- fontconfig


### Installation
Edit config.mk to match your local setup (neumenu is installed into
the /usr/local namespace by default).

Afterwards enter the following command to build and install
neumenu (if necessary as root):
```sh
make clean install
```

### Running
See the man page for details.
