# SysInfo
a system info monitor. but it shows only the really neccesary things to know. like the model, core count, temperature etc. but nothing how many threads are being used as for the daily user that is not needed. <b>LINUX ONLY</b>

## layout
is works in 3 tabs. the first tab "sys" shows the static things, the ones which do not chnage within a given time. this would include the cpu details, storage details, system details etc.

the second tab is the "RAM" tab, which shows you the percentage of RAM you currently are using.

and the "temp" tab which shows you the the temperature for the cpu and gpu.

## known bugs
there is a small bug where the temperature for the gpu keeps flashign every second or 2. which is an output method issue but ive not been able to find where the bug is located.

## things to be added in the future
id like to be ale to add a way to what application are taking up the most RAM, overall to add more of task managers capabilities to this but remove the unneccesary details.

id like to add a temperature gauge so the user knows if the temperatures are becoming danegrous 

i think it would be good to add something where it warns the user about file, program or process if its using a suspicous amount of resources.

# installation
- download the source code and unzip it
- you will need to download the following :
```text
- yad
- glxinfo
- lspci
- sensors
```

## arch based
- here we can download all the dependencies in one command, please run the following command to install said dependencies:
```text
sudo pacman -S yad mesa-utils pciutils lm_sensors
```
- also please run "sudo sensors-detect", this is just to initilazie sensors, this only needs to be done once

## ubuntu, debian, mint based
- here we can download all the dependencies in one command, please run 
the following command to install said dependencies:
```text
sudo apt update
sudo apt install yad ,mesa-utils pciutils lm-sensors
```
- also please run "sudo sensors-detect", this is just to initialize sensors, this only needs to be done once

# usage 

- make sure your using a bash terminal
- then go into the sysinfo directory, or where ever you have downloaded the source code and run the command shown below :
```bash
bash sysinfo_app.sh
```

- there is multiple files, these files were used for different version and test of these versions. please feel free to use them as well to add ,change or delete. as parts of it may be found useful.

