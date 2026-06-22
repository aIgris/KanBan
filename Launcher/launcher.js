const { exec, spawn } = require('child_process');
const http = require('http');

console.log('Запуск Kanban Board...');

// Путь к бэкенду
const BACKEND_PATH = 'C:\\Users\\tolag\\source\\repos\\KanbanBoard\\KanbanBoard.Api';

// Функция проверки запуска бэкенда
function checkBackend() {
    return new Promise((resolve) => {
        const req = http.get('http://localhost:5024/api/Test', (res) => {
            resolve(true);
        });
        req.on('error', () => {
            resolve(false);
        });
        req.setTimeout(2000, () => {
            req.destroy();
            resolve(false);
        });
    });
}

// Запуск бэкенда (полностью скрыто)
spawn('cmd', ['/c', 'dotnet run'], {
    cwd: BACKEND_PATH,
    detached: true,
    stdio: 'ignore',
    windowsHide: true,
    shell: false
}).unref();

// Ждём запуска и открываем браузер
let attempts = 0;
const waitForBackend = setInterval(async () => {
    const isRunning = await checkBackend();
    attempts++;
    
    if (isRunning) {
        clearInterval(waitForBackend);
        setTimeout(() => {
            exec('start http://localhost:5024');
        }, 2000);
    } else if (attempts > 25) {
        clearInterval(waitForBackend);
    }
}, 1000);