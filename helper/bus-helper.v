/*
 * helper/bus-helper.v
 * ============================================================================
 * Urban bus routing microservice prototype (V port). Version 0.0.2
 * ============================================================================
 * A daemon written in V, designed and intended to be run as a microservice,
 * implementing a simple urban bus routing prototype.
 * ============================================================================
 * (See the LICENSE file at the top of the source tree.)
 */

// The helper module for the daemon.
module helper

import toml
import log

// Helper constants.
    const exit_failure = 1 //    Failing exit status.
    const exit_success = 0 // Successful exit status.
pub const o_bracket = '['
pub const c_bracket = ']'

// Common error messages.
const err_settings_not_found = 'FATAL: Unable to get daemon settings.'

// settings defines the path and filename of the daemon settings
//          (as a TOML config).
const settings = './etc/settings.conf'

// Logging-related constants.
pub const log_dir = './log/'
pub const logfile = 'bus.log'
pub const logtime = '[YYYY-MM-DD][HH:mm:ss]'

// dbg_enabled defines the daemon settings key for the debug logging enabler.
pub const dbg_enabled = 'logger.debug.enabled'

// daemon_name defines the daemon settings key for the daemon's public name.
pub const daemon_name = 'daemon.name'

pub const server_port_ = 8765

// get_settings_ is a helper function. It is used to get the daemon settings.
pub fn get_settings_() toml.Doc {
    return toml.parse_file(settings)
        or {eprintln(err_settings_not_found) exit(exit_failure)}
}

// dbg_ is a helper function. It is used to log messages for debugging aims
//                            in a free form.
pub fn dbg_(dbg bool, l log.Log, message string) {
    if dbg {
        l.debug(message)
    }
}

// cleanup_ is a helper function. It makes final cleanups, closes streams, etc.
pub fn cleanup_(l log.Log) {
    l.close()
}

// vim:set nu et ts=4 sw=4:
