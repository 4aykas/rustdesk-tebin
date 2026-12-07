//! What makes this build the TEBIN edition.
//!
//! `APP_NAME` stays "RustDesk" on purpose: it names the service, the install folder, the
//! config files, the registry key and the URI scheme, and the TEBIN edition shares all of
//! them with the official one so that either can be installed over the other.
//! `display_name()` is only for what a person reads, and for looking up our own window
//! by its title.

/// Switches off the built-in updater, which would install the official edition.
pub const EDITION: bool = true;

pub const DISPLAY_NAME: &str = "TEBIN Remote";

#[inline]
pub fn display_name() -> String {
    if EDITION {
        DISPLAY_NAME.to_owned()
    } else {
        crate::get_app_name()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    // That APP_NAME stays "RustDesk" is checked on the running program in tebin-windows.yml:
    // other tests change the global while this one runs.
    #[test]
    fn display_name_is_not_the_app_name() {
        assert_eq!(display_name(), "TEBIN Remote");
    }

    #[test]
    fn texts_use_the_display_name() {
        let t = |k: &str| crate::lang::translate_locale(k.to_owned(), "en");
        assert_eq!(t("About RustDesk"), "About TEBIN Remote");
        assert!(t("powered_by_me").contains("RustDesk"));
    }

    #[test]
    fn update_check_finds_nothing_and_stays_offline() {
        *crate::common::SOFTWARE_UPDATE_URL.lock().unwrap() = "stale".to_owned();
        let started = std::time::Instant::now();
        assert!(crate::common::do_check_software_update().is_ok());
        assert!(started.elapsed() < std::time::Duration::from_millis(100));
        assert!(crate::common::SOFTWARE_UPDATE_URL
            .lock()
            .unwrap()
            .is_empty());
    }
}
