export var DecodingSpeed;
(function (DecodingSpeed) {
    DecodingSpeed[DecodingSpeed["fast"] = 0] = "fast";
    DecodingSpeed[DecodingSpeed["normal"] = 1] = "normal";
    DecodingSpeed[DecodingSpeed["slow"] = 2] = "slow";
    DecodingSpeed[DecodingSpeed["rigorous"] = 3] = "rigorous";
})(DecodingSpeed || (DecodingSpeed = {}));
export var FormattingType;
(function (FormattingType) {
    FormattingType[FormattingType["disabled"] = 0] = "disabled";
    FormattingType[FormattingType["automatic"] = 1] = "automatic";
    FormattingType[FormattingType["gs1"] = 2] = "gs1";
    FormattingType[FormattingType["aamva"] = 3] = "aamva";
    FormattingType[FormattingType["sadl"] = 4] = "sadl";
    FormattingType[FormattingType["bcbp"] = 5] = "bcbp";
})(FormattingType || (FormattingType = {}));
export var MsiChecksumType;
(function (MsiChecksumType) {
    MsiChecksumType[MsiChecksumType["disabled"] = 0] = "disabled";
    MsiChecksumType[MsiChecksumType["mod10"] = 1] = "mod10";
    MsiChecksumType[MsiChecksumType["mod11"] = 2] = "mod11";
    MsiChecksumType[MsiChecksumType["mod1010"] = 3] = "mod1010";
    MsiChecksumType[MsiChecksumType["mod1110"] = 4] = "mod1110";
    MsiChecksumType[MsiChecksumType["mod11IBM"] = 5] = "mod11IBM";
    MsiChecksumType[MsiChecksumType["mod1110IBM"] = 6] = "mod1110IBM";
})(MsiChecksumType || (MsiChecksumType = {}));
export var Code39ChecksumType;
(function (Code39ChecksumType) {
    Code39ChecksumType[Code39ChecksumType["disabled"] = 0] = "disabled";
    Code39ChecksumType[Code39ChecksumType["enabled"] = 1] = "enabled";
})(Code39ChecksumType || (Code39ChecksumType = {}));
export var Code11ChecksumType;
(function (Code11ChecksumType) {
    Code11ChecksumType[Code11ChecksumType["disabled"] = 0] = "disabled";
    Code11ChecksumType[Code11ChecksumType["single"] = 1] = "single";
    Code11ChecksumType[Code11ChecksumType["double"] = 2] = "double";
})(Code11ChecksumType || (Code11ChecksumType = {}));
export var BarkoderCameraPosition;
(function (BarkoderCameraPosition) {
    BarkoderCameraPosition[BarkoderCameraPosition["BACK"] = 0] = "BACK";
    BarkoderCameraPosition[BarkoderCameraPosition["FRONT"] = 1] = "FRONT";
})(BarkoderCameraPosition || (BarkoderCameraPosition = {}));
export var BarkoderResolution;
(function (BarkoderResolution) {
    BarkoderResolution[BarkoderResolution["HD"] = 0] = "HD";
    BarkoderResolution[BarkoderResolution["FHD"] = 1] = "FHD";
    BarkoderResolution[BarkoderResolution["UHD"] = 2] = "UHD";
})(BarkoderResolution || (BarkoderResolution = {}));
export var BarkoderRoiCenterMark;
(function (BarkoderRoiCenterMark) {
    BarkoderRoiCenterMark[BarkoderRoiCenterMark["none"] = 0] = "none";
    BarkoderRoiCenterMark[BarkoderRoiCenterMark["crosshair"] = 1] = "crosshair";
    BarkoderRoiCenterMark[BarkoderRoiCenterMark["point"] = 2] = "point";
})(BarkoderRoiCenterMark || (BarkoderRoiCenterMark = {}));
export var BarcodeType;
(function (BarcodeType) {
    BarcodeType[BarcodeType["aztec"] = 0] = "aztec";
    BarcodeType[BarcodeType["aztecCompact"] = 1] = "aztecCompact";
    BarcodeType[BarcodeType["qr"] = 2] = "qr";
    BarcodeType[BarcodeType["qrMicro"] = 3] = "qrMicro";
    BarcodeType[BarcodeType["code128"] = 4] = "code128";
    BarcodeType[BarcodeType["code93"] = 5] = "code93";
    BarcodeType[BarcodeType["code39"] = 6] = "code39";
    BarcodeType[BarcodeType["codabar"] = 7] = "codabar";
    BarcodeType[BarcodeType["code11"] = 8] = "code11";
    BarcodeType[BarcodeType["msi"] = 9] = "msi";
    BarcodeType[BarcodeType["upcA"] = 10] = "upcA";
    BarcodeType[BarcodeType["upcE"] = 11] = "upcE";
    BarcodeType[BarcodeType["upcE1"] = 12] = "upcE1";
    BarcodeType[BarcodeType["ean13"] = 13] = "ean13";
    BarcodeType[BarcodeType["ean8"] = 14] = "ean8";
    BarcodeType[BarcodeType["pdf417"] = 15] = "pdf417";
    BarcodeType[BarcodeType["pdf417Micro"] = 16] = "pdf417Micro";
    BarcodeType[BarcodeType["datamatrix"] = 17] = "datamatrix";
    BarcodeType[BarcodeType["code25"] = 18] = "code25";
    BarcodeType[BarcodeType["interleaved25"] = 19] = "interleaved25";
    BarcodeType[BarcodeType["itf14"] = 20] = "itf14";
    BarcodeType[BarcodeType["iata25"] = 21] = "iata25";
    BarcodeType[BarcodeType["matrix25"] = 22] = "matrix25";
    BarcodeType[BarcodeType["datalogic25"] = 23] = "datalogic25";
    BarcodeType[BarcodeType["coop25"] = 24] = "coop25";
    BarcodeType[BarcodeType["code32"] = 25] = "code32";
    BarcodeType[BarcodeType["telepen"] = 26] = "telepen";
    BarcodeType[BarcodeType["dotcode"] = 27] = "dotcode";
    BarcodeType[BarcodeType["idDocument"] = 28] = "idDocument";
    BarcodeType[BarcodeType["databar14"] = 29] = "databar14";
    BarcodeType[BarcodeType["databarLimited"] = 30] = "databarLimited";
    BarcodeType[BarcodeType["databarExpanded"] = 31] = "databarExpanded";
    BarcodeType[BarcodeType["postalIMB"] = 32] = "postalIMB";
    BarcodeType[BarcodeType["postnet"] = 33] = "postnet";
    BarcodeType[BarcodeType["planet"] = 34] = "planet";
    BarcodeType[BarcodeType["australianPost"] = 35] = "australianPost";
    BarcodeType[BarcodeType["royalMail"] = 36] = "royalMail";
    BarcodeType[BarcodeType["kix"] = 37] = "kix";
    BarcodeType[BarcodeType["japanesePost"] = 38] = "japanesePost";
    BarcodeType[BarcodeType["maxiCode"] = 39] = "maxiCode";
    BarcodeType[BarcodeType["ocrText"] = 40] = "ocrText";
    BarcodeType[BarcodeType["rmqr"] = 41] = "rmqr";
    BarcodeType[BarcodeType["pharmacode"] = 42] = "pharmacode";
    BarcodeType[BarcodeType["pharmacodeTwoTrack"] = 43] = "pharmacodeTwoTrack";
    BarcodeType[BarcodeType["upu4State"] = 44] = "upu4State";
    BarcodeType[BarcodeType["canadaPost"] = 45] = "canadaPost";
    BarcodeType[BarcodeType["hanXin"] = 46] = "hanXin";
    BarcodeType[BarcodeType["mailmark"] = 47] = "mailmark";
    BarcodeType[BarcodeType["cepnet"] = 48] = "cepnet";
})(BarcodeType || (BarcodeType = {}));
export var BarkoderARMode;
(function (BarkoderARMode) {
    BarkoderARMode[BarkoderARMode["off"] = 0] = "off";
    BarkoderARMode[BarkoderARMode["interactiveDisabled"] = 1] = "interactiveDisabled";
    BarkoderARMode[BarkoderARMode["interactiveEnabled"] = 2] = "interactiveEnabled";
    BarkoderARMode[BarkoderARMode["nonInteractive"] = 3] = "nonInteractive";
    BarkoderARMode[BarkoderARMode["matchFilter"] = 4] = "matchFilter";
})(BarkoderARMode || (BarkoderARMode = {}));
export var BarkoderAROverlayRefresh;
(function (BarkoderAROverlayRefresh) {
    BarkoderAROverlayRefresh[BarkoderAROverlayRefresh["smooth"] = 0] = "smooth";
    BarkoderAROverlayRefresh[BarkoderAROverlayRefresh["normal"] = 1] = "normal";
})(BarkoderAROverlayRefresh || (BarkoderAROverlayRefresh = {}));
export var BarkoderARLocationType;
(function (BarkoderARLocationType) {
    BarkoderARLocationType[BarkoderARLocationType["none"] = 0] = "none";
    BarkoderARLocationType[BarkoderARLocationType["tight"] = 1] = "tight";
    BarkoderARLocationType[BarkoderARLocationType["boundingBox"] = 2] = "boundingBox";
})(BarkoderARLocationType || (BarkoderARLocationType = {}));
export var BarkoderARHeaderShowMode;
(function (BarkoderARHeaderShowMode) {
    BarkoderARHeaderShowMode[BarkoderARHeaderShowMode["never"] = 0] = "never";
    BarkoderARHeaderShowMode[BarkoderARHeaderShowMode["always"] = 1] = "always";
    BarkoderARHeaderShowMode[BarkoderARHeaderShowMode["onSelected"] = 2] = "onSelected";
})(BarkoderARHeaderShowMode || (BarkoderARHeaderShowMode = {}));
export var BarkoderScanLayoutAcceptState;
(function (BarkoderScanLayoutAcceptState) {
    BarkoderScanLayoutAcceptState[BarkoderScanLayoutAcceptState["waiting"] = 0] = "waiting";
    BarkoderScanLayoutAcceptState[BarkoderScanLayoutAcceptState["required"] = 1] = "required";
    BarkoderScanLayoutAcceptState[BarkoderScanLayoutAcceptState["complete"] = 2] = "complete";
})(BarkoderScanLayoutAcceptState || (BarkoderScanLayoutAcceptState = {}));
export var BarkoderMLModelType;
(function (BarkoderMLModelType) {
    BarkoderMLModelType[BarkoderMLModelType["locator"] = 0] = "locator";
    BarkoderMLModelType[BarkoderMLModelType["mrzOcr"] = 1] = "mrzOcr";
})(BarkoderMLModelType || (BarkoderMLModelType = {}));
/**
 * How a 1D barcode type is read (setBarcodeTypeDecodingMethod); barcode types that aren't 1D ignore it.
 */
export var BarkoderDecodingMethod;
(function (BarkoderDecodingMethod) {
    /** The SDK's choice (default) */
    BarkoderDecodingMethod[BarkoderDecodingMethod["automatic"] = 0] = "automatic";
    BarkoderDecodingMethod[BarkoderDecodingMethod["segmented"] = 1] = "segmented";
    BarkoderDecodingMethod[BarkoderDecodingMethod["line"] = 2] = "line";
    BarkoderDecodingMethod[BarkoderDecodingMethod["lineAndSegmented"] = 3] = "lineAndSegmented";
})(BarkoderDecodingMethod || (BarkoderDecodingMethod = {}));
/**
 * Global options of the barKoder lib (setGlobalOption / getGlobalOption); they apply to every scanner in the app.
 */
export var BarkoderGlobalOption;
(function (BarkoderGlobalOption) {
    /** ML locator input size at decoding speed fast: long side in pixels (64-2048, rounded up to 32; 0 = built-in). Set before the scanner starts */
    BarkoderGlobalOption[BarkoderGlobalOption["mlInputSizeFast"] = 7] = "mlInputSizeFast";
    /** The same at decoding speed normal */
    BarkoderGlobalOption[BarkoderGlobalOption["mlInputSizeNormal"] = 8] = "mlInputSizeNormal";
    /** The same at decoding speed slow */
    BarkoderGlobalOption[BarkoderGlobalOption["mlInputSizeSlow"] = 9] = "mlInputSizeSlow";
    /** The same at decoding speed rigorous */
    BarkoderGlobalOption[BarkoderGlobalOption["mlInputSizeRigorous"] = 10] = "mlInputSizeRigorous";
    /** All CPU threads for decoding together (1-64; default 4, at most the cores; 0 = no limit) */
    BarkoderGlobalOption[BarkoderGlobalOption["maximumTotalThreads"] = 11] = "maximumTotalThreads";
})(BarkoderGlobalOption || (BarkoderGlobalOption = {}));
export class BarkoderConfig {
    constructor(config) {
        Object.assign(this, config);
    }
}
export class DekoderConfig {
    constructor(config) {
        Object.assign(this, config);
    }
}
export class BarkoderARConfig {
    constructor(config) {
        Object.assign(this, config);
    }
}
export class BarcodeConfig {
    constructor(config) {
        Object.assign(this, config);
    }
}
export class BarcodeConfigWithLength {
    constructor(config) {
        Object.assign(this, config);
    }
    setLengthRange(minLength, maxLength) {
        this.minLength = minLength;
        this.maxLength = maxLength;
    }
}
export class MSIBarcodeConfig {
    constructor(config) {
        Object.assign(this, config);
    }
    setLengthRange(minLength, maxLength) {
        this.minLength = minLength;
        this.maxLength = maxLength;
    }
}
export class Code39BarcodeConfig {
    constructor(config) {
        Object.assign(this, config);
    }
    setLengthRange(minLength, maxLength) {
        this.minLength = minLength;
        this.maxLength = maxLength;
    }
}
export class Code11BarcodeConfig {
    constructor(config) {
        Object.assign(this, config);
    }
    setLengthRange(minLength, maxLength) {
        this.minLength = minLength;
        this.maxLength = maxLength;
    }
}
export class BarcodeConfigWithDpmMode {
    constructor(config) {
        Object.assign(this, config);
    }
    setLengthRange(minLength, maxLength) {
        this.minLength = minLength;
        this.maxLength = maxLength;
    }
}
export class QRBarcodeConfig {
    constructor(config) {
        Object.assign(this, config);
    }
    setLengthRange(minLength, maxLength) {
        this.minLength = minLength;
        this.maxLength = maxLength;
    }
}
export class DatamatrixBarcodeConfig {
    constructor(config) {
        Object.assign(this, config);
    }
    setLengthRange(minLength, maxLength) {
        this.minLength = minLength;
        this.maxLength = maxLength;
    }
}
export class PDF417BarcodeConfig {
    constructor(config) {
        Object.assign(this, config);
    }
}
export class AztecBarcodeConfig {
    constructor(config) {
        Object.assign(this, config);
    }
}
export var IdDocumentMasterChecksumType;
(function (IdDocumentMasterChecksumType) {
    IdDocumentMasterChecksumType[IdDocumentMasterChecksumType["disabled"] = 0] = "disabled";
    IdDocumentMasterChecksumType[IdDocumentMasterChecksumType["enabled"] = 1] = "enabled";
})(IdDocumentMasterChecksumType || (IdDocumentMasterChecksumType = {}));
export class IdDocumentBarcodeConfig {
    constructor(config) {
        Object.assign(this, config);
    }
}
export class GeneralSettings {
    constructor(config) {
        Object.assign(this, config);
    }
    setROI(x, y, width, height) {
        this.roiX = x;
        this.roiY = y;
        this.roiWidth = width;
        this.roiHeight = height;
    }
}
export class BarkoderResult {
    constructor(resultMap) {
        if (Array.isArray(resultMap['decoderResults'])) {
            this.decoderResults = resultMap['decoderResults'].map((result) => new DecoderResult(result));
        }
        else {
            this.decoderResults = [];
        }
        this.resultThumbnailsAsBase64 = Array.isArray(resultMap['resultThumbnailsAsBase64'])
            ? resultMap['resultThumbnailsAsBase64']
                .map(thumbnail => this.convertToBase64(thumbnail))
                .filter((thumbnail) => thumbnail !== null)
            : null;
        this.resultImageAsBase64 = this.convertToBase64(resultMap['resultImageAsBase64']);
    }
    convertToBase64(data) {
        return data ? `data:image/jpeg;base64,${data}` : null;
    }
}
export class DecoderResult {
    constructor(resultMap) {
        this.barcodeType = resultMap['barcodeType'];
        this.barcodeTypeName = resultMap['barcodeTypeName'];
        this.binaryDataAsBase64 = resultMap['binaryDataAsBase64'];
        this.textualData = resultMap['textualData'];
        this.characterSet = resultMap['characterSet'] || null;
        this.extra = 'extra' in resultMap ? JSON.parse(resultMap['extra']) : null;
        this.mrzImagesAsBase64 = Array.isArray(resultMap['mrzImagesAsBase64'])
            ? resultMap['mrzImagesAsBase64'].map((image) => ({
                name: image.name,
                base64: `data:image/jpeg;base64,${image.base64}`,
            }))
            : [];
        this.locationPoints = Array.isArray(resultMap['locationPoints'])
            ? resultMap['locationPoints']
            : undefined;
        this.sadlImageAsBase64 = this.convertToBase64(resultMap['sadlImageAsBase64']);
        this.isMatched = resultMap['isMatched'];
    }
    convertToBase64(data) {
        return data ? `data:image/jpeg;base64,${data}` : null;
    }
}
export class BarkoderScanLayoutState {
    constructor(stateMap) {
        this.acceptState = stateMap['acceptState'];
        this.canReset = stateMap['canReset'];
        this.fieldsRead = stateMap['fieldsRead'];
        this.fieldCount = stateMap['fieldCount'];
        this.missing = Array.isArray(stateMap['missing']) ? stateMap['missing'] : [];
        this.label = stateMap['label'] ? new DecoderResult(stateMap['label']) : null;
    }
}
//# sourceMappingURL=definitions.js.map