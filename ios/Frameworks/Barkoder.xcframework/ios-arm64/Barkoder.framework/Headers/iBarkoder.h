#ifndef iBarkoder_h
#define iBarkoder_h

#import <Foundation/Foundation.h>
#import <CoreImage/CoreImage.h>
#import <CoreMedia/CoreMedia.h>
#if TARGET_OS_IOS
#import <UIKit/UIKit.h>
#else
#endif

// The framework is built with hidden symbols (GCC_SYMBOLS_PRIVATE_EXTERN, also hides Objective-C classes):
// every public class is marked visible.
#define BK_OBJC_API __attribute__((visibility("default")))



typedef enum {
    GlobalOption_SetMaximumThreads = 0,
    GlobalOption_UseGPU,
    GlobalOption_MulticodeCachingEnabled,
    GlobalOption_MulticodeCachingDuration,
    GlobalOption_LazyInitEnable,
    GlobalOption_RestultLocationPreview,
    GlobalOption_DisableGPUCompletely,
    // ML locator input per decoding speed: long side in pixels (64-2048, rounded up to 32; 0 = built-in 384 / 512 /
    // 640 / 1024); set before initialization, the custom option ml_input_size_* overrides it
    GlobalOption_MLInputSizeFast,
    GlobalOption_MLInputSizeNormal,
    GlobalOption_MLInputSizeSlow,
    GlobalOption_MLInputSizeRigorous,
    // the CPU threads for decoding in all (max_total_threads, 1-64, default 4 at most the cores; 0 = no limit): the
    // threads of the images decoded at once (GlobalOption_SetMaximumThreads, default 2) and the helper threads of their
    // ML networks together; only GlobalOption_SetMaximumThreads set: this = max(that, the default); below it: raised to it
    GlobalOption_SetMaximumTotalThreads
} GlobalOption;

// ML model types (NSBarkoder::BKModelType, Config's ML model calls): fixed values, new types come after them.
// Swift: BKModelType.locator / .mrzOcr
typedef NS_ENUM(NSInteger, BKModelType) {
    BKModelTypeLocator = 0,     // the ML localizer (barcode / document regions)
    BKModelTypeMrzOcr = 1       // the MRZ character reader (builds with the ML MRZ reader)
};

typedef enum {
    Fast = 0,
    Normal,
    Slow,
    Rigorous
} DecodingSpeed;

/** Pixel layout of an image given to the decoder (the C++ BKColorFormat): rows of width pixels; a 4:2:0 chroma plane
 *  follows its Y plane directly ((width + 1) / 2 samples per row, (height + 1) / 2 rows; full range, BT.601). The
 *  decoders read the gray (Y); the colour stays in the caller's memory for the features that read it after decoding.
 *  Camera frames: decodeSampleBufferAsync (BGRA; 420v / 420f with their chroma, strides, range and matrix). */
typedef enum {
    Grayscale = 0,
    YUV,            // 8-bit luma only
    BGRA,
    RGBA,
    RGB,            // 3 bytes per pixel
    BGR,
    NV12,           // Y plane, then interleaved U, V
    NV21,           // Y plane, then interleaved V, U
    I420            // Y, U, V planes
} ColorFormat;

typedef enum {
    Aztec,
    AztecCompact,
    QR,
    QRMicro,
    Code128,
    Code93,
    Code39,
    Codabar,
    Code11,
    Msi,
    UpcA,
    UpcE,
    UpcE1,
    Ean13,
    Ean8,
    PDF417,
    PDF417Micro,
    Datamatrix,
    Code25,
    Interleaved25,
    ITF14,
    IATA25,
    Matrix25,
    Datalogic25,
    COOP25,
    Code32,
    Telepen,
    Dotcode,
    IDDocument,
    Databar14,
    DatabarLimited,
    DatabarExpanded,
    PostalIMB,
    Postnet,
    Planet,
    AustralianPost,
    RoyalMail,
    KIX,
    JapanesePost,
    MaxiCode,
    OCRText,
    RMQR = 41,       // rMQR, Rectangular Micro QR (ISO/IEC 23941); new types: explicit values
    Pharmacode = 42,            // Laetus Pharmacode, one track
    PharmacodeTwoTrack = 43,    // Laetus Pharmacode, two track
    UPU4State = 44,     // UPU S18d 4-state ID-tag (J18C / J18D)
    CanadaPost = 45,    // Canada Post 4-state (D52.01 / D82.02)
    HanXin = 46,    // Han Xin Code (GB/T 21049-2022)
    Mailmark = 47,      // Royal Mail Mailmark 4-state, barcode C (66 bars) / L (78 bars)
    CEPNet = 48         // Brazil CEPNet (Correios, Postnet bars, 8 digits + check digit)
    
} DecoderType;


typedef enum {
    Disabled = 0,
    Automatic,
    GS1,
    AAMVA,
    SADL,
    BCBP
} Formatting;

// How a 1D decoder type is read (SpecificConfig.decodingMethod; the other decoders ignore it). Default = the SDK's choice;
// a decoder type without the requested method keeps the one it has. UPC-A / UPC-E / UPC-E1 / EAN-13 / EAN-8, ITF / ITF-14
// and Code 39 / Code 32 share one decoder each, which uses the union of their methods.
typedef enum {
    DecodingMethod_Default = 0,
    DecodingMethod_Segmented,
    DecodingMethod_Line,
    DecodingMethod_LineAndSegmented
} DecodingMethod;

//==========================================================================
// BKImage
//==========================================================================
@class BKLocation;

BK_OBJC_API @interface Image : NSObject
- (id)initWithPixels:(uint8_t *)pixels width: (int) width height: (int) height  colorFormat: (ColorFormat) colorFormat;

@property (nonatomic, readwrite) uint8_t* pixels;
@property (nonatomic, readonly) int width;
@property (nonatomic, readonly) int height;
@property (nonatomic, readonly) ColorFormat colorFormat;
/** Optional: areas of this image not to decode in decodeImageAsync (corners in its pixels, in order around each area;
 *  locationName is ignored). Candidate regions and results they cover above the custom option skip_locations_cover
 *  percent (default 60) are left out. nil or empty: the whole image is decoded. */
@property (nonatomic, readwrite, retain) NSArray<BKLocation*>* _Nullable skipLocations;

@end

//==========================================================================
// Specific Config
//==========================================================================
BK_OBJC_API @interface SpecificConfig : NSObject
- (id)initWithDecoderType:(DecoderType)decoderType;
- (int)setLengthRangeWithMinimum:(int)minimumLength maximum: (int) maximumLength;
- (DecoderType)decoderType;
- (bool)isLicensed;
- (NSString *) typeName;

typedef enum {
    Checksum_Disabled,
    Checksum_Enabled
} StandardChecksum;


@property (nonatomic, readwrite) bool enabled;
@property (nonatomic, readwrite) int expectedCount;
@property (nonatomic, readwrite) DecodingMethod decodingMethod;   // 1D decoder types only
@property (nonatomic, readonly) int minimumLength;
@property (nonatomic, readonly) int maximumLength;
@end


//==========================================================================
// Code 11 Config
//==========================================================================
BK_OBJC_API @interface Code11Config : SpecificConfig
typedef enum {
    Code11_Checksum_Disabled,
    Code11_Checksum_Single,
    Code11_Checksum_Double
} Code11Checksum;

@property (nonatomic, readwrite) Code11Checksum checksum;

- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Code 25 Config
//==========================================================================
BK_OBJC_API @interface Code25Config : SpecificConfig


@property (nonatomic, readwrite) StandardChecksum checksum;

- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// IATA 25 Config
//==========================================================================
BK_OBJC_API @interface IATA25Config : SpecificConfig
@property (nonatomic, readwrite) StandardChecksum checksum;
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Matrix 25 Config
//==========================================================================
BK_OBJC_API @interface Matrix25Config : SpecificConfig
@property (nonatomic, readwrite) StandardChecksum checksum;
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Datalogic 25 Config
//==========================================================================
BK_OBJC_API @interface Datalogic25Config : SpecificConfig
@property (nonatomic, readwrite) StandardChecksum checksum;
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// COOP 25 Config
//==========================================================================
BK_OBJC_API @interface COOP25Config : SpecificConfig
@property (nonatomic, readwrite) StandardChecksum checksum;
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Interleaved 2 of 5 Config
//==========================================================================
BK_OBJC_API @interface Interleaved25Config : SpecificConfig

@property (nonatomic, readwrite) StandardChecksum checksum;

- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// ITF14 Config
//==========================================================================
BK_OBJC_API @interface ITF14Config : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Code 39 Config
//==========================================================================
BK_OBJC_API @interface Code39Config : SpecificConfig
typedef enum  {
    Code39_Checksum_Disabled,
    Code39_Checksum_Enabled
} Code39Checksum;

@property (nonatomic, readwrite) Code39Checksum checksum;

- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Telepen Config
//==========================================================================
BK_OBJC_API @interface TelepenConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Postal IMB Config
//==========================================================================
BK_OBJC_API @interface PostalIMBConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Postnet Config
//==========================================================================
BK_OBJC_API @interface PostnetConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Planet Config
//==========================================================================
BK_OBJC_API @interface PlanetConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// AustralianPost Config
//==========================================================================
BK_OBJC_API @interface AustralianPostConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Royal Mail Config
//==========================================================================
BK_OBJC_API @interface RoyalMailConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Japanese Post Config
//==========================================================================
BK_OBJC_API @interface JapanesePostConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end


//==========================================================================
// KIX Config
//==========================================================================
BK_OBJC_API @interface KIXConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// UPU 4-State Config (UPU S18d ID-tag)
//==========================================================================
BK_OBJC_API @interface UPU4StateConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Canada Post Config (4-state D52.01 / D82.02)
//==========================================================================
BK_OBJC_API @interface CanadaPostConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Mailmark Config (Royal Mail Mailmark 4-state barcodes C and L)
//==========================================================================
BK_OBJC_API @interface MailmarkConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// CEPNet Config (Brazil, Correios: Postnet bars with 8 digits + check digit)
//==========================================================================
BK_OBJC_API @interface CEPNetConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Pharmacode Configs (Laetus Pharmacode). minimumLength / maximumLength: the number of bars (2 - 16; 0 = at least 4, at
// most 16). The value is read left to right as the frame is shown on the screen (Config frameRotation); the result's extra
// "pharmacode_reversed" holds the value of the bars read the other way.
//==========================================================================
BK_OBJC_API @interface PharmacodeConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

BK_OBJC_API @interface PharmacodeTwoTrackConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Dotcode Config
//==========================================================================
BK_OBJC_API @interface DotcodeConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Code32 Config
//==========================================================================
BK_OBJC_API @interface Code32Config : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Msi Config
//==========================================================================
BK_OBJC_API @interface MsiConfig : SpecificConfig
typedef enum  {
    Msi_Checksum_Disabled,
    Msi_Checksum_Mod10,
    Msi_Checksum_Mod11,
    Msi_Checksum_Mod1010,
    Msi_Checksum_Mod1110,
    Msi_Checksum_Mod11IBM,
    Msi_Checksum_Mod1110IBM
} MsiChecksum;

@property (nonatomic, readwrite) MsiChecksum checksum;

- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Aztec Config
//==========================================================================
BK_OBJC_API @interface AztecConfig : SpecificConfig
@property (nonatomic, readwrite) int deblur;   // blurred symbols, Aztec and Aztec Compact: 0 off (default), 1 .. 2 best and slowest, above 2 = 2 (module equaliser + mode message from the equalised rings; 2 + blurred-bullseye search)
@property (nonatomic, readwrite) int smartGrid;   // module grid pass on unread ML 2D regions (Aztec and Aztec Compact): -1 by decoding speed (default), 0 off, 1 .. 3
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// MaxiCode Config
//==========================================================================
BK_OBJC_API @interface MaxiCodeConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Datamatrix Config
//==========================================================================
BK_OBJC_API @interface DatamatrixConfig : SpecificConfig
@property (nonatomic, readwrite) int dpmMode;
@property (nonatomic, readwrite) int deblur;   // blurred symbols: 0 off (default), 1 fast .. 3 best and slowest, above 3 = 3 (module equaliser; 2 + grid network starts, 3 + more)
@property (nonatomic, readwrite) int effort;      // decoding effort: -1 by decoding speed (default), 0 the plain decoder, 1 + lattice pass, 2 + blind grid
@property (nonatomic, readwrite) int smartGrid;   // module grid pass on unread ML 2D regions: -1 by decoding speed (default), 0 off, 1 .. 3 (largest crop 128 / 256 / 384)
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// AztecCompact Config
//==========================================================================
BK_OBJC_API @interface AztecCompactConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// QR Config
//==========================================================================
BK_OBJC_API @interface QRConfig : SpecificConfig
@property (nonatomic, readwrite) bool multiPartMerge;
@property (nonatomic, readwrite) int dpmMode;
@property (nonatomic, readwrite) int deblur;   // blurred symbols: 0 off (default), 1 fast .. 3 best and slowest, above 3 = 3 (module equaliser; 2 + pattern grid, 3 + blur finder search)
@property (nonatomic, readwrite) int effort;      // decoding effort (QR and Micro QR): -1 by decoding speed (default), 0 the plain decoder, 1 .. 3
@property (nonatomic, readwrite) int smartGrid;   // module grid pass on unread ML 2D regions: -1 by decoding speed (default), 0 off, 1 .. 3 (largest crop 128 / 256 / 384)
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// QRMicro Config
//==========================================================================
BK_OBJC_API @interface QRMicroConfig : SpecificConfig
@property (nonatomic, readwrite) int dpmMode;
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// rMQR Config (Rectangular Micro QR, ISO/IEC 23941)
//==========================================================================
BK_OBJC_API @interface RMQRConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Han Xin Config (Han Xin Code, GB/T 21049-2022)
//==========================================================================
BK_OBJC_API @interface HanXinConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Code128 Config
//==========================================================================
BK_OBJC_API @interface Code128Config : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Code93 Config
//==========================================================================
BK_OBJC_API @interface Code93Config : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Codabar Config
//==========================================================================
BK_OBJC_API @interface CodabarConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// UpcA Config
//==========================================================================
BK_OBJC_API @interface UpcAConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// UpcE Config
//==========================================================================
BK_OBJC_API @interface UpcEConfig : SpecificConfig
@property (nonatomic, readwrite) bool expandToUPCA;
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// UpcE1 Config
//==========================================================================
BK_OBJC_API @interface UpcE1Config : SpecificConfig
@property (nonatomic, readwrite) bool expandToUPCA;
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Ean13 Config
//==========================================================================
BK_OBJC_API @interface Ean13Config : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Ean8 Config
//==========================================================================
BK_OBJC_API @interface Ean8Config : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// PDF417 Config
//==========================================================================
BK_OBJC_API @interface PDF417Config : SpecificConfig
@property (nonatomic, readwrite) int deblur;   // blurred symbols: 0 off (default), 1 fast .. 3 best and slowest, above 3 = 3 (cell equaliser + plane fit; 2 + template retry, 3 + refits)
@property (nonatomic, readwrite) int effort;      // decoding effort (also MicroPDF417): -1 by decoding speed (default), 0 .. 3
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// PDF417Micro Config
//==========================================================================
BK_OBJC_API @interface PDF417MicroConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Databar 14 Config
//==========================================================================
BK_OBJC_API @interface Databar14Config : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Databar Limited Config
//==========================================================================
BK_OBJC_API @interface DatabarLimitedConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Databar Expanded Config
//==========================================================================
BK_OBJC_API @interface DatabarExpandedConfig : SpecificConfig
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// ID Document Config
//==========================================================================
BK_OBJC_API @interface IDDocumentConfig : SpecificConfig
@property (nonatomic, readwrite) StandardChecksum masterChecksum;
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// OCR Text Config
//==========================================================================
BK_OBJC_API @interface OCRTextConfig : SpecificConfig
// The recognition languages: BCP 47 codes without a region, the ISO 639-1 language plus the ISO 15924 script where a
// language is written in two scripts (@"en", @"de", @"sr-Latn", @"sr-Cyrl", @"zh-Hans", ...). Several languages are read
// at once (e.g. @[@"en", @"de"]: English and German); the order is the priority. +[Config getAvailableTextLanguages] lists
// the codes this build reads. Matched case-insensitively; unknown or unsupported codes are ignored. Empty or nil
// (default): the recognizer's default languages (Apple Vision: English; barKoder's own models: every language they read).
// Tags match by language and script: a region is ignored (@"en-US" = @"en"), a tag without a script selects
// every script of its language (@"sr" = @"sr-Latn" + @"sr-Cyrl").
@property (nonatomic, copy, null_resettable) NSArray<NSString *> *languages;
- (id)initWithDecoderType:(DecoderType)decoderType;
@end

//==========================================================================
// Config
//==========================================================================
@class Config;

BK_OBJC_API @interface ConfigResponse : NSObject
typedef enum {
    Result_OK,
    Result_Error,
    Result_Warning,
} Result;

@property (nonatomic, readwrite, retain) Config* config;
@property (nonatomic, readwrite) Result result;
@property (nonatomic, readonly, retain) NSString* message;
@end

//==========================================================================
// LicenseCheckResult
//==========================================================================
BK_OBJC_API @interface LicenseCheckResult : NSObject
typedef enum {
    LC_OK = 0,
    LC_OK_NeedServer,
    LC_Error,
} LicenseCheckCode;

@property (nonatomic, readwrite) LicenseCheckCode code;
@property (nonatomic, readwrite, retain) NSString* message;
@end

//==========================================================================
// Config
//==========================================================================
//@interface Config : NSObject
BK_OBJC_API @interface Config : NSObject <NSCopying>
+(ConfigResponse*)configWithLicenseKey:(NSString*)key licenseCheckHandler:(void (^_Nullable)(LicenseCheckResult * _Nonnull result))callback;

+(int) setGlobalOption: (GlobalOption) option value: (int) value;
+(int) getGlobalOption: (GlobalOption) option;
+(void)setcustomOptionGlobal: (NSString *_Nonnull)option value:(int) value;

// ML models by type (NSBarkoder::Config, Config.hpp): every call names the type, and an index counts the models of that
// type only: the build's models of the type first (index 0 = the type's default), then the added ones. Every model carries
// the metadata the SDK needs; one this SDK cannot read, or one of another type, is refused when added.
// Global; best before the first decoding (selecting a model prepares its Core ML caches), safe at any time.
// add*: the model's index within its type; -1: refused, -2: a model of another type (error, if not NULL, says why); the
// same name + bytes again returns the same index.
+(int)addMLModelFile:(BKModelType)type path:(NSString *_Nonnull)path name:(NSString *_Nullable)name error:(NSString *_Nullable *_Nullable)error;
+(int)addMLModelData:(BKModelType)type data:(NSData *_Nonnull)data name:(NSString *_Nullable)name error:(NSString *_Nullable *_Nullable)error;
// every .bkm of the type in a folder (e.g. Documents/models; files of other types are skipped): the number of the folder's
// models of the type now available, -1: unreadable folder; error lists the refused files
+(int)addMLModelFolder:(BKModelType)type path:(NSString *_Nonnull)path error:(NSString *_Nullable *_Nullable)error;
+(int)getMLModelCount:(BKModelType)type;
// index (within the type), type ("locator" / "mrz_ocr"), name, source, default, state, error and for a loaded model
// weights, classes, barcodeClasses, documentClasses, blur, sizes, groups, metaName / metaArch / metaCreated; nil for a
// wrong index
+(NSDictionary<NSString*, id>* _Nullable)getMLModelInfo:(BKModelType)type index:(int)index;
// 0, or -1 (error says why; the current model stays selected)
+(int)setMLModel:(BKModelType)type index:(int)index error:(NSString *_Nullable *_Nullable)error;
+(int)setMLModelByName:(BKModelType)type name:(NSString *_Nonnull)name error:(NSString *_Nullable *_Nullable)error;
// the selected model's index within the type (0 = the build's default; -1: no model of the type)
+(int)getMLModel:(BKModelType)type;
// the OCR Text recognition languages this build reads (the codes OCRTextConfig.languages accepts): barKoder's own text
// models: the languages of their character set; Apple Vision: the languages of its accurate recognizer on this OS
// version; empty without the OCR Text decoder. Global; can be called before the license initialization.
+(NSArray<NSString *> * _Nonnull)getAvailableTextLanguages;
// checks a scan layout (the JSON of scanLayout) without setting it: an empty string when the SDK can use it, else what
// is wrong with it
+(NSString * _Nonnull)checkScanLayout:(NSString * _Nonnull)layout;
// scan layouts: forgets what this config collected of its labels (the next frame starts anew): the end of a "manual"
// collection, when the user accepts the label (take the last result) or resets it
-(void)resetScanLayout;
// scan layouts, tracked anchor: where the anchor barcode of the label being collected is in the next frame given to the
// decoder, from the app's tracker, when that frame may not show or decode it (the user moved closer to a field); text: the
// anchor's text (the anchor field's "raw" in formattedJSON; nil or empty clears it), corners: x0, y0, ... x3, y3 in that
// frame's image pixels, in the order of the anchor field's "location". Set it right before the frame goes to the decoder
// (decodeSampleBufferAsync etc.: it belongs to that frame). Used by that frame only, when it decodes no barcode with this
// text and the label's collection is active; its Layout results carry extra "layout_tracked" = "1" (docs/scan-layout.md,
// "Tracked anchor")
-(void)setScanLayoutAnchor:(NSString * _Nullable)text corners:(NSArray<NSNumber *> * _Nullable)corners;
+(NSDictionary<NSString*, NSString*>* _Nonnull)getLicenseInfo;

@property (nonatomic, readonly, retain) AztecConfig* _Nonnull aztec;
@property (nonatomic, readonly, retain) AztecCompactConfig* _Nonnull aztecCompact;
@property (nonatomic, readonly, retain) QRConfig* _Nonnull qr;
@property (nonatomic, readonly, retain) QRMicroConfig* _Nonnull qrMicro;
@property (nonatomic, readonly, retain) RMQRConfig* _Nonnull rmqr;
@property (nonatomic, readonly, retain) HanXinConfig* _Nonnull hanXin;
@property (nonatomic, readonly, retain) Code128Config* _Nonnull code128;
@property (nonatomic, readonly, retain) Code93Config* _Nonnull code93;
@property (nonatomic, readonly, retain) Code39Config* _Nonnull code39;
@property (nonatomic, readonly, retain) TelepenConfig* _Nonnull telepen;
@property (nonatomic, readonly, retain) DotcodeConfig* _Nonnull dotcode;
@property (nonatomic, readonly, retain) Code32Config* _Nonnull code32;
@property (nonatomic, readonly, retain) CodabarConfig* _Nonnull codabar;
@property (nonatomic, readonly, retain) Code11Config* _Nonnull code11;
@property (nonatomic, readonly, retain) MsiConfig* _Nonnull msi;
@property (nonatomic, readonly, retain) Code25Config* _Nonnull code25;
@property (nonatomic, readonly, retain) IATA25Config* _Nonnull iata25;
@property (nonatomic, readonly, retain) Matrix25Config* _Nonnull matrix25;
@property (nonatomic, readonly, retain) Datalogic25Config* _Nonnull datalogic25;
@property (nonatomic, readonly, retain) COOP25Config* _Nonnull coop25;
@property (nonatomic, readonly, retain) Interleaved25Config* _Nonnull interleaved25;
@property (nonatomic, readonly, retain) ITF14Config* _Nonnull itf14;
@property (nonatomic, readonly, retain) UpcAConfig* _Nonnull upcA;
@property (nonatomic, readonly, retain) UpcEConfig* _Nonnull upcE;
@property (nonatomic, readonly, retain) UpcE1Config* _Nonnull upcE1;
@property (nonatomic, readonly, retain) Ean13Config* _Nonnull ean13;
@property (nonatomic, readonly, retain) Ean8Config* _Nonnull ean8;
@property (nonatomic, readonly, retain) PDF417Config* _Nonnull PDF417;
@property (nonatomic, readonly, retain) PDF417MicroConfig* _Nonnull PDF417Micro;
@property (nonatomic, readonly, retain) DatamatrixConfig* _Nonnull datamatrix;
@property (nonatomic, readonly, retain) Databar14Config* _Nonnull databar14;
@property (nonatomic, readonly, retain) DatabarLimitedConfig* _Nonnull databarLimited;
@property (nonatomic, readonly, retain) DatabarExpandedConfig* _Nonnull databarExpanded;
@property (nonatomic, readonly, retain) PostalIMBConfig* _Nonnull postalIMB;
@property (nonatomic, readonly, retain) PostnetConfig* _Nonnull postnet;
@property (nonatomic, readonly, retain) PlanetConfig* _Nonnull planet;
@property (nonatomic, readonly, retain) AustralianPostConfig* _Nonnull australianPost;
@property (nonatomic, readonly, retain) RoyalMailConfig* _Nonnull royalMail;
@property (nonatomic, readonly, retain) JapanesePostConfig* _Nonnull japanesePost;
@property (nonatomic, readonly, retain) KIXConfig* _Nonnull kix;
@property (nonatomic, readonly, retain) UPU4StateConfig* _Nonnull upu4State;
@property (nonatomic, readonly, retain) CanadaPostConfig* _Nonnull canadaPost;
@property (nonatomic, readonly, retain) PharmacodeConfig* _Nonnull pharmacode;
@property (nonatomic, readonly, retain) PharmacodeTwoTrackConfig* _Nonnull pharmacodeTwoTrack;
@property (nonatomic, readonly, retain) MailmarkConfig* _Nonnull mailmark;
@property (nonatomic, readonly, retain) CEPNetConfig* _Nonnull cepnet;
@property (nonatomic, readonly, retain) MaxiCodeConfig* _Nonnull maxiCode;

@property (nonatomic, readonly, retain) IDDocumentConfig* _Nonnull idDocument;
@property (nonatomic, readonly, retain) OCRTextConfig* _Nonnull ocrText;

@property (nonatomic, readwrite) DecodingSpeed decodingSpeed;
@property (nonatomic, readwrite) NSString * _Nonnull encodingCharacterSet;
@property (nonatomic, readwrite) Formatting formatting;
@property (nonatomic, readwrite) int maximumResultsCount;
@property (nonatomic, readwrite) int duplicatesDelayMs;
/// Time limit of one frame's decoding in milliseconds; 0 (default) = no limit. When it is up, the frame returns what it has read so far.
@property (nonatomic, readwrite) int decodingTimeoutMs;
@property (nonatomic, readwrite, copy) NSString * _Nonnull matchFilter;
@property (nonatomic, readwrite) bool returnOnlyMatchedResults;
// Scan layouts (JSON, docs/scan-layout.md): labels described as an anchor barcode plus text / barcode fields around it.
// Every decoded barcode that is a layout's anchor returns one result of type BT_Layout instead of the barcode: its text
// a "name: value" line per field, extra "formattedJSON" the fields in detail, extraLocations the fields' corners.
// Empty (default): none. Needs the OCR Text licence and the custom option enable_ocr_functionality
@property (nonatomic, readwrite, copy) NSString * _Nonnull scanLayout;
@property (nonatomic, readwrite) bool upcEanDeblur;
@property (nonatomic, readwrite) int code128Deblur;   // 0 off, 1 fast, 2 normal, 3 slow
@property (nonatomic, readwrite) bool enableMisshaped1D;
@property (nonatomic, readwrite) bool enableVINRestrictions;
@property (nonatomic, readwrite) int enableComposite;
// Clockwise rotation in degrees (0, 90, 180, 270) that turns the frames given to the decoder upright as the user sees them
// on the screen; the camera view sets it on every orientation change (0 for images that are already upright). Used where a
// code has no reading direction of its own: Pharmacode values are read left to right as shown on the screen.
@property (nonatomic, readwrite) int frameRotation;


-(void)setEnabledDecoders:(NSArray<NSNumber*>* _Nonnull)decoders;
-(NSArray<NSNumber*>* _Nonnull)getEnabledDecoders; // returns array of NSNumbers, getIntValue and cast to DecoderType
-(NSArray<NSNumber*>* _Nonnull)getAvailableDecoders; // returns array of NSNumbers, getIntValue and cast to DecoderType
-(SpecificConfig* _Nonnull)getConfigForDecoder:(DecoderType)decoderType;
-(void)setRegionOfInterestWithLeft:(float)left top:(float)top width:(float)width height:(float)height;
-(CGRect)regionOfInterest;
-(NSString * _Nonnull )getDeviceId;
-(NSString * _Nonnull )getLicenseErrorMessage;
-(int )getcustomOption: (NSString *_Nonnull)option;
-(void)setcustomOption: (NSString *_Nonnull)option value:(int) value;
// text custom options (Config::SetCustomOptionString): 0, or -1 for an option this build does not know
-(int)setcustomOptionString: (NSString *_Nonnull)option value:(NSString *_Nonnull) value;
// the text of a custom option set with setcustomOptionString (empty: not known or not set)
-(NSString *_Nonnull)getcustomOptionString: (NSString *_Nonnull)option;


@end

//==========================================================================
// BKDecoderResult
//==========================================================================
typedef enum {
    BT_Aztec = 0,
    BT_AztecCompact,
    BT_QR,
    BT_QRMicro,
    BT_Code128,
    BT_Code93,
    BT_Code39,
    BT_Codabar,
    BT_Code11,
    BT_Msi,
    BT_UpcA,
    BT_UpcE,
    BT_UpcE1,
    BT_Ean13,
    BT_Ean8,
    BT_PDF417,
    BT_PDF417Micro,
    BT_Datamatrix,
    BT_Code25,
    BT_Interleaved25,
    BT_ITF14,
    BT_IATA25,
    BT_Matrix25,
    BT_Datalogic25,
    BT_COOP25,
    BT_Code32,
    BT_Telepen,
    BT_Dotcode,
    BT_ID_Document,
    BT_ID_Picture,
    BT_ID_MRZ2,
    BT_ID_MRZ3,
    BT_Databar14,
    BT_DatabarLimited,
    BT_DatabarExpanded,
    BT_PostalIMB,
    BT_Postnet,
    BT_Planet,
    BT_AustralianPost,
    BT_RoyalMail,
    BT_KIX,
    BT_JapanesePost,
    BT_MaxiCode,
    BT_OCRText,
    BT_Layout,      // a label read by a scan layout (Config scanLayout)
    BT_RMQR = 45,    // rMQR, Rectangular Micro QR (ISO/IEC 23941); new types: explicit values
    BT_Pharmacode = 46,         // Laetus Pharmacode, one track: extra "pharmacode_reversed" = the value read the other way
    BT_PharmacodeTwoTrack = 47, // Laetus Pharmacode, two track
    BT_UPU4State = 48,      // UPU S18d 4-state ID-tag (J18C / J18D)
    BT_CanadaPost = 49,     // Canada Post 4-state (D52.01 / D82.02)
    BT_HanXin = 50, // Han Xin Code (GB/T 21049-2022)
    BT_Mailmark = 51,       // Royal Mail Mailmark 4-state C / L: text = the application string (22 / 26 characters)
    BT_CEPNet = 52          // Brazil CEPNet: text = 8 digits + check digit

} BarcodeType;


BK_OBJC_API @interface BKLocation : NSObject {
    CGPoint location[4];
}
@property (nonatomic, readwrite, retain) NSString *locationName;

/** An area by its four corners (in order around it), e.g. for the decode calls' skipLocations (decodeSampleBufferAsync,
 *  decodeImageInMemory, decodeImage, Image.skipLocations for decodeImageAsync) */
-(instancetype) initWithPoints:(CGPoint*)points locationName:(NSString* _Nullable)locationName;

-(CGPoint*) getLocationPoints;

@end;

BK_OBJC_API @interface BKImageDescriptor : NSObject

#if TARGET_OS_OSX
@property (nonatomic, strong) NSImage *image;
#else
@property (nonatomic, strong) UIImage *image;
#endif

@property (nonatomic, strong) NSString *name;

- (instancetype)initWithImage:(

#if TARGET_OS_OSX
NSImage
#else
UIImage
#endif
    *)image name:(NSString *)name;

@end

BK_OBJC_API @interface BKDecoderResult : NSObject {
    CGPoint location[4];
}

@property (nonatomic, readwrite) BarcodeType barcodeType;
@property (nonatomic, readwrite, retain) NSString* barcodeTypeName;
@property (nonatomic, readwrite, retain) NSData* binaryData;
@property (nonatomic, readwrite, retain) NSString* textualData;
@property (nonatomic, readwrite, retain) NSString* characterSet;
@property (nonatomic, readwrite, retain) NSDictionary* extra;
@property (nonatomic, readwrite, retain) NSArray<BKLocation*>* extraLocations;
@property (nonatomic, readwrite, retain) NSArray<BKImageDescriptor*>* images;
@property (nonatomic, readwrite) bool isMatched;
// 0 .. 1 for OCR Text and Layout results (how sure the recognizer is of the text; a Layout result: the average of its
// text fields, each field's own in extra formattedJSON), 0 for barcodes
@property (nonatomic, readwrite) float confidence;

-(int)polygonPointCount;
-(CGPoint)polygonPointAt:(int)index;
-(NSString*)getStringForKey:(NSString*)key;
-(NSArray<NSString*>*)getAllKeys;
-(CGPoint)locationAt:(int)index;
-(CGPoint*) getLocationPoints;
-(BKLocation *)getLocationFromExtras:(NSString *)locationName;
-(NSArray *)getLocationsNamesFromExtras;


@end
@compatibility_alias DecoderResult BKDecoderResult;


//==========================================================================
// iBarkoder
//==========================================================================
/** A barcode the locator sees in a frame but nothing read (custom option candidate_detect 1; +[iBarkoder getFrameCandidates]).
 *  The same place keeps its candidateId over the frames of the config and its copies. */
BK_OBJC_API @interface BKCandidate : NSObject
@property (nonatomic, readonly) int candidateId;      // Android FrameCandidate.id, C++ BKFrameCandidate::id
@property (nonatomic, readonly, strong) NSArray<NSValue*> * _Nonnull points;   // 4 corners in the frame's pixels (as a result's location):
                                                                               // CGPoint values on iOS (CGPointValue), NSPoint on macOS (pointValue)
@property (nonatomic, readonly) int state;            // 0 seen, 1 stable (seen candidate_stable_ms and candidate_stable_frames), 2 boosted by auto boost
@property (nonatomic, readonly) int ageMs;            // since it was first seen
@property (nonatomic, readonly) int frames;           // frames it was seen in
@property (nonatomic, readonly) float score;          // the locator's score (0 .. 1)
@property (nonatomic, readonly) int symbologyClass;   // 0 1D, 1 stacked, 2 PDF417, 3 2D, 4 dotted, 5 MaxiCode, 6 postal
@property (nonatomic, readonly, strong) NSArray<NSNumber*> * _Nonnull classProbs;   // the locator's probability of each class (same order);
                                                                                    // Android FrameCandidate.classProb, C++ classProb
@property (nonatomic, readonly) float dpmProb;        // the locator's probability of a direct part mark
@end

BK_OBJC_API @interface iBarkoder : NSObject
+(NSString *) GetLibVersion;
+(bool) IsStringVINCompliant: (NSString *) VINString checkLevel: (int) checkLevel;
+(bool) IsDecoderBusy;

+(NSArray<BKDecoderResult*>*)decodeImage:(Config*)config imageRef:(void*)imageRef imageWidth:(int)width imageHeight:(int) height;
+(NSArray<BKDecoderResult*>*)decodeImage:(Config*)config imageRef:(void*)imageRef imageWidth:(int)width imageHeight:(int) height colorFormat: (ColorFormat) colorFormat;

+(NSArray<BKDecoderResult*>*)decodeImageInMemory:(Config*)config imagePixels:(uint8_t*)pixels imageWidth:(int)width imageHeight:(int) height;
+(NSArray<BKDecoderResult*>*)decodeImageInMemory:(Config*)config imagePixels:(uint8_t*)pixels imageWidth:(int)width imageHeight:(int) height colorFormat: (ColorFormat) colorFormat;
/** decodeImage / decodeImageInMemory with areas of the image not to decode (corners in the image's pixels): candidate
 *  regions and results they cover above the custom option skip_locations_cover percent (default 60) are left out; nil or
 *  empty: the whole image. (decodeImageAsync: Image.skipLocations.) */
+(NSArray<BKDecoderResult*>*)decodeImage:(Config*)config imageRef:(void*)imageRef imageWidth:(int)width imageHeight:(int) height colorFormat: (ColorFormat) colorFormat skipLocations:(NSArray<BKLocation*>* _Nullable)skipLocations;
+(NSArray<BKDecoderResult*>*)decodeImageInMemory:(Config*)config imagePixels:(uint8_t*)pixels imageWidth:(int)width imageHeight:(int) height colorFormat: (ColorFormat) colorFormat skipLocations:(NSArray<BKLocation*>* _Nullable)skipLocations;
/** Scan layouts, for tools such as a layout editor: decodes the image `frames` times (1 to 10: the frames of one label,
 *  for layouts that collect their fields) with `layout` instead of config.scanLayout (restored after) and returns what
 *  the layout pass did as JSON (docs/scan-layout.md, "Layout report"); layout @"" reads every text line of the whole
 *  frame around the barcodes. Synchronous; use a config that is not decoding camera frames at the same time. */
+(NSString*)analyzeScanLayout:(Config*)config imagePixels:(uint8_t*)pixels imageWidth:(int)width imageHeight:(int)height colorFormat:(ColorFormat)colorFormat layout:(NSString*)layout frames:(int)frames;

+(int) decodeImageAsync:(Config*)config image: (Image*) image callback:(void (^)(NSArray<BKDecoderResult*>*, Image*)) callback;
+(int) decodeSampleBufferAsync:(Config*)config sampleBuffer:(CMSampleBufferRef)sampleBuffer callback:(void (^)(NSArray<BKDecoderResult*>*, CMSampleBufferRef)) callback;
/** The frame candidates of the frame whose callback is running (custom option candidate_detect 1 of its config; empty
 *  otherwise). Call it inside the decode callback, before handing anything to another queue: it belongs to the thread. */
+(NSArray<BKCandidate*>* _Nonnull) getFrameCandidates;
/** decodeSampleBufferAsync with areas of the frame not to decode (corners in the frame's pixels): candidate regions and
 *  results they cover above the custom option skip_locations_cover percent (default 60) are left out; nil or empty: the
 *  whole frame. (The GPU image processing path decodes the whole frame.) */
+(int) decodeSampleBufferAsync:(Config*)config sampleBuffer:(CMSampleBufferRef)sampleBuffer skipLocations:(NSArray<BKLocation*>* _Nullable)skipLocations callback:(void (^)(NSArray<BKDecoderResult*>*, CMSampleBufferRef)) callback;
+ (unsigned char*)CGImageToPixels:(CGImageRef) image;
+ (CGImageRef) CGImageFromPixels:(const char*)pixels width:(int)width height:(int)height;
#if TARGET_OS_IOS
+ (UIImage *) UIImageFromPixels:(uint8_t*)pixels width:(int)width height:(int)height;
#else
#endif
#if TARGET_OS_OSX
+ (NSImage *)UIImageFromLocation:(NSImage *)source points:(CGPoint[4])points marginPercent:(float)marginPercent;
#else
+ (UIImage *)UIImageFromLocation:(UIImage *)source points:(CGPoint[4])points marginPercent:(float)marginPercent;
#endif

#if TARGET_OS_OSX
+ (NSImage *)WarpUIImageFromLocation:(NSImage *)source
#else
+ (UIImage *)WarpUIImageFromLocation:(UIImage *)source
#endif
                              points:(CGPoint[4])points   // TL, TR, BR, BL (top-left origin)
                                size:(CGSize)size           // if any dim is 0 → auto-size
                         aspectRatio:(CGFloat)aspectRatio   // if >0 used for auto/derived dimension(s)
                       rotationShift:(NSInteger)rotationShift
                              margin:(CGFloat)margin
                      forceLandscape:(BOOL)forceLandscape;


@end

#endif /* iBarkoder */

