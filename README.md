# DrawTEX

<img width="2775" height="1221" alt="image" src="https://github.com/user-attachments/assets/ff252599-ec4d-463d-ad8a-e01c8b7e2abc" />

---


A simple application for drawing diagrams on a canvas and converting them to TikZ code for LaTeX/Overleaf.

It includes many features known from modern sketching tools: hand-drawn sketches are cleaned up into exact shapes, and the TikZ code and a PDF preview update live.

## Install

On Ubuntu you will need to install ```TEX``` packages,

```bash
sudo apt install nodejs texlive-pictures texlive-latex-base poppler-utils
```

### Install as an Ubuntu desktop app

```bash
./linux/install.sh
```

DrawTEX then appears in the app grid (press Super and type *DrawTEX*) with its own icon, and you can pin it to the dock. It opens in its own window (Chrome, Chromium, Brave or Edge in app mode; otherwise your default browser), and the local compile server stops when you close the window. You can also start it from a terminal with `drawtex`.

No `sudo` is needed: everything goes into `~/.local`. To remove it run `./linux/install.sh --uninstall`. After `git pull`, run the installer again to update.

### Build a .deb package

```bash
./linux/build-deb.sh 1.0.0                     # creates dist/drawtex_1.0.0_all.deb
sudo apt install ./dist/drawtex_1.0.0_all.deb  # pulls in Node.js, TeX Live and poppler-utils
```

The package can be copied to any Ubuntu/Debian machine. Remove it with `sudo apt remove drawtex`.

## Run

```bash
node run_server.js

# then open http://localhost:8000
```



