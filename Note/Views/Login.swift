//
//  Login.swift
//  Note
//
//  Created by Awadhesh on 2025-09-26.
//

import SwiftUI

struct ContentView: View {
    // ये वेरिएबल्स यूजर के इनपुट को स्टोर करेंगे।
    // @State UI को बताता है कि जब ये वैल्यू बदलें तो व्यू को रिफ्रेश करें।
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var navigateToCreateTask = false

    var body: some View {
        NavigationView {
                    VStack(spacing: 20) {
                        // ... other fields
                        
                        NavigationLink(destination: HomeView(), isActive: $navigateToCreateTask) {
                            EmptyView()
                        }
                
                Spacer() // ऊपर से स्पेस देने के लिए
                
                // ऐप का लोगो या टाइटल
                Image(systemName: "lock.shield.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                Text("Welcome Back!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Log in to continue")
                    .foregroundColor(.gray)
                
                // ईमेल इनपुट फ़ील्ड
                TextField("Email Address", text: $email)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .keyboardType(.emailAddress) // ईमेल के लिए कीबोर्ड दिखाता है
                    .textInputAutocapitalization(.never) // ऑटो-कैपिटलाइज़ेशन बंद करता है

                // पासवर्ड इनपुट फ़ील्ड
                // SecureField पासवर्ड को छुपा देता है (जैसे ••••)
                SecureField("Password", text: $password)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)

                // लॉगिन बटन
                        Button(action: {
                            print("Hello Changes")
                            // Trigger navigation
                            navigateToCreateTask = true
                            print("Login tapped!")
                            
                            print("Email: \(email), Password: \(password)")
                            
                            
                        }) {
                    Text("Log In")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity) // बटन को पूरी चौड़ाई देता है
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                
                Spacer() // नीचे से स्पेस देने के लिए
                
                // नया अकाउंट बनाने या पासवर्ड भूल जाने का ऑप्शन
                HStack {
                    
                    Text("Don't have an account?")
                    NavigationLink("Sign Up") {
                        SignUpView()
                        
                      
                    }
                }
                .padding(.bottom, 20)
                
            }
            .padding(.horizontal, 30) // साइड से पैडिंग
            .navigationTitle("Login") // नेविगेशन बार में टाइटल
            .navigationBarHidden(true) // नेविगेशन बार को छुपा सकते हैं अगर चाहें
        }
    }
}

// यह प्रीव्यू देखने के लिए है
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
