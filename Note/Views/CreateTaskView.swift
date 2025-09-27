import SwiftUI

struct CreateTaskView: View {
    
    @Environment(\.dismiss) private var dismiss
    @State private var selectedDate: Int? = 30
    @State private var taskType = "Idea"
    @State private var name: String = ""
    @State private var description: String = ""
    let weekNumbers = [39, 40, 41, 42, 43, 44]
    let calendarGrid = [
        [25,26,27,28,29,30,1],
        [2,3,4,5,6,7,8],
        [9,10,11,12,13,14,15],
        [16,17,18,19,20,21,22],
        [23,24,25,26,27,28,29],
        [30,31,1,2,3,4,5]
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // Custom App Bar
            HStack {
               /* Button(action: { dismiss() }) {
                    Image(systemName: "chevron.backward")
                        .font(.title2)
                        .foregroundColor(.black)
                }*/
                Spacer()
                Text("Create Task")
                    .font(.title2)
                    .fontWeight(.medium)
                Spacer()
                Button(action: { /* Timer action */ }) {
                    Image(systemName: "timer")
                        .font(.title2)
                        .foregroundColor(.black)
                }
            }
            .padding()
            
            // Calendar Grid
            VStack(spacing: 8) {
                Text("October")
                    .font(.caption)
                    .padding(.bottom, 2)
                    .background(Color.black.opacity(0.1))
                    .cornerRadius(8)
                HStack {
                    ForEach(["Mo","Tu","We","Th","Fr","Sa","Su"], id: \.self) { day in
                        Text(day)
                            .font(.caption)
                            .frame(maxWidth: .infinity)
                            .foregroundColor(day == "Sa" || day == "Su" ? .purple : .gray)
                    }
                }
                ForEach(0..<calendarGrid.count, id: \.self) { i in
                    HStack {
                        Text("\(weekNumbers[i])")
                            .frame(width: 24, height: 24)
                            .background(Color.black)
                            .foregroundColor(.white)
                            .cornerRadius(4)
                        ForEach(calendarGrid[i], id: \.self) { day in
                            Text("\(day)")
                                .frame(width: 28, height: 28)
                                .background(selectedDate == day ? Color.black : Color.clear)
                                .foregroundColor(selectedDate == day ? .white : (day == 30 || day == 7 || day == 14 || day == 21 || day == 28 ? .purple : .gray))
                                .cornerRadius(6)
                                .onTapGesture { selectedDate = day }
                        }
                    }
                }
            }
            .padding(.vertical)
            
            // Task Type Picker
            HStack {
                Image(systemName: "lightbulb")
                    .foregroundColor(.purple)
                Text(taskType)
                    .font(.title3)
                    .fontWeight(.medium)
                Spacer()
                Image(systemName: "chevron.down")
                    .foregroundColor(.purple)
            }
            .padding()
            .background(Color.purple.opacity(0.15))
            .cornerRadius(10)
            .padding(.horizontal)
            .padding(.top, 10)
            
            // Input Fields
            VStack(spacing: 8) {
                TextField("Name", text: $name)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                TextField("Task Description...", text: $description, axis: .vertical)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .frame(height: 70)
            }
            .padding(.horizontal)
            .padding(.top, 8)
            
            Spacer()
            
            // Create Task Button with fixed background
            Button(action: {
                // Create task action here
            }) {
                Text("Create Task")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, minHeight: 44)
                    .background(Color.purple)
                    .cornerRadius(8)
            }
            .padding(.horizontal)
            .padding(.top, 8)
            .padding(.bottom, 20)
        }
        .background(Color.purple.opacity(0.08))
        .cornerRadius(18)
        .padding()
    }
}

struct CreateTaskView_Previews: PreviewProvider {
    static var previews: some View {
        CreateTaskView()
    }
}
