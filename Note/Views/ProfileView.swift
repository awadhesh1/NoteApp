import SwiftUI

struct ProfileView: View {
    var body: some View {
        
        NavigationView {
                    VStack(spacing: 20) {
                        // Profile Image
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 120, height: 120)
                            .foregroundColor(.purple)
                            .clipShape(Circle())
                            .shadow(radius: 8)
                        
                        // User Name
                        Text("Awedesh Singh")
                            .font(.title)
                            .fontWeight(.bold)
                        
                        // User Bio
                        Text("iOS & Flutter Developer | Tech Enthusiast 🚀")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        
                        Spacer()
                    }
                    .padding()
                    .navigationBarTitle("Profile", displayMode: .inline)
                    .navigationBarItems(
                        leading:
                            Button(action: {
                                print("Menu tapped")
                            }) {
                                Image(systemName: "square.grid.2x2")
                                    .foregroundColor(.purple)
                                    .frame(width: 36, height: 36)
                                    .background(Color.purple.opacity(0.15))
                                    .cornerRadius(10)
                            },
                        trailing:
                            Button(action: {
                                print("Settings tapped")
                            }) {
                                Image(systemName: "gearshape.fill")
                                    .foregroundColor(.purple)
                            }
                    )
                }
           
        VStack(spacing: 5) {
            
             
            // Stats (Followers, Following, Posts)
            HStack(spacing: 40) {
                VStack {
                    Text("120")
                        .font(.headline)
                    Text("Posts")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                VStack {
                    Text("5K")
                        .font(.headline)
                    Text("Followers")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                VStack {
                    Text("200")
                        .font(.headline)
                    Text("Following")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            .padding(.top, 10)
            
            // Buttons
            HStack(spacing: 20) {
                Button(action: {
                    print("Edit Profile tapped")
                }) {
                    Text("Edit Profile")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .frame(width: 140, height: 44)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                
                Button(action: {
                    print("Logout tapped")
                }) {
                    Text("Logout")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .frame(width: 100, height: 44)
                        .background(Color.red.opacity(0.8))
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            .padding(.top, 10)
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ProfileView()
}
