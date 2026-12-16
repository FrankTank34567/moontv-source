// Command libapptunnel is the C face of package apptunnel, built with
// -buildmode=c-archive into AppTunnel.xcframework for the iPhone/iPad Runner.
// Every call takes and returns JSON; returned strings are freed with
// MtvTunnelFree. One paired home server at a time (phase 1).
package main

/*
#include <stdlib.h>
*/
import "C"

import (
	"encoding/json"
	"sync"
	"unsafe"

	apptunnel "moontv/apptunnel"
)

var (
	mu  sync.Mutex
	cur *apptunnel.Tunnel
)

func reply(v any) *C.char {
	b, _ := json.Marshal(v)
	return C.CString(string(b))
}

func fail(err error) *C.char {
	return reply(map[string]any{"ok": false, "error": err.Error()})
}

//export MtvTunnelStart
func MtvTunnelStart(configJSON *C.char) *C.char {
	var cfg apptunnel.Config
	if err := json.Unmarshal([]byte(C.GoString(configJSON)), &cfg); err != nil {
		return fail(err)
	}
	mu.Lock()
	defer mu.Unlock()
	if cur != nil {
		cur.Close()
		cur = nil
	}
	t, err := apptunnel.New(cfg)
	if err != nil {
		return fail(err)
	}
	if err := t.Start(); err != nil {
		return fail(err)
	}
	cur = t
	return reply(map[string]any{"ok": true, "port": t.ListenPort()})
}

//export MtvTunnelStatus
func MtvTunnelStatus() *C.char {
	mu.Lock()
	t := cur
	mu.Unlock()
	if t == nil {
		return reply(map[string]any{"running": false})
	}
	return reply(t.Status())
}

//export MtvTunnelRecheck
func MtvTunnelRecheck() {
	mu.Lock()
	t := cur
	mu.Unlock()
	if t != nil {
		t.Recheck()
	}
}

//export MtvTunnelSetPreferLan
func MtvTunnelSetPreferLan(on C.int) {
	mu.Lock()
	t := cur
	mu.Unlock()
	if t != nil {
		t.SetPreferLan(on != 0)
	}
}

//export MtvTunnelStop
func MtvTunnelStop() {
	mu.Lock()
	defer mu.Unlock()
	if cur != nil {
		cur.Close()
		cur = nil
	}
}

//export MtvTunnelFree
func MtvTunnelFree(p *C.char) {
	C.free(unsafe.Pointer(p))
}

func main() {}
