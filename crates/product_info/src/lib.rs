//! Single source of truth for **Medusa** / **Medusa AI** product identity.
//!
//! This repository is a fork of [Zed](https://github.com/zed-industries/zed).
//! Enable the `upstream-zed` feature (via the `client` crate) when tests need to
//! talk to Zed-style collab/update endpoints.

/// When true (via `--features upstream-zed` on `product_info`), upstream services are used.
pub const CONNECT_TO_UPSTREAM_ZED: bool = cfg!(feature = "upstream-zed");

pub const PRODUCT_NAME: &str = "Medusa";
pub const PRODUCT_NAME_FULL: &str = "Medusa AI";

/// Windows / macOS directory label under Application Support, AppData, etc.
pub const DATA_DIR_LABEL: &str = "Medusa";
/// Lowercase XDG-style directory name (Linux, BSD).
pub const DATA_DIR_UNIX: &str = "medusa";

pub const URL_SCHEME: &str = "medusa";
/// Full URL scheme prefix including `://`.
pub const URL_SCHEME_PREFIX: &str = "medusa://";

/// IPC URL prefix from the CLI to the main editor process.
pub const CLI_SCHEME_PREFIX: &str = "medusa-cli://";
/// Legacy IPC prefix (Zed fork compatibility).
pub const LEGACY_CLI_SCHEME_PREFIX: &str = "zed-cli://";

pub const APP_FILE_URL_PREFIX: &str = "medusa://file";
pub const APP_SSH_URL_PREFIX: &str = "medusa://ssh";
pub const APP_EXTENSION_URL_PREFIX: &str = "medusa://extension/";
pub const APP_AGENT_SHARED_URL_PREFIX: &str = "medusa://agent/shared/";
pub const APP_AGENT_URL_PREFIX: &str = "medusa://agent";
pub const APP_SCHEMAS_URL_PREFIX: &str = "medusa://schemas/";
pub const APP_SETTINGS_URL: &str = "medusa://settings";
pub const APP_SETTINGS_URL_SLASH: &str = "medusa://settings/";
pub const APP_SETTINGS_PATH_PREFIX: &str = "medusa://settings/";
pub const APP_GIT_CLONE_URL_PREFIX: &str = "medusa://git/clone";
pub const APP_GIT_COMMIT_URL_PREFIX: &str = "medusa://git/commit/";

pub const WINDOWS_APP_ID_DEV: &str = "Medusa-Editor-Dev";
pub const WINDOWS_APP_ID_NIGHTLY: &str = "Medusa-Editor-Nightly";
pub const WINDOWS_APP_ID_PREVIEW: &str = "Medusa-Editor-Preview";
pub const WINDOWS_APP_ID_STABLE: &str = "Medusa-Editor-Stable";

pub const BUNDLE_ID_DEV: &str = "ai.medusa.Medusa-Dev";
pub const BUNDLE_ID_NIGHTLY: &str = "ai.medusa.Medusa-Nightly";
pub const BUNDLE_ID_PREVIEW: &str = "ai.medusa.Medusa-Preview";
pub const BUNDLE_ID_STABLE: &str = "ai.medusa.Medusa";

pub const GIT_AUTHOR_NAME: &str = "Medusa AI";
pub const GIT_AUTHOR_EMAIL: &str = "noreply@medusa.ai";
pub const DAP_CLIENT_DISPLAY_NAME: &str = "Medusa AI";
pub const HTTP_USER_AGENT_APP: &str = "MedusaAI";

pub const LOG_FILE_NAME: &str = "Medusa.log";
pub const LOG_FILE_OLD_NAME: &str = "Medusa.log.old";

pub const REMOTE_SERVER_DIR: &str = ".medusa_server";
pub const REMOTE_WSL_SERVER_DIR: &str = ".medusa_wsl_server";

pub const ETW_INSTANCE_NAME: &str = "Medusa";

/// Crash reports / telemetry binary label.
pub const CRASH_REPORT_BINARY: &str = "medusa";

pub const SOURCE_REPOSITORY_URL: &str = "https://github.com/denker-systems/zed-ide";
pub const DOCUMENTATION_URL: &str = "https://github.com/denker-systems/zed-ide#readme";

/// Base name for IPC socket files (e.g. `{prefix}-stable.sock`).
pub const IPC_SOCKET_FILE_PREFIX: &str = "medusa";
