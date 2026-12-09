const express = require('express');
const app = express();
const PORT = 3000;

// Middleware to parse incoming JSON payloads
app.use(express.json());

// Mock database (in-memory array)
let tasks = [
  { id: 1, title: 'Set up backend server', completed: true },
  { id: 2, title: 'Connect a real database', completed: false }
];

// GET: Fetch all tasks
app.get('/api/tasks', (req, res) => {
  res.json(tasks);
});

// POST: Create a new task
app.post('/api/tasks', (req, res) => {
  const { title } = req.body;
  if (!title) {
    return res.status(400).json({ error: 'Title is required' });
  }

  const newTask = {
    id: tasks.length + 1,
    title,
    completed: false
  };

  tasks.push(newTask);
  res.status(201).json(newTask); // 201 = Created
});

// DELETE: Remove a task by ID
app.delete('/api/tasks/:id', (req, res) => {
  const id = parseInt(req.params.id);
  tasks = tasks.filter(task => task.id !== id);
  res.status(204).send(); // 204 = No Content
});

// Start the server
app.listen(PORT, () => {
  console.log(`Server running at http://localhost:${PORT}`);
});
