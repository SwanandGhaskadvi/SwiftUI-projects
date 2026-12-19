//
//  Home.swift
//  Coffee
//
//  Created by student on 08/12/26.
//

import SwiftUI

struct Home: View {
    @State private var isExpanded:Double = 0
    @State private var search = "Search Coffee"
    let categories = ["All Coffee","Machiato","Latte","Americano"]
    @State private var selectedCategory = "All Coffee"
    var body: some View {
        
        VStack(){
            VStack(){
                HStack(){
                    Text("Location")
                        .font(.custom("Sora-Regular",size:12))
                        .foregroundStyle(Color(#colorLiteral(red: 0.6957297921, green: 0.6957296729, blue: 0.6957296729, alpha: 1)))
                        .padding(.top,70)
                    Spacer()
                }
                HStack(alignment:.center){
                    Text("Bilzen,Tanjungbalai")
                        .font(.custom("Sora-ExtraBold",size:14))
                        .foregroundStyle(Color.white)
                        .padding(.top,6)
                    Button(action:{
                        withAnimation(.bouncy(duration:0.25)){
                            isExpanded = 180
                        }completion:{
                            withAnimation(.easeInOut(duration:0.25)){
                                isExpanded = 0
                            }
                        }
                    }){
                        Image(systemName:"chevron.down")
                            .font(.custom("Sora-SemiBold",size:14))
                            .foregroundStyle(Color.white)
                            .rotationEffect(.degrees(isExpanded))
                            .padding(.top,8)
                    }
                    Spacer()
                        
                }
                HStack(spacing:35){
                    HStack(){
                        Image(systemName:"magnifyingglass")
                            .foregroundStyle(Color.white)
                            .frame(width:16,height:16)
                            .padding(.leading,20)
                        TextField("Search Coffee", text: $search)
                            .foregroundStyle(Color(#colorLiteral(red: 0.6957297921, green: 0.6957296729, blue: 0.6957296729, alpha: 1)))
                            .font(.custom("Sora-Reglar",size:14))
                        Spacer()
                    }
                    .frame(width:259,height:52)
                    .background(Color(#colorLiteral(red: 0.2177622914, green: 0.2177622914, blue: 0.2177622914, alpha: 1)))
                    .cornerRadius(20)
                    .padding(.top,10)
                    
                    Button(action:{
                        
                    }){
                        HStack(alignment: .center){
                            Image(systemName:"slider.horizontal.3")
                                .foregroundStyle(Color.white)
                        }
                        .frame(width:52,height:52)
                        .background(Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1)))
                        .cornerRadius(10)
                        .padding(.top,10)
                        
                        Spacer()
                        
                    }
                }
                Spacer()
            }
            .padding(.horizontal,20)
            .frame(height:280)
            .background(
                LinearGradient(colors:[Color(#colorLiteral(red: 0.2511924207, green: 0.2511924207, blue: 0.2511924207, alpha: 1)),Color(#colorLiteral(red: 0.0834152922, green: 0.0834152922, blue: 0.0834152922, alpha: 1)),.black],
                               startPoint: .leading,
                               endPoint: .trailing
                )
                )
                .overlay(){
                    Image("Banner")
                        .resizable()
                        .scaledToFit()
                        .frame(width:327,height:140)
                        .padding(.top,270)
            }
            Spacer()
            
        }
        .ignoresSafeArea()
        VStack(){
            ScrollView(.horizontal,showsIndicators: false){
                HStack(spacing:2){
                    ForEach(categories,id: \.self){ category in
                        Button(action: {
                            withAnimation(.easeInOut(duration: 0.2)){
                                selectedCategory = category
                            }
                            
                        }) {
                            Text(category)
                                .frame(width:87,height:29)
                                .font(.custom("Sora-SemiBold",size:14))
                                .foregroundStyle(selectedCategory == category ? .white : .black)
                                .background(selectedCategory == category ? Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1)) : .clear)
                                .cornerRadius(10)
                        }
                    }
                    
                }
            }
            ScrollView(.vertical,showsIndicators: false){
                VStack{
                    HStack(spacing:10){
                        Product()
                        Product_2()
                    }
                    .padding(.top,4)
                    .frame(maxWidth: .infinity)
                    HStack(spacing:10){
                        Product_3()
                        Product_4()
                    }
                    .padding(.top,4)
                    .frame(maxWidth: .infinity)
                }
            }
            VStack(alignment: .center){
                    HStack(spacing: 56){
                        Button(action:{
                            
                        }){
                            Image(systemName: "house.fill")
                                .font(.system(size: 24))
                                .foregroundStyle(Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1)))
                        }
                        Button(action:{
                            
                        }){
                            Image(systemName: "heart")
                                .font(.system(size: 24))
                                .foregroundStyle(Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1)))
                        }
                        Button(action:{
                            
                        }){
                            Image(systemName: "handbag")
                                .font(.system(size: 24))
                                .foregroundStyle(Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1)))
                        }
                        Button(action:{
                            
                        }){
                            Image(systemName: "bell.badge")
                                .font(.system(size: 24))
                                .foregroundStyle(Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1)))
                        }
                    }
                    .frame(width:400,height:80)
                    .background(Color(#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)))
                    .clipShape(
                        .rect(
                        topLeadingRadius: 24,
                        bottomLeadingRadius: 0,
                        bottomTrailingRadius: 0,
                        topTrailingRadius: 24
                    ))
                    .shadow(color:Color.black.opacity(0.06),radius:10)
                }
                .ignoresSafeArea(edges:.bottom)
                .frame(height:47)
            }
        .frame(height: 490)
        .padding(.horizontal,39)
        .padding(.top)
        .ignoresSafeArea()
        Spacer()
            .background(Color(#colorLiteral(red: 0.9436392188, green: 0.9436392188, blue: 0.9436392188, alpha: 1)))
    }
}

#Preview {
    Home()
}
