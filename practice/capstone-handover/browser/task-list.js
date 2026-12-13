'use strict';
// Fixed synthetic inputs. Filtering never writes to this list or to storage.
const savedTasks = Object.freeze(['Buy milk', 'Book train', 'Read book']);
const query = document.querySelector('#query');
const list = document.querySelector('#tasks');
const feedback = document.querySelector('#feedback');
const empty = document.querySelector('#empty');

function render() {
  const tasks = empty.checked ? [] : savedTasks;
  const needle = query.value.trim().toLowerCase();
  const visible = tasks.filter(title => title.toLowerCase().includes(needle));
  list.replaceChildren(...visible.map(title => {
    const item = document.createElement('li');
    item.textContent = title;
    return item;
  }));
  feedback.textContent = tasks.length === 0 ? 'No tasks yet' :
    visible.length === 0 ? 'No matching tasks' : '';
}

query.addEventListener('input', render);
empty.addEventListener('change', render);
document.querySelector('#clear').addEventListener('click', () => {
  query.value = '';
  render();
  query.focus();
});
render();
