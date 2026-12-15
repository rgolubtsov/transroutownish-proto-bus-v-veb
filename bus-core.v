/*
 * bus-core.v
 * ============================================================================
 * Urban bus routing microservice prototype (V port). Version 0.0.4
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
import veb {run_at}

import vseryakov.syslog as s

import helper as h {get_settings_, get_server_port_, dbg_, cleanup_}

// BusCore is the main web app struct that can contain arbitrary data items,
//         all of which are accessible by all endpoints and shared between
//         different web routes.
struct BusCore {
    ds_path string
}

// HttpContext struct holds the HTTP request-response pair
//             (via the embedded `veb.Context` struct) and data items
//             that are specific to each request.
struct HttpContext {
    veb.Context
}

// main defines the microservice entry point.
fn main() {
    // Getting the daemon settings.
    settings := get_settings_()

    // Creating and configuring the main logger of the daemon.
    mut l := log.Log{}
    if !os.exists(h.log_dir) {os.mkdir(h.log_dir, os.MkdirParams{})!}
    l.set_full_logpath(h.log_dir + h.logfile)
    l.set_custom_time_format(h.logtime)
    l.set_always_flush(true)
    l.set_local_time(true)
    l.log_to_console_too()

    // Opening the system logger.
    // Calling <syslog.h> openlog(NULL, LOG_CONS | LOG_PID, LOG_DAEMON);
    s.open(os.base(arguments()[0]), s.log_cons | s.log_pid, s.log_daemon)

    // Identifying whether debug logging is enabled.
    dbg := settings.value(h.dbg_enabled).bool()

    daemon_name := settings.value(h.daemon_name).string()
    dbg_(dbg, l, h.o_bracket + daemon_name + h.c_bracket)

    // Getting the routes data store path.
    datastore_path := settings.value(h.ds_path).string()

    // Getting the port number used to run the inbuilt web server.
    server_port := get_server_port_(settings, l)

    mut bus := &BusCore{ds_path: datastore_path}

    msg_server_started := h.msg_server_started + server_port.str()
    l.info(msg_server_started) s.info(msg_server_started)

    // Trying to start up the inbuilt web server.
    run_at[BusCore, HttpContext](mut bus, veb.RunParams{
        family: .ip // <== TCP IPv4 (defaults to IPv6).
        port:   server_port
        show_startup_message: false // <== Doesn't consult at all when no SSL.
    })!

    cleanup_(l)
}

// vim:set nu et ts=4 sw=4:
