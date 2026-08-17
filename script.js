const msg = document.querySelector('.message');
const timestamp = document.createElement('p');
timestamp.style.fontSize = '0.85rem';
timestamp.style.color = '#94a3b8';
timestamp.textContent = 'Page loaded at: ' + new Date().toLocaleString();
msg.insertAdjacentElement('afterend', timestamp);
