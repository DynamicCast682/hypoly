language "ru"
agent codex
var project = "hypoly"
var files-format | ff = "hy"

require later "CLI" describe pass
require later "packet manager" describe pass

folder ".hypoly" describe "
  `self - это папка которая будет хранить служебные файлы `project в той папке где используется проект
"

folder "./hy_examples" describe "
  `self - это папка примеров файлов `ff форматов
"

ignore describe hy-format-language "
  у файлов `ff должны быть опция сменить язык, когда язык сменяется то копия `ff кладется в
"
desribe lint "
  как и во всех языках в языке `hypoly должен быть
"
ignore describe hypoly-build-output "

"
ignore describe hy-files-change "
  при изменение `ff файлов
"

ignore class cli-release
  describe choco pass
  describe brew pass
  describe apt pass

ignore generate 'README.md'
ignore generate 'CONTRIBUTING.md'
ignore generate 'DOCS.md'

entrypoint "
  hypoly - это язык который решает проблему понимания того что проект из себя представляет
  hy файлы помогают программисту быстро понять что для чего созданно
  проект так же помогает держать историю разработки
  решает проблему депресси у программистов связанной с сокращением кодинга в их жизни
"
