/*
 * bus-core.v
 * ============================================================================
 * Urban bus routing microservice prototype (V port). Version 0.0.3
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

import helper as h {get_settings_, get_server_port_, dbg_, cleanup_}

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

    // Identifying whether debug logging is enabled.
    dbg := settings.value(h.dbg_enabled).bool()

    l.info(h.o_bracket + l.get_local_time().str() + h.c_bracket)
    l.info(h.o_bracket + dbg.str()                + h.c_bracket)

    daemon_name := settings.value(h.daemon_name).string()
    dbg_(dbg, l, h.o_bracket + daemon_name + h.c_bracket)

    // Getting the routes data store path.
    datastore_path := settings.value(h.ds_path).string()
    dbg_(dbg, l, h.o_bracket + datastore_path + h.c_bracket)

    // Getting the port number used to run the inbuilt web server.
    server_port := get_server_port_(settings, l)
    dbg_(dbg, l, h.o_bracket + server_port.str() + h.c_bracket)

    cleanup_(l)
}

// vim:set nu et ts=4 sw=4:
