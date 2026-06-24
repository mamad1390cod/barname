const { contextBridge, ipcRenderer } = require('electron');

contextBridge.exposeInMainWorld('chronosDesktop', {
  notify: (title, body) => ipcRenderer.send('show-notification', { title, body }),
  onTriggerTimer: (callback) => ipcRenderer.on('trigger-timer', () => callback())
});
