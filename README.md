# Capacitor RealtimeKit Plugin

<a id="capacitor-realtimekit"></a>

Add video meetings to your Capacitor app with Cloudflare RealtimeKit and its built-in meeting UI on iOS and Android. `@capgo/capacitor-realtimekit` is a Capacitor plugin for iOS and Android, usable in Ionic and plain Capacitor apps.

<a href="https://capgo.app/?ref=plugin_realtimekit"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-realtimekit" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_realtimekit">➡️ Get started for free</a></h2>
  <p>14-day free trial</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_realtimekit) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-realtimekit` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-realtimekit to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_realtimekit) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_realtimekit)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-realtimekit/main/assets/github-social-preview.png" alt="Capacitor RealtimeKit plugin: Cloudflare video meetings with built-in UI on iOS and Android" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Capacitor RealtimeKit bridge**: `initialize()` prepares the Cloudflare RealtimeKit SDK on native iOS and Android.
- **Built-in meeting UI**: `startMeeting()` launches the RealtimeKit UI for Cloudflare Calls from an auth token.
- **Capacitor video meeting plugin**: join with `enableAudio` and `enableVideo` on or off (defaults true).
- **Ionic and Capacitor apps**: same JavaScript API in Ionic and plain Capacitor projects.
- **Native SDKs**: Cloudflare RealtimeKit and RealtimeKit UI on iOS and Android (not web).

## Documentation

Read the full [Capacitor RealtimeKit plugin documentation](https://capgo.app/docs/plugins/realtimekit/) on the Capgo docs.

<a id="compatibility"></a>

## Capacitor version compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-realtimekit` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-realtimekit@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

<a id="install"></a>

## Install the Capacitor RealtimeKit plugin

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-realtimekit` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-realtimekit
npx cap sync
```

## Dependencies

This plugin uses the Cloudflare RealtimeKit SDK:

- **iOS**: [realtimekit-ios-ui](https://github.com/cloudflare/realtimekit-ios-ui) plus its matching RealtimeKit core dependency (automatically installed via Swift Package Manager)
- **Android**: `com.cloudflare.realtimekit:ui-android` version `0.2.2` (can be customized via gradle variable `realtimekitUiVersion`)

### Customizing Android RealtimeKit Version

In your app's `build.gradle`:

```gradle
buildscript {
    ext {
        realtimekitUiVersion = '0.2.2'  // or your desired version
    }
}
```

## Platform Support

- **iOS**: ✅ Supported (iOS 14.0+)
- **Android**: ✅ Supported (API 24+)
- **Web**: ❌ Not supported (native only)

## iOS Configuration

Add the following to your app's `Info.plist` file:

```xml
<key>NSCameraUsageDescription</key>
<string>We need camera access for video calls</string>
<key>NSMicrophoneUsageDescription</key>
<string>We need microphone access for audio calls</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>We need photo library access to share images</string>
<key>NSBluetoothPeripheralUsageDescription</key>
<string>We need Bluetooth access for audio routing</string>

<key>UIBackgroundModes</key>
<array>
  <string>audio</string>
  <string>voip</string>
  <string>fetch</string>
  <string>remote-notification</string>
</array>
```

## Android Configuration

Add the following permissions to your app's `AndroidManifest.xml` file:

```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.MODIFY_AUDIO_SETTINGS" />

<uses-feature android:name="android.hardware.camera" android:required="false" />
<uses-feature android:name="android.hardware.camera.autofocus" android:required="false" />
```

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Related & complementary Capgo plugins

- [`@capgo/capacitor-twilio-video`](https://github.com/Cap-go/capacitor-twilio-video) ([docs](https://capgo.app/docs/plugins/twilio-video/)): Twilio Video SDK for Capacitor. Alternative calling backend to Cloudflare RealtimeKit.

<!-- capgo-related-plugins:end -->

<a id="api"></a>

## Capacitor RealtimeKit plugin API

<docgen-index>

* [`initialize()`](#initialize)
* [`startMeeting(...)`](#startmeeting)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor RealtimeKit Plugin for Cloudflare Calls integration.

### initialize()

```typescript
initialize() => Promise<void>
```

Initializes the RealtimeKit plugin before using other methods.

**Since:** 7.0.0

--------------------


### startMeeting(...)

```typescript
startMeeting(options: StartMeetingOptions) => Promise<void>
```

Start a meeting using the built-in UI.
Only available on Android and iOS.

| Param         | Type                                                                | Description                             |
| ------------- | ------------------------------------------------------------------- | --------------------------------------- |
| **`options`** | <code><a href="#startmeetingoptions">StartMeetingOptions</a></code> | - Configuration options for the meeting |

**Since:** 7.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 7.0.0

--------------------


### Interfaces


#### StartMeetingOptions

Configuration options for starting a meeting.

| Prop              | Type                 | Description                                                                                            | Default           | Since |
| ----------------- | -------------------- | ------------------------------------------------------------------------------------------------------ | ----------------- | ----- |
| **`authToken`**   | <code>string</code>  | Authentication token for the participant. This token is required to join the Cloudflare Calls meeting. |                   | 7.0.0 |
| **`enableAudio`** | <code>boolean</code> | Whether to join with audio enabled. Default is true.                                                   | <code>true</code> | 7.0.0 |
| **`enableVideo`** | <code>boolean</code> | Whether to join with video enabled. Default is true.                                                   | <code>true</code> | 7.0.0 |

</docgen-api>
