# Sakura Noir Plymouth theme

Boot and resume splash: pink cherry blossom, thin progress line, Sakura Noir background.

Plymouth reads themes from `/usr/share/plymouth/themes/`, so this folder is copied there
(root owned, and it ends up inside the initramfs):

```bash
sudo cp -r ~/Projects/Git/UwU/plymouth/sakura-noir /usr/share/plymouth/themes/
sudo plymouth-set-default-theme -R sakura-noir   # -R rebuilds the initramfs
```

Re-run both lines after changing anything here.

Images were rendered with ImageMagick:

```bash
magick -background none sakura.svg -resize 112x112 logo.png   # blossom: pink petals, red stamens
magick -size 240x2 xc:'#4A3F4B' track.png
magick -size 240x2 xc:'#E8A6C8' fill.png
```
