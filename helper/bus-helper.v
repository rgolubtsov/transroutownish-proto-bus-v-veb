/*
 * helper/bus-helper.v
 * ============================================================================
 * Urban bus routing microservice prototype (V port). Version 0.0.4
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
import veb

import vseryakov.syslog as s

// Helper constants.
    const exit_failure =   1 //    Failing exit status.
    const exit_success =   0 // Successful exit status.
pub const o_bracket    = '['
pub const c_bracket    = ']'

// Common error messages.
const err_settings_not_found
    = 'FATAL: Unable to get daemon settings.'
const err_port_valid_must_be_pos_int
    = 'Valid server port must be a positive integer value, '
    + 'in the range ${min_port} .. ${max_port}. The default value '
    + 'of ${veb.default_port} will be used instead.'

// Common notification messages.
pub const msg_server_started = 'Server started on port '
    const msg_server_stopped = 'Server stopped'

// settings defines the path and filename of the daemon config.
const settings = './etc/settings.conf'

// min_port defines the minimum port number allowed.
const min_port = 1024

// max_port defines the maximum port number allowed.
const max_port = 49151

// Logging-related constants.
pub const log_dir = './log/'
pub const logfile = 'bus.log'
pub const logtime = '[YYYY-MM-DD][HH:mm:ss]'

// dbg_enabled defines the daemon settings key for the debug logging enabler.
pub const dbg_enabled = 'logger.debug.enabled'

// daemon_name defines the daemon settings key for the daemon's public name.
pub const daemon_name = 'daemon.name'

// ds_path defines the daemon settings key for the routes data store path.
pub const ds_path = 'routes.datastore.path'

// server_port defines the daemon settings key for the server port number.
const server_port = 'server.port'

// get_settings_ is a helper function. It is used to get the daemon settings.
pub fn get_settings_() toml.Doc {
    return toml.parse_file(settings)
        or {eprintln(err_settings_not_found) exit(exit_failure)}
}

// get_server_port_ is a helper function. It retrieves the port number
//                  used to run the inbuilt web server, from daemon settings.
pub fn get_server_port_(settings toml.Doc, l log.Log) int {
    port_number := settings.value(server_port).int()

    if port_number != 0 {
        if (port_number >= min_port) && (port_number <= max_port) {
            return port_number
        } else {
            l.error(err_port_valid_must_be_pos_int) return veb.default_port
        }
    } else {
        l.error(err_port_valid_must_be_pos_int) return veb.default_port
    }
}

// dbg_ is a helper function. It is used to log messages for debugging aims
//                            in a free form.
pub fn dbg_(dbg bool, l log.Log, message string) {
    if dbg {
        l.debug(message)
        s.debug(message)
    }
}

// cleanup_ is a helper function. It makes final cleanups, closes streams, etc.
pub fn cleanup_(l log.Log) {
    l.info(msg_server_stopped) s.info(msg_server_stopped)

    // Closing the logfile of the main logger of the daemon.
    l.close()

    // Closing the system logger.
    // Calling <syslog.h> closelog();
    s.close()
}

// vim:set nu et ts=4 sw=4:
