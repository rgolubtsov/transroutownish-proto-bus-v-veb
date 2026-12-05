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

// main defines the microservice entry point.
fn main() {
    // Creating and configuring the main logger of the daemon.
    l := log.Log{}
    l.set_local_time(true)

    // TODO: Identify whether debug logging is enabled.
    dbg := true

    daemon_name := 'Trans-RoutE-Townish'

    // TODO: Get the port number used to run the inbuilt web server.
    server_port := 8765

    l.info(l.get_local_time().str())
    l.info(dbg.str())

    if dbg {
        l.debug(daemon_name)
        l.debug(server_port.str())
    }
}

// vim:set nu et ts=4 sw=4:
