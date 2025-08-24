enum SyncPolicy {
  localFirst, // WhatsApp style: show local immediately, sync later
  remoteFirst, // Banking apps: always trust server
  hybrid, // Merge both (e.g. Google Docs)
}
