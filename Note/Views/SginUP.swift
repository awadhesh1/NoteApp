import SwiftUI

struct SignUpView: View {
    // इनपुट फील्ड्स के लिए State वेरिएबल्स
    @State private var fullName: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    
    // एरर दिखाने के लिए Alert वेरिएबल्स
    @State private var showAlert: Bool = false
    @State private var alertMessage: String = ""
    
    @Environment(\.dismiss) private var dismiss


    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                
                Spacer()
                
                // स्क्रीन का टाइटल
                Text("Create Account")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Join us and start your journey!")
                    .foregroundColor(.gray)
                
                // फुल नेम इनपुट फ़ील्ड
                TextField("Full Name", text: $fullName)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .autocapitalization(.words) // हर शब्द का पहला अक्षर बड़ा

                // ईमेल इनपुट फ़ील्ड
                TextField("Email Address", text: $email)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)

                // पासवर्ड इनपुट फ़ील्ड
                SecureField("Password", text: $password)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    
                // पासवर्ड कन्फर्म करने के लिए फ़ील्ड
                SecureField("Confirm Password", text: $confirmPassword)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)

                // साइन-अप बटन
                Button(action: signUpUser) {
                    Text("Sign Up")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                
                Spacer()
                    .navigationBarBackButtonHidden(true)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                // लॉगिन स्क्रीन पर वापस जाने का ऑप्शन
                HStack {
                    Text("Already have an account?")
                    Button("Log In") {
                        
                    Button(action: {
                                    dismiss()
                                }) {
                                    HStack {
                                        Image(systemName: "chevron.backward")
                                        Text("Back")
                                    }
                                }
                            }
                        }
                    }
                               
                }
                .padding(.bottom, 20)
                
            }
            .padding(.horizontal, 30)
            .navigationBarHidden(true)
            // .alert() मॉडिफायर एरर मैसेज दिखाने के लिए है
            .alert(isPresented: $showAlert) {
                Alert(title: Text("Error"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
            }
        }
    }
    
    // साइन-अप लॉजिक के लिए फंक्शन
    func signUpUser() {
        // 1. जाँचें कि क्या कोई फ़ील्ड खाली है
        if fullName.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty {
            alertMessage = "Please fill in all fields."
            showAlert = true
            return
        }
        
        // 2. जाँचें कि क्या पासवर्ड और कन्फर्म पासवर्ड एक जैसे हैं
        if password != confirmPassword {
            alertMessage = "Passwords do not match. Please try again."
            showAlert = true
            return
        }
        
        // अगर सब कुछ सही है
        print("Sign up successful!")
        print("Name: \(fullName), Email: \(email)")
        
        // यहाँ पर आप यूजर का डेटा सर्वर पर भेज सकते हैं
    }
}


// यह प्रीव्यू देखने के लिए है
struct SignUpView_Previews: PreviewProvider {
    static var previews: some View {
        SignUpView()
    }
}
