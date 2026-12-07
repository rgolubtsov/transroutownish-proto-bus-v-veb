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

import log

// Helper constants.
pub const o_bracket = '['
pub const c_bracket = ']'

// Logging-related constants.
pub const log_dir = './log/'
pub const logfile = 'bus.log'
pub const logtime = '[YYYY-MM-DD][HH:mm:ss]'

pub const daemon_name_          = 'Trans-RoutE-Townish'
pub const server_port_          = 8765
pub const logger_debug_enabled_ = true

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
