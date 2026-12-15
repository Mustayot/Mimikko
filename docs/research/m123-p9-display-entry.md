# P9 My Assistant: M123 display controls

M123's voice reminders remain the first section of P9 → My Assistant → Settings.
The dialog then includes the same Other settings layout as Home: Show companion
followed by Touch. Touch here controls physical interaction, not touch voice.
Muting affects the voice section only; the two display choices remain separate.

Both sections listen to the dialog's own lifetime and the original private
preferences. Using Show or Touch updates the current Home through its existing
attached display binder; the settings route never creates another companion,
renderer, voice session or Workspace gesture owner. Back closes the settings
child without dismissing My Assistant. Detaching the service page closes both
windows and revokes stale settings callbacks.

Inputs for the integration:

- C parent: reviewed desktop checkpoint `10f7b65aa7a2888361335fd5e4312e5806cdf5b7`.
- Companion display policy and Home binding: `3a4adc63ad3937d4389cd156c6f10ce60151c738`.
- EN/zh-CN voice section labels: `a8ef8d6b145f288bd8c2345fe0fabe4b88fd7889`.
- L3 labels: `0x7f120551` voice reminder heading, `0x7f12054e` Other settings,
  `0x7f120549` Show, then `0x7f120553` Touch.

The host exercises the actual route and both production binders against
synthetic Android UI/preferences signatures. It is not a native Android
window/IME, visual, lifecycle or paired 2.7.6 result. Wardrobe and passive
Workspace input stay unmounted by this change.
