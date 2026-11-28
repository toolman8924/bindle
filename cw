#!/bin/bash
nmcli networking on
nmcli device wifi connect $1
