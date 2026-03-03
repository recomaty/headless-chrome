# headless-chrome

A minimal Docker image running Google Chrome in headless mode, exposing the Chrome DevTools Protocol (CDP) on port `9222`. Designed for use with browser automation tools such as [Puppeteer](https://pptr.dev/), [Playwright](https://playwright.dev/), or any CDP-compatible client.

## Image

```
idcttech/headless-chrome
```

## Usage

### Run the container

```sh
docker run -p 9222:9222 idcttech/headless-chrome
```

### Connect with Puppeteer

```js
const puppeteer = require('puppeteer');

const browser = await puppeteer.connect({
  browserURL: 'http://localhost:9222',
});

const page = await browser.newPage();
await page.goto('https://example.com');
```

## Details

- Base image: `debian:latest`
- Installs `google-chrome-stable` with all required system dependencies
- Runs as a non-root user (`chromeuser`)
- Chrome flags set by default:
  - `--headless`
  - `--no-sandbox`
  - `--disable-gpu`
  - `--remote-debugging-port=9222`
  - `--disable-dev-shm-usage`

## Build & Push

```sh
make build   # build the image locally
make push    # push image + README to Docker Hub
```

Pushing the README to Docker Hub requires your credentials to be set as environment variables:

```sh
export DOCKER_USERNAME=your_username
export DOCKER_PASSWORD=your_password
make push
```
