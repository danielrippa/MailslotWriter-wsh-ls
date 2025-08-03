
  { argv, argc } = dependency 'os.shell.ScriptArgs'
  { fail, script-name } = dependency 'os.shell.Script'
  { create-mailslot-client } = dependency 'os.win32.MailslotClient'
  { stderr } = dependency 'os.shell.IO'

  fail [ "Usage:", "#script-name mailslot message" ] if argc < 2 ; mailslot-name = argv.0

  message = [ arg for arg, index in argv when index isnt 0 ] * ' '

  try create-mailslot-client mailslot-name .send-message message
  catch error => fail [
    "Mailslot '#mailslot-name': failed to write message '#message'",
    "Error: #{ error.message }."
  ]

  stderr "Mailslot '#mailslot-name': successfully wrote message '#message'"
