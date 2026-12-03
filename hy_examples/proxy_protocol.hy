language "ru"
agent codex
docktor mode auto
var project = "rtpsip-proxy"

import "D:\LocalCluster\k8s\agents.hy" as k8s

using gh meow-rs/meow-rs as proxy-core
using gh meow-rs/meow-android as android-client
using gh meow-rs/meow-ios as ios-client

using gh restsend/rustpbx as rust-pbx
using gh SIPp/sipp as sipp

save proxy-core in './vendor'
save android-client in './vendor'
save ios-client in './vendor'

save sipp in './vendor'
save rust-pbx in './vendor'

fork proxy-core
fork android-client
fork ios-client

fork rust-pbx

k8s create-project-folder `project

describe sipp "
  `self будет использоваться для тестирования SIP RTP прогона трафика
"
describe rust-pbx "
  `self будет использоваться как прокси сервер для прогона трафика
"

faq "как шифруется трафик в телефонии?"


migrated entrypoint "
  нам с тобой нужно разработать новый прокси протокол основанный на Voip SIP RTP

"
