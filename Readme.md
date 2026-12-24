# irlclock

A lightweight Windower 4 Lua addon for Final Fantasy XI that renders a real-world clock overlay with quick 12/24-hour switching and seconds toggling.

## Repository Layout

irlclock/
├── irlclock.lua
├── README.md
└── data/
    └── settings.xml   # generated on first load

## Commands

Command	Alias	Description
//irlclock 12	—	Switch to 12-hour format (hh:MM:SS AM/PM or hh:MM AM/PM)
//irlclock 24	—	Switch to 24-hour format (HH:MM:SS or HH:MM)
//irlclock toggle	—	Toggle between 12-hour and 24-hour modes
//irlclock seconds	sec	Toggle seconds on/off