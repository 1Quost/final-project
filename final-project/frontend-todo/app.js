let inputs = document.querySelector('input');
let addBtn = document.querySelector('button');
let taskList = document.getElementById('task-list');
let themeBtn = document.getElementById('theme');
let task = [];

// Add Task
addBtn.addEventListener("click", function () {
    let query = inputs.value;
    inputs.value = "";

    if (query.trim() === "") {
        alert("No value entered");
        return;
    }

    let taskObj = {
        id: Date.now(),
        text: query,
        completed: false
    };
    task.push(taskObj);
    maketodo();
});

// Build Tasks
function maketodo() {
    taskList.innerHTML = "";
    for (let i = 0; i < task.length; i++) {
        let { id, text, completed } = task[i];

        let element = document.createElement('div');
        element.classList.add('todo');

        element.innerHTML = `
            <input type="checkbox" class="check" ${completed ? 'checked' : ''}>
            <span class="task ${completed ? 'done' : ''}" contenteditable="false">${text}</span>
            <button class='edit'>Edit</button>
            <span class="delete">🗑️</span>
        `;

        let delbtn = element.querySelector('.delete');
        let editbtn = element.querySelector('.edit');
        let taskText = element.querySelector('.task');
        let checkbox = element.querySelector('.check');

        // Delete Task
        delbtn.addEventListener("click", function () {
            task = task.filter(taskobj => taskobj.id !== id);
            maketodo();
        });

        // Edit Task
        editbtn.addEventListener("click", function () {
            if (editbtn.innerText === 'Edit') {
                taskText.setAttribute('contenteditable', 'true');
                taskText.focus();
                editbtn.innerText = 'Save';
            } else {
                taskText.setAttribute('contenteditable', 'false');
                let updatedText = taskText.innerText.trim();
                if (updatedText !== "") {
                    task = task.map(function (taskobj) {
                        if (taskobj.id === id) {
                            taskobj.text = updatedText;
                        }
                        return taskobj;
                    });
                }
                editbtn.innerText = 'Edit';
            }
        });

        // Toggle Completion with Checkbox
        checkbox.addEventListener("change", function () {
            task = task.map(taskobj => {
                if (taskobj.id === id) {
                    taskobj.completed = checkbox.checked;
                }
                return taskobj;
            });
            maketodo();
        });

        taskList.appendChild(element);
    }
}

// Theme Toggle
themeBtn.addEventListener("click", () => {
    document.body.classList.toggle('light-mode');
    document.body.classList.toggle('dark-mode');
    themeBtn.innerText = document.body.classList.contains('dark-mode') ? '🌞' : '🌙';
});

