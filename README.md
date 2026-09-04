# Pipaper

## Table of Contents

* [What is Pipaper?](#what-is-pipaper)
* [Requirements](#requirements)
* [Assembly](#assembly)
* [Installation](#installation)
  * [Clone the repository](#clone-the-repository)
  * [Install dependencies](#install-dependencies)
  * [Configuration](#configuration)
  * [Run the application](#run-the-application)
  * [Run the application on boot](#run-the-application-on-boot)
* [References](#references)
  * [Raspberry Pi Zero 2 WH](#raspberry-pi-zero-2-wh)
  * [Waveshare e-Paper Display](#waveshare-e-paper-display)
  * [WeatherAPI](#weatherapi)
  * [Noto Color Emoji](#noto-color-emoji)
  * [Bricklink Studio](#bricklink-studio)

## What is Pipaper?

![Pipaper](./screen+lego.jpg)

Pipaper is a custom made Raspberry Pi based e-paper display that shows the 
current time and weather condition (icon). The weather data is fetched 
from [WeatherAPI](https://www.weatherapi.com/).

## Requirements

* Raspberry Pi Zero 2 WH + 64GB microSD card
* Raspbian OS (Bookworm) 64-bits with SPI enabled
* Waveshare 2.13inch e-Paper HAT (V4) 255x122 pixels
* Python 3.10.12.
* LEGO™ Parts.

## Assembly

* [pipaper.io](docs/pipaper.io) — BrickLink Studio 3D design file (download)
* [pipaper.pdf](docs/pipaper.pdf) — Assembly manual (step-by-step instructions)

Assembly process animation:

![Assembly animation](docs/pipaper.gif)

Final result (rendered):

![Final result](docs/pipaper.png)


## Installation

### Clone the repository

```bash
git clone github.com/olafrv/pipaper.git
cd pipaper
```

### Install dependencies

Without a virtual environment:
```bash	
sudo apt install --yes $(cat requirements.txt | sed 's/^/python3-/g')
```

With a virtual environment:
```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

### Configuration

Create `.env` file with the following content:

```bash
WEATHER_API_KEY="weather_api_key"
WEATHER_API_LAT="47.7796"
WEATHER_API_LON="10.6183"
EPAPER_WIDTH=250
EPAPER_HEIGHT=122
```

### Run the application

```bash
python3 main.py
```

### Run the application on boot

```bash
bash service.sh  # Install the service on boot
journalctl -u pipaper  # Check the service logs
# sudo systemctl stop pipaper
# sudo systemctl start pipaper
```

## References

### Raspberry Pi Zero 2 WH

* https://www.raspberrypi.com/documentation/

### Waveshare e-Paper Display

* https://www.waveshare.com/wiki/2.13inch_e-Paper_HAT_Manual (Version 4)
* https://github.com/waveshareteam/e-Paper/tree/master/RaspberryPi_JetsonNano/python/lib/waveshare_epd
* https://github.com/waveshareteam/e-Paper/blob/master/RaspberryPi_JetsonNano/python/examples/epd_2in13b_V4_test.py

### WeatherAPI

* https://www.weatherapi.com/docs/
* https://www.weatherapi.com/docs/weather_conditions.json

### Noto Color Emoji

* https://fonts.google.com/noto/specimen/Noto+Color+Emoji

### Bricklink Studio

* https://www.bricklink.com/