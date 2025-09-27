import SwiftUI
import UIKit

struct Task {
    let time: String
    let title: String
    let subtitle: String
    var done: Bool
    var highlight: Bool
}

struct DateItem: Identifiable {
    let id = UUID()
    let date: Date
    var dayNumber: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d"
        return formatter.string(from: date)
    }
    var dayShortName: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "E"
        return formatter.string(from: date)
    }
}
struct HomeView: View {
    @State private var selectedDay = 0
    @State private var selectedDate = Date()

    @State private var showCreateTaskView = false

    @State private var tasks: [Task] = [
        Task(time: "6:00 - 7:30", title: "Fitness", subtitle: "Exercise and gym", done: true, highlight: false),
        Task(time: "7:30 - 8:00", title: "Check Emails and sms", subtitle: "Review and respond to emails and SMS", done: true, highlight: false),
        Task(time: "8:00 - 10:00", title: "Work on Projects", subtitle: "Focus on all the tasks related to Project", done: true, highlight: false),
        Task(time: "10:00 - 11:00", title: "Attend Meeting", subtitle: "Team meeting with the client ABC", done: false, highlight: true),
        Task(time: "11:00 - 13:00", title: "Work of XYZ", subtitle: "Change theme and ideas in XYZ", done: false, highlight: false),
        Task(time: "13:00 - 14:30", title: "Lunch Break", subtitle: "Enjoy a healthy lunch and take some rest", done: false, highlight: false)
    ]
    
    private var dates: [DateItem] {
           // Generate array of DateItem for the current month
           let calendar = Calendar.current
           // First day of current month
           guard let range = calendar.range(of: .day, in: .month, for: Date()),
                 let firstOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: Date()))
           else {
               return []
           }
           return range.compactMap { day -> DateItem? in
               if let date = calendar.date(byAdding: .day, value: day - 1, to: firstOfMonth) {
                   // Show all days, including future days in this month
                   return DateItem(date: date)
               }
               return nil
           }
       }

    let days: [(String, String)] = [
        ("14", "Mon"), ("15", "Tue"), ("16", "Wed"), ("17", "Thu")
    ]

    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            mainContent
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)
            
            Text("Search Tab")
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Search")
                }
                .tag(1)
            
            Text("Profile Tab")
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
                .tag(2)
        }
        .navigationBarBackButtonHidden(true)
    }
    
    var mainContent: some View {
        ZStack {
            Color.purple.opacity(0.11).ignoresSafeArea()
            
            NavigationLink(destination: CreateTaskView(), isActive: $showCreateTaskView) {
                EmptyView()
            }
            VStack(spacing: 0) {
                VStack(spacing: 0) {
                    // Header
                    HStack {
                        Button(action: {}) {
                            Image(systemName: "square.grid.2x2")
                                .foregroundColor(.white)
                                .frame(width: 36, height: 36)
                                .background(Color.purple.opacity(0.20))
                                .cornerRadius(10)
                        }
                        Spacer()
                        Text("14 Sept")
                            .font(.title3)
                            .fontWeight(.medium)
                            .foregroundColor(.white)
                        Spacer()
                        Button(action: {}) {
                            Image(systemName: "timer")
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 20)
                    
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Today")
                                .font(.title)
                                .bold()
                                .foregroundColor(.white)
                            Text("6 Tasks")
                                .foregroundColor(.white.opacity(0.76))
                        }
                        Spacer()
                        Button(action: {
                            print("Add New tapped")
                            showCreateTaskView = true
                        }) {
                            Text("Add New")
                                .fontWeight(.semibold)
                                .foregroundColor(.purple)
                                .padding(.vertical, 8)
                                .padding(.horizontal, 19)
                                .background(Color.white)
                                .cornerRadius(13)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 7)
                }
                .background(Color.purple)
                .cornerRadius(38, corners: [.topLeft, .topRight])
                
                // Replace your current HStack for days with this:

//                ScrollView(.horizontal, showsIndicators: false) {
//                    HStack(spacing: 14) {
//                        ForEach(days.indices, id: \.self) { i in
//                            VStack {
//                                Text(days[i].0)
//                                    .font(.headline)
//                                    .fontWeight(.bold)
//                                Text(days[i].1)
//                                    .font(.caption)
//                            }
//                            .frame(minWidth: 56)
//                            .foregroundColor(selectedDay == i ? .white : .black)
//                            .padding(.vertical, 14)
//                            .padding(.horizontal, 10)
//                            .background(selectedDay == i ? Color.purple : Color(.systemGray6))
//                            .cornerRadius(13)
//                            .onTapGesture { selectedDay = i }
//                        }
//                    }
//                    .padding(.horizontal)
//                }
//                .padding(.top, 16)
//                .padding(.bottom, 7)
                 
                ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(dates) { dateItem in
                                    VStack {
                                        Text(dateItem.dayNumber)
                                            .font(.headline)
                                            .fontWeight(.bold)
                                        Text(dateItem.dayShortName)
                                            .font(.caption)
                                    }
                                    .frame(width: 56, height: 70)
                                    .foregroundColor(Calendar.current.isDate(dateItem.date, inSameDayAs: selectedDate) ? .white : .black)
                                    .background(Calendar.current.isDate(dateItem.date, inSameDayAs: selectedDate) ? Color.purple : Color(.systemGray6))
                                    .cornerRadius(14)
                                    .onTapGesture {
                                        selectedDate = dateItem.date
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                        .padding(.vertical)
                  
                
                // My Tasks Title
                HStack {
                    Text("My Tasks")
                        .font(.title3)
                        .bold()
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top, 8)
                
                // Task List
                ScrollView {
                    VStack(spacing: 14) {
                        ForEach(tasks.indices, id: \.self) { i in
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(tasks[i].time)
                                        .font(.caption2)
                                        .foregroundColor(.black.opacity(0.7))
                                    Text(tasks[i].title)
                                        .font(.headline)
                                        .fontWeight(.semibold)
                                        .foregroundColor(tasks[i].highlight ? .purple : .black)
                                    Text(tasks[i].subtitle)
                                        .font(.caption)
                                        .foregroundColor(.black.opacity(0.62))
                                }
                                Spacer()
                                // Checkbox
                                Button(action: {
                                    tasks[i].done.toggle()
                                }) {
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 6)
                                            .stroke(tasks[i].done ? Color.purple : Color.gray.opacity(0.36), lineWidth: 2)
                                            .background(
                                                RoundedRectangle(cornerRadius: 6)
                                                    .fill(tasks[i].done ? Color.purple : Color.white)
                                            )
                                            .frame(width: 22, height: 22)
                                        if tasks[i].done {
                                            Image(systemName: "checkmark")
                                                .font(.system(size: 11, weight: .bold))
                                                .foregroundColor(.white)
                                        }
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                            .padding(14)
                            .background(tasks[i].highlight ? Color.purple.opacity(0.68) : Color.purple.opacity(0.17))
                            .cornerRadius(13)
                        }
                    }
                    .padding(.horizontal)
                }
                Spacer(minLength: 14)
            }
        }
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = 12.0
    var corners: UIRectCorner = .allCorners
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect,
                                byRoundingCorners: corners,
                                cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
