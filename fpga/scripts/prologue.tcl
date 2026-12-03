# Copyright 2018 ETH Zurich and University of Bologna.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#       http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Author: Florian Zaruba <zarubaf@iis.ee.ethz.ch>

if {![info exists ::env(BOARD)]} {
    puts "ERROR: BOARD environment variable not set (genesys2 or vck190)"
    exit 1
}

if {$::env(BOARD) eq "genesys2"} {
    set project ariane_genesys2
    set xilinx_part xc7a200tffg1156-2
    set xilinx_board digilentinc.com:genesys2:part0:1.0
} elseif {$::env(BOARD) eq "vck190"} {
    set project ariane_vck190
    set xilinx_part xcvc1902-vsva2197-2MP-e-S
    set xilinx_board xilinx.com:vck190:part0:3.4
} else {
    puts "ERROR: Unknown BOARD: $::env(BOARD) (must be genesys2 or vck190)"
    exit 1
}

create_project $project . -force -part $xilinx_part

# Try to set board_part, but don't fail if not available
if {[catch {set_property board_part $xilinx_board [current_project]} err]} {
    puts "WARNING: Board part $xilinx_board not found, using part only: $err"
}

# set number of threads to 8 (maximum, unfortunately)
set_param general.maxThreads 8

set_msg_config -id {[Synth 8-5858]}         -new_severity "info"

# Versal-specific settings
if {$::env(BOARD) eq "vck190"} {
    # Enable CIPS VIP for simulation (requires license)
    # set_property ip_repo_paths [list [get_property IP_REPO_PATHS [current_project]] $env(XILINX_VIVADO)/data/ip/xilinx/versal_cips_vip] [current_project]
    # update_ip_catalog
}