const fs = require('fs');
const path = require('path');

const rootDir = 'c:\\Users\\Seno Boss\\Desktop\\Files\\QuranOnTheWeb';
const exclude = ['node_modules', '.git', '.system_generated', '.gemini'];
const include = ['api_data', 'reciters', 'index.html', 'script.js', 'style.css', 'doc.html', 'cdn.html'];

function scan(dir, base = '') {
    const structure = {};
    const items = fs.readdirSync(dir);
    
    const currentList = [];
    for (const item of items) {
        if (exclude.some(ex => item.includes(ex))) continue;
        
        const fullPath = path.join(dir, item);
        const relPath = path.join(base, item).replace(/\\/g, '/');
        const stats = fs.statSync(fullPath);
        
        if (stats.isDirectory()) {
            currentList.push({ name: item, type: 'folder', path: relPath });
            // Recursively scan if it's in the include list or part of a subfolder
            Object.assign(structure, scan(fullPath, relPath));
        } else {
            currentList.push({ name: item, type: 'file', path: relPath });
        }
    }
    structure[base || 'root'] = currentList;
    return structure;
}

const finalStructure = scan(rootDir);
fs.writeFileSync('c:\\Users\\Seno Boss\\Desktop\\Files\\QuranOnTheWeb\\cdn_structure.json', JSON.stringify(finalStructure, null, 2));
console.log('Structure generated!');
