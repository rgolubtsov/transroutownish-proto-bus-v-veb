/*
 * bus-core.v
 * ============================================================================
 * Urban bus routing microservice prototype (V port). Version 0.0.1
 * ============================================================================
 * A daemon written in V, designed and intended to be run as a microservice,
 * implementing a simple urban bus routing prototype.
 * ============================================================================
 * (See the LICENSE file at the top of the source tree.)
 */

// The main module of the daemon.
module main

import log
import os

// Helper constants.
const o_bracket = '['
const c_bracket = ']'

// Logging-related constants.
const log_dir = './log/'
const logfile = 'bus.log'
const logtime = '[YYYY-MM-DD][HH:mm:ss]'

const daemon_name_          = 'Trans-RoutE-Townish'
const server_port_          = 8765
const logger_debug_enabled_ = true

// main defines the microservice entry point.
fn main() {
    // Creating and configuring the main logger of the daemon.
    mut l := log.Log{}
    if !os.exists(log_dir) {os.mkdir(log_dir, os.MkdirParams{})!}
    l.set_full_logpath(log_dir + logfile)
    l.set_custom_time_format(logtime)
    l.set_always_flush(true)
    l.set_local_time(true)
    l.log_to_console_too()

    // TODO: Identify whether debug logging is enabled.
    dbg := logger_debug_enabled_

    daemon_name := daemon_name_

    // TODO: Get the port number used to run the inbuilt web server.
    server_port := server_port_

    l.info(o_bracket + l.get_local_time().str() + c_bracket)
    l.info(o_bracket + dbg.str()                + c_bracket)

    if dbg {
        l.debug(o_bracket + daemon_name       + c_bracket)
        l.debug(o_bracket + server_port.str() + c_bracket)
    }

    l.close()
}

// vim:set nu et ts=4 sw=4:
