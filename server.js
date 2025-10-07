const express = require('express');
const fs = require('fs');
const path = require('path');
const app = express();
app.use(express.json());

app.post('/saveStatus', (req, res) => {
    const { name, tasks } = req.body;
    if (!name || !tasks) return res.status(400).send('Missing name or tasks');
    const dateFolder = new Date().toISOString().slice(0,10); // YYYY-MM-DD
    const dirPath = path.join(__dirname, dateFolder);
    if (!fs.existsSync(dirPath)) fs.mkdirSync(dirPath);
    const filePath = path.join(dirPath, `${name}.txt`);
    fs.writeFileSync(filePath, tasks);
    res.send('Saved');
});

app.listen(3000, () => console.log('Server running on port 3000'));
