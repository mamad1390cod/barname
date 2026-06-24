const { app, BrowserWindow, Tray, Menu, nativeImage, ipcMain, Notification } = require('electron');
const path = require('path');

let mainWindow;
let tray = null;

function createWindow() {
  mainWindow = new BrowserWindow({
    width: 1366,
    height: 860,
    minWidth: 1024,
    minHeight: 700,
    title: 'Chronos Productivity Suite',
    backgroundColor: '#F4F6F9',
    show: true,
    frame: true,
    autoHideMenuBar: true,
    webPreferences: {
      nodeIntegration: false,
      contextIsolation: true,
      webSecurity: false,
      preload: path.join(__dirname, 'preload.cjs')
    }
  });

  const indexPath = path.join(__dirname, '../dist/index.html');

  const isDev = process.env.NODE_ENV === 'development';
  if (isDev) {
    mainWindow.loadURL('http://localhost:5173');
  } else {
    mainWindow.loadFile(indexPath).catch(err => {
      console.error('Failed to load index.html:', err);
    });
  }

  mainWindow.on('close', (event) => {
    if (!app.isQuitting) {
      event.preventDefault();
      mainWindow.hide();
      return false;
    }
  });
}

function createTray() {
  try {
    const iconBuffer = Buffer.from('iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAAXNSR0IArs4c6QAAADNJREFUOE9jZKAQMFKon2HUAIbRMIQBGhpa/hMTo2kYAwwNLX+JidE0jGFoGAKD1ABoZAAANp4CExnKkX8AAAAASUVORK5CYII=', 'base64');
    const trayIcon = nativeImage.createFromBuffer(iconBuffer);
    tray = new Tray(trayIcon);
    tray.setToolTip('Chronos Time Manager');
    
    const contextMenu = Menu.buildFromTemplate([
      { label: 'باز کردن نرم‌افزار (Open Chronos)', click: () => mainWindow.show() },
      { label: 'شروع پومودورو سریع', click: () => { mainWindow.show(); mainWindow.webContents.send('trigger-timer'); } },
      { type: 'separator' },
      { label: 'خروج کامل (Quit)', click: () => { app.isQuitting = true; app.quit(); } }
    ]);
    
    tray.setContextMenu(contextMenu);
    tray.on('click', () => mainWindow.show());
  } catch (err) {
    console.error('Tray icon initialization fallback:', err);
  }
}

app.whenReady().then(() => {
  createWindow();
  createTray();

  app.on('activate', () => {
    if (BrowserWindow.getAllWindows().length === 0) createWindow();
  });
});

ipcMain.on('show-notification', (event, { title, body }) => {
  if (Notification.isSupported()) {
    new Notification({ title, body }).show();
  }
});
