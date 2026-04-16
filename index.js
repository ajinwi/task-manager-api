const express = require('express');
const app = express();
const PORT = 5500;

app.use(express.json());

let tasks = [
    { id: 1, title: "Learn Linux", status: "Completed" },
    { id: 2, title: "Master Docker", status: "Pending" }
];

// READ: Get all tasks
app.get('/tasks', (req, res) => res.json(tasks));

// CREATE: Add a task
app.post('/tasks', (req, res) => {
    const newTask = { id: tasks.length + 1, ...req.body };
    tasks.push(newTask);
    res.status(201).json(newTask);
});

// DELETE: Remove a task
app.delete('/tasks/:id', (req, res) => {
    tasks = tasks.filter(t => t.id !== parseInt(req.params.id));
    res.send("Task deleted");
});

app.listen(PORT, () => console.log(`API running on http://localhost:${PORT}`));
