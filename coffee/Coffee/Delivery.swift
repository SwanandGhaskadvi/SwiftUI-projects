//
//  Delivery.swift
//  Coffee
//
//  Created by Student on 23/12/26.
//

import SwiftUI

struct Delivery: View {
    var body: some View {
        Image("Maps")
            .resizable()
            .ignoresSafeArea()
            .overlay(){
                VStack{
                    HStack{
                        Button(action:{
                            
                        }){
                            Image(systemName: "chevron.left")
                                .foregroundStyle(.black)
                                .frame(width:44,height:44)
                                .background(Color(#colorLiteral(red: 0.9294117647, green: 0.9294117647, blue: 0.9294117647, alpha: 1)))
                                .cornerRadius(12)
                        }
                        Spacer()
                        Button(action:{
                            
                        }){
                            Image(systemName:"scope")
                                .foregroundStyle(.black)
                                .frame(width:44,height:44)
                                .background(Color(#colorLiteral(red: 0.9294117647, green: 0.9294117647, blue: 0.9294117647, alpha: 1)))
                                .cornerRadius(12)
                        }
                    }
                    Spacer()
                    VStack{
                        RoundedRectangle(cornerRadius:16)
                            .frame(width:45,height:5)
                            .foregroundStyle(Color(#colorLiteral(red: 0.8901960784, green: 0.8901960784, blue: 0.8901960784, alpha: 1)))
                            .padding(.top)
                        
                        Text("10 minutes left")
                            .foregroundStyle(.black)
                            .font(.custom("Sora-SemiBold",size:16))
                            .padding(.top,)
                        HStack(spacing:4){
                            Text("Delivery to")
                                .foregroundStyle(Color(#colorLiteral(red: 0.6352941176, green: 0.6352941176, blue: 0.6352941176, alpha: 1)))
                                .font(.custom("Sora-Regular",size:12))
                            Text("Jl. Kpg Sutoyo")
                                .foregroundStyle(Color.black)
                                .font(.custom("Sora-SemiBold",size:12))
                        }
                        .padding(.top,8)
                        
                        HStack(spacing:10){
                            RoundedRectangle(cornerRadius:20)
                                .frame(width:71,height:4)
                                .foregroundStyle(Color(#colorLiteral(red: 0.2117647059, green: 0.7529411765, blue: 0.4941176471, alpha: 1)))
                            
                            RoundedRectangle(cornerRadius:20)
                                .frame(width:71,height:4)
                                .foregroundStyle(Color(#colorLiteral(red: 0.2117647059, green: 0.7529411765, blue: 0.4941176471, alpha: 1)))
                            RoundedRectangle(cornerRadius:20)
                                .frame(width:71,height:4)
                                .foregroundStyle(Color(#colorLiteral(red: 0.2117647059, green: 0.7529411765, blue: 0.4941176471, alpha: 1)))
                            
                            RoundedRectangle(cornerRadius:20)
                                .frame(width:71,height:4)
                                .foregroundStyle(Color(#colorLiteral(red: 0.8901960784, green: 0.8901960784, blue: 0.8901960784, alpha: 1)))


                        }
                        .padding(.top,20)
                        
                        HStack(spacing:16){
                            Image("Icon")
                                .resizable()
                                .frame(width:44,height:44)
                                .frame(width:56,height:56)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color(#colorLiteral(red: 0.8901960784, green: 0.8901960784, blue: 0.8901960784, alpha: 1)).opacity(0.6),lineWidth:1)
                                )
                                .padding(.leading)
                            VStack(spacing:4){
                                HStack{
                                    Text("Delivered your Order")
                                        .font(.custom("Sora-SemBold",size: 14))
                                    
                                    Spacer()
                                }
                                HStack{
                                    Text("We will deliver your goods to you in \nthe shortes possible time.")
                                        .font(.custom("Sora-Light",size: 12))
                                        .foregroundStyle(Color(#colorLiteral(red: 0.6352941176, green: 0.6352941176, blue: 0.6352941176, alpha: 1)))
                                    Spacer()
                                }
                                   
                            }
                                
                            Spacer()
                        }
                        .frame(width:327,height:77)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color(#colorLiteral(red: 0.8901960784, green: 0.8901960784, blue: 0.8901960784, alpha: 1)).opacity(0.6),lineWidth:1)
                        )
                        .padding(.top)
                        
                        HStack{
                            HStack(spacing:16){
                            Image("Profile")
                                VStack(spacing:4){
                                    HStack{
                                        Text("Brooklyn Simmons")
                                            .font(.custom("Sora-SemiBold",size:14))
                                        Spacer()
                                    }
                                    HStack{
                                        Text("Personal Courier")
                                            .font(.custom("Sora-Regular",size:12))
                                            .foregroundStyle(Color(#colorLiteral(red: 0.6352941176, green: 0.6352941176, blue: 0.6352941176, alpha: 1)))
                                        Spacer()
                                    }
                                }
                            }
                            Spacer()
                            Image(systemName: "phone.connection")
                                .font(.system(size: 24))
                                .frame(width:44,height:44)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color(#colorLiteral(red: 0.8901960784, green: 0.8901960784, blue: 0.8901960784, alpha: 1)).opacity(0.6),lineWidth:1)
                                )
                        }
                        .padding(.top,30)
                        .frame(width:327,height:56)
                           Spacer()
                    }
                    .frame(width:400,height:322)
                    .background(.white)
                }
                .padding(.horizontal,35)
                
            }
    }
}

#Preview {
    Delivery()
}
