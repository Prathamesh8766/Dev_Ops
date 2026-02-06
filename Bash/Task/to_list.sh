#!/bin/bash
todo() { 
	TODO_FILE="todo.txt"
        if [ ! -f "TODO_FILE" ]; then
                touch todo.txt
        fi

# menu
show_menu() {
    echo "================================"
    echo "    Simple To-Do List Manager"
    echo "================================"
    echo "1. Add Task"
    echo "2. View Tasks"
    echo "3. Remove Task"
    echo "4. Exit"
    echo "================================"
}

# add task
add_task() {
    echo -n "Enter task: "
    read task
    if [ -n "$task" ]; then
        echo "$task" >> "$TODO_FILE"
        echo "Task added successfully!"
    else
        echo "Task cannot be empty!"
    fi
}

# view tasks
view_tasks() {
    if [ ! -s "$TODO_FILE" ]; then
        echo "No tasks found!"
    else
        echo "================================"
        echo "Your To-Do List:"
        echo "================================"
        nl -w2 -s'. ' "$TODO_FILE"
        echo "================================"
    fi
}

# remove task
remove_task() {
    view_tasks
    if [ -s "$TODO_FILE" ]; then
        echo -n "Enter task number to remove: "
        read task_num
        if [[ "$task_num" =~ ^[0-9]+$ ]]; then
            sed -i "${task_num}d" "$TODO_FILE"
            echo "Task removed successfully!"
        else
            echo "Invalid task number!"
        fi
    fi
}

while true; do
    show_menu
    echo -n "Choose an option (1-4): "
    read choice
    
    case $choice in
        1)
            add_task
            ;;
        2)
            view_tasks
            ;;
        3)
            remove_task
            ;;
        4)
            echo "Goodbye!"
            exit 0
            ;;
        *)
            echo "Invalid option! Please choose 1-4."
            ;;
    esac
    
    echo ""
    read -p "Press Enter to continue..."
    clear
done	

}

todo
