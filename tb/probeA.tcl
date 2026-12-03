foreach t {100 250 400 1000 2000} {
  run [expr $t * 1] ns
}
quit
