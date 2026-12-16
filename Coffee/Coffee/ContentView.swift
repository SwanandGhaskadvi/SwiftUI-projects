//
//  ContentView.swift
//  Coffee
//
//  Created by student on 07/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack{
            VStack(spacing:0){
                VStack {
                    Image("Image Onboarding")
                        .resizable()
                        .scaledToFill()
                        .frame(height:536)
                        .shadow(color:.black.opacity(5),radius:10,x:0,y:5)
                    Spacer()
                }
                .overlay(alignment:.bottom){
                    VStack(){
                        
                        Text("Fall in Love With \n  Coffee in Blissful \n Delight!")
                            .foregroundStyle(.white)
                            .font(.custom("Sora-Bold",size: 32))
                            .multilineTextAlignment(.center)
                        
                        Text("Welcome to our cozy coffee corner,where \n every cup is delightful for you.")
                            .multilineTextAlignment(.center)
                            .foregroundStyle(Color(#colorLiteral(red: 0.6957297921, green: 0.6957296729, blue: 0.6957296729, alpha: 1)))
                            .padding(.top,1)
                        
                        
                        
                            NavigationLink(destination: Home())
                        {
                            Text("Get Started")
                                .frame(width:327,height:56)
                                .foregroundStyle(Color.white)
                                .font(.custom("Sora-Bold",size: 16))
                                .fontWeight(.heavy)
                                .background(Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1)))
                                .cornerRadius(16)
                        }
                        .padding(.top)
                        Spacer()
                    }
                    .padding(.top,30)
                    .frame(width:410 , height:360)
                    .background(Color.black)
                }
                
            }
            .ignoresSafeArea()
        }
    }
}

#Preview {
    ContentView()
}
