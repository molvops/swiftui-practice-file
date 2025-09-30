//
//  ContentView.swift
//  practice
//
//  Created by Techpedia Mac Mini on 9/23/25.
//

import SwiftUI


struct ContentView: View {
    
    @State var task: String = ""
    @State var tasks: [String] = []
    @State var result: String = ""
    @FocusState var isTextFieldFocused: Bool
    
    var body: some View {
        ZStack(alignment: .top) {
            Color.brown.ignoresSafeArea()
            VStack {
                
                Text("To Do list")
                    .foregroundStyle(.black)
                    .font(.largeTitle)
                
                TextField("Add Task", text: $task)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                    .focused($isTextFieldFocused)
                    
                Button("Add") {
                    if !task.isEmpty {
                        tasks.append(task)
                        task = ""
                        isTextFieldFocused = false
                    }
                }
                .foregroundStyle(.white)
                .padding()
                .background(.blue)
                .cornerRadius(10)
                
                List {
                    ForEach(tasks, id: \.self) { task in
                        Text(task)
                    }
                    .onDelete { indexSet in
                        tasks.remove(atOffsets: indexSet) 
                    }
                }
                
            }
            
            
            
            .padding()
        }
    }
}

