# barKoder Capacitor Barcode Scanner Plugin

Add native barcode scanning to **Capacitor and Ionic applications for Android and iOS** with the official barKoder Capacitor plugin. The package exposes barKoder's native barcode scanning engine to modern web-based mobile applications while keeping scanning inside the app and using the native device camera.

It is suited to enterprise and consumer applications that need reliable QR Code, Data Matrix, PDF417, EAN/UPC, Code 128 and specialized scanning features without requiring dedicated scanner hardware.

## Quick links

- **Capacitor Barcode Scanner SDK:** [https://barkoder.com/barcode-scanner-sdk/frameworks/capacitor](https://barkoder.com/barcode-scanner-sdk/frameworks/capacitor)
- **npm package:** [https://www.npmjs.com/package/barkoder-capacitor](https://www.npmjs.com/package/barkoder-capacitor)
- **Installation guide:** [https://barkoder.com/docs/v1/capacitor/capacitor-installation](https://barkoder.com/docs/v1/capacitor/capacitor-installation)
- **Examples:** [https://barkoder.com/docs/v1/capacitor/capacitor-examples](https://barkoder.com/docs/v1/capacitor/capacitor-examples)
- **API reference:** [https://barkoder.com/docs/v1/capacitor/capacitor-sdk-api-reference](https://barkoder.com/docs/v1/capacitor/capacitor-sdk-api-reference)
- **Full demo app:** [https://github.com/barKoderSDK/barkoder-capacitor-full-demo-app](https://github.com/barKoderSDK/barkoder-capacitor-full-demo-app)
- **Free trial:** [https://barkoder.com/trial](https://barkoder.com/trial)

## Key capabilities

barKoder is designed for production barcode capture workflows where speed and decode reliability matter. Depending on the license and configuration, the SDK supports capabilities such as:

- 30+ 1D and 2D barcode symbologies, including QR Code, Data Matrix, PDF417, Code 128, Code 39, EAN/UPC, Aztec, DotCode and GS1 formats
- [Direct Part Marking (DPM) scanning](https://barkoder.com/barcode-scanner-sdk/dpm) for difficult Data Matrix codes on metal, plastic and other industrial surfaces
- [Batch MultiScan](https://barkoder.com/barcode-scanner-sdk/batch-multiscan) for decoding multiple barcodes in a single camera view
- [VIN barcode scanning](https://barkoder.com/barcode-scanner-sdk/vin-scanning) for automotive workflows
- [MRZ scanning](https://barkoder.com/barcode-scanner-sdk/mrz) for passports, ID cards and travel documents
- Continuous scanning, image/gallery scanning and configurable regions of interest
- Advanced decoding for damaged, deformed, low-quality and blurry barcodes
- On-device scanning for normal mobile scanning workflows

For the complete feature set and platform-specific configuration options, use the official documentation linked below.


## Installation

Install the plugin from npm:

```bash
npm install barkoder-capacitor
```

Synchronize the native projects:

```bash
npx cap sync
```

Then complete the Android/iOS configuration and camera permissions described in the [Capacitor installation guide](https://barkoder.com/docs/v1/capacitor/capacitor-installation).

Use a currently supported Node.js version that is compatible with the Capacitor version used by your application.

## Examples

For current initialization, configuration and scan-result examples, see:

- [Capacitor examples](https://barkoder.com/docs/v1/capacitor/capacitor-examples)
- [Capacitor API reference](https://barkoder.com/docs/v1/capacitor/capacitor-sdk-api-reference)
- [Full Capacitor demo app](https://github.com/barKoderSDK/barkoder-capacitor-full-demo-app)

## Trial license

You can evaluate barKoder in your own application with a free trial license:

**[Get a free barKoder SDK trial](https://barkoder.com/trial)**

The SDK can be initialized without a valid license for integration testing, but decoded results may be partially masked or marked as unlicensed. Use a valid trial or production license for complete results and licensed functionality.

Do not publish a trial license in a production application or public source repository.


## Support

Need help with integration or testing?

- Documentation: [https://barkoder.com/docs/v1/home](https://barkoder.com/docs/v1/home)
- Technical support: [support@barkoder.com](mailto:support@barkoder.com)
- Sales and licensing: [sales@barkoder.com](mailto:sales@barkoder.com)

## License

This package, including the barKoder scanning engine, is proprietary software of barKoder OOD, licensed under the [barKoder End User License Agreement](https://barkoder.com/eula) (see `LICENSE.txt`). A valid licence key is required; get a free trial key at [barkoder.com/trial](https://barkoder.com/trial).
