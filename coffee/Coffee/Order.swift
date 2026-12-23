//
//  Order.swift
//  Coffee
//
//  Created by Student on 22/12/2026.
//

import SwiftUI

struct Order: View {
    @State private var selectedOption = "Delivery"
    @State private var hoveredOption:String? = nil
    
    let options = ["Delivery","Pick Up"]
    let brandBrown = Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1))
    var body: some View {
        VStack{
            HStack(spacing:125){
                Button(action:{
                    
                }){
                    Image(systemName: "chevron.left")
                        .font(.system(size: 24))
                        .foregroundStyle(.black)
                }
                Text("Order")
                    .font(.custom("Sora-SemiBold",size:16))
                Spacer()
            }
            
            HStack(){
                ForEach(options, id : \.self){ option in
                    let isSelected = selectedOption == option
                    let isHovered = hoveredOption == option
                    Button{
                        withAnimation(.easeInOut(duration:0.2)){
                            selectedOption = option
                        }
                    }label:{
                        Text(option)
                            .font(.custom("Sora-SemiBold", size: 16))
                            .frame(width:153,height: 35)
                            .background(isSelected ? brandBrown : .clear)
                            .foregroundStyle(isSelected ? .white : .primary)
                            .cornerRadius(8)
                        
                    }
            }
        }
            .frame(width:327,height:43)
            .background(Color.white)
            .cornerRadius(12)
            .padding(.top,20)
            
            VStack{
                HStack{
                    Text("Delivery Address")
                        .font(.custom("Sora-SemiBold",size:16))
                    Spacer()
                }
                
                HStack{
                    Text("Jl. Kpg Sutoyo")
                        .font(.custom("Sora-SemiBold",size:14))
                        .padding(.top)
                    Spacer()
                }
                
                HStack{
                    Text("Kpg. Sutoyo No. 620, Bilzen, Tanjungbalai.")
                        .font(.custom("Sora-Regular",size:12))
                        .foregroundStyle(Color(#colorLiteral(red: 0.6957297921, green: 0.6957296729, blue: 0.6957296729, alpha: 1)))
                        .padding(.top,3)
                    Spacer()
                }
                
                HStack(spacing: 8){
                    Button(action:{
                        
                    }){
                        HStack(){
                            Image(systemName: "square.and.pencil")
                                .font(.system(size: 14))
                                .foregroundStyle(.black)
                            Text("Edit Address")
                                .font(.custom("Sora-Regular",size: 12))
                                .foregroundStyle(.black)
                                .padding(.top,2)
                            
                        }
                        .frame(width:120,height:26)
                        .overlay(Capsule()
                            .stroke(Color.gray.opacity(0.5),lineWidth: 1))
                        .padding(.top)
                    }
                    
                    Button(action:{
                        
                    }){
                        HStack(){
                            Image(systemName: "doc.text")
                                .font(.system(size: 14))
                                .foregroundStyle(.black)
                            Text("Add Note")
                                .font(.custom("Sora-Regular",size: 12))
                                .foregroundStyle(.black)
                                .padding(.top,2)
                            
                        }
                        .frame(width:101,height:26)
                        .overlay(Capsule()
                            .stroke(Color.gray.opacity(0.5),lineWidth: 1))
                        .padding(.top)
                    }
                    
                    
                    Spacer()
                }
                .padding(.trailing,90)
                .frame(width:229,height:26)
              
                }
                .padding(.top)
            
            Divider()
                .padding(.top)
                .frame(width:295)
            
            HStack{
                Image("Image 1")
                VStack{
                    Text("Caffee Mocha")
                        .font(.custom("Sora-SemiBold",size:16))
                        Text("Deep Foam")
                            .font(.custom("Sora-Regular",size:12))
                            .foregroundStyle(Color(#colorLiteral(red: 0.6957297921, green: 0.6957296729, blue: 0.6957296729, alpha: 1)))
                            .padding(.trailing,35)
                }
                .padding(.leading,5)
                Spacer()
                HStack(spacing:18){
                    Button(action:{
                        
                    }){
                        Image(systemName: "minus")
                            .foregroundStyle(.black)
                            .frame(width:24,height:24)
                            .background(.white)
                            .cornerRadius(10)
                            .frame(width:24,height:24)
                            .overlay(Circle()
                                .stroke(Color.gray.opacity(0.5),lineWidth:1)
                            )
                    }
                    Text("1")
                        .font(.custom("Sora-SemiBold", size: 14))
                    
                    Button(action:{
                        
                    }){
                        Image(systemName: "plus")
                            .foregroundStyle(.black)
                            .frame(width:24,height:24)
                            .background(.white)
                            .cornerRadius(10)
                            .frame(width:24,height:24)
                            .overlay(Circle()
                                .stroke(Color.gray.opacity(0.5),lineWidth:1)
                            )
                    }
                }
            }
            .frame(width:327,height:54)
            .padding(.top)
            
            Rectangle()
                .foregroundStyle(Color(#colorLiteral(red: 0.981852591, green: 0.9593228698, blue: 0.9435481429, alpha: 1)))
                .frame(width:400,height:4)
                .padding(.top)
            
            Button(action:{
                
            }){
                HStack{
                    Image("Icon 1")
                        .padding(.leading)
                    Text("1 Discount is Applies")
                        .font(.custom("Sora-SemiBold", size: 14))
                        .padding(.leading,4)
                        .foregroundStyle(.black)
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .font(.system(size: 20))
                        .padding(.trailing)
                        .foregroundStyle(.black)
                    
                }
                .frame(width:327,height:56)
                .background(.white)
                .cornerRadius(16)
                .frame(width:327,height:56)
                .overlay(
                    Rectangle()
                        .stroke(Color(#colorLiteral(red: 0.9436392188, green: 0.9436392188, blue: 0.9436392188, alpha: 1)).opacity(0.5),lineWidth:1)
                )
                .cornerRadius(16)
                .padding(.top,)
            }
            
            
            
            VStack{
                HStack{
                    Text("Payment Summary")
                        .font(.custom("Sora-SemiBold", size: 16))
                    Spacer()
                }
                HStack(spacing:260){
                    Text("Price")
                        .font(.custom("Sora-Regular", size: 14))
                        .foregroundStyle(Color(#colorLiteral(red: 0.2511924207, green: 0.2511924207, blue: 0.2511924207, alpha: 1)))
                    Text("$ 4.53")
                        .font(.custom("Sora-SemiBold", size: 14))
                }
                .padding(.top,5)
                
                HStack(spacing:260){
                    Text("Delivery Fee")
                        .font(.custom("Sora-Regular", size: 14))
                        .foregroundStyle(Color(#colorLiteral(red: 0.2511924207, green: 0.2511924207, blue: 0.2511924207, alpha: 1)))
                    Text("$ 2.0")
                        .strikethrough(true,color:.black)
                    Text("$ 1.0")
                        .font(.custom("Sora-SemiBold", size: 14))
                        .foregroundStyle(.black)
                }
               
            }
            .padding(.top)
            
            VStack(spacing:20){
                Button(action:{
                    
                }){
                HStack(){
                    Image(systemName: "wallet.bifold")
                        .foregroundStyle(Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1)))
                        .font(.system(size: 20))
                    VStack{
                        Text("Cash/Wallet")
                            .font(.custom("Sora-SemiBold", size: 14))
                            .foregroundStyle(.black)
                        Text("$ 5.53")
                            .font(.custom("Sora-SemiBold", size: 12))
                            .foregroundStyle(Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1)))
                            .padding(.trailing,40)
                    }
                    Spacer()
                  
                        Image(systemName: "chevron.down")
                            .foregroundStyle(.black)
                            .font(.system(size: 20))
                    }
                }
                Button(action:{
                    
                }){
                    Text("Order")
                        .font(.custom("Sora-SemiBold", size: 16))
                        .foregroundStyle(.white)
                        .frame(width:327,height:56)
                        .background(Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1)))
                        .cornerRadius(16)
                }
                Spacer()
            }
            .padding(.top,30)
            .padding(.horizontal,35)
            .frame(width:400,height:165)
            .background(.white)
            .clipShape(
                .rect(
                    topLeadingRadius: 24,
                    bottomLeadingRadius: 0,
                    bottomTrailingRadius: 0,
                    topTrailingRadius: 24
                ))
            
        }
        .padding(.horizontal,35)
        .background(Color(#colorLiteral(red: 0.9436392188, green: 0.9436392188, blue: 0.9436392188, alpha: 1)))
        Spacer()
    }
}

#Preview {
    Order()
}
