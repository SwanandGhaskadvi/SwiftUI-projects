//
//  Detail Item.swift
//  Coffee
//
//  Created by Student on 16/12/2026.
//

import SwiftUI

struct Detail_Item: View {
    var body: some View {
        VStack{
            HStack(spacing:119){
                Button(action:{
                    
                }){
                    Image(systemName: "chevron.compact.left")
                        .font(.system(size: 24))
                        .foregroundStyle(Color(#colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)))
                        .multilineTextAlignment(.leading)
                }
                Text("Detail")
                    .font(.custom("Sora-SemiBold", size: 16))
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                Button(action:{
                    
                }){
                    Image(systemName: "heart")
                        .font(.system(size: 24))
                        .foregroundStyle(Color(#colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)))
                        .multilineTextAlignment(.trailing)
                }
            }
            .frame(width:327,height:44)
            VStack{
                Image("Image")
                    .resizable()
                    .scaledToFit()
                    .frame(width:327,height:202)
                    .padding(.top,5)
            }
            VStack(alignment: .leading){
                HStack(){
                    Text("Caffee Mocha")
                        .multilineTextAlignment(.leading)
                        .font(.custom("Sora-SemiBold", size: 20))
                        .foregroundStyle(Color(#colorLiteral(red: 0.1879820824, green: 0.1879820824, blue: 0.1879820824, alpha: 1)))
                        .fontWeight(.bold)
                        .padding(.top)
                    Spacer()
                }
                HStack(spacing:140){
                    Text("Ice/Hot")
                        .font(.custom("Sora-Regular", size: 12))
                        .foregroundStyle(Color(#colorLiteral(red: 0.6352941176, green: 0.6352941176, blue: 0.6352941176, alpha: 1)))
                        .padding(.bottom,30)
                    HStack(){
                        Button(action:{
                            
                        }){
                            VStack{
                                Image("Icon")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width:40,height:40)
                            }
                            .background(Color(#colorLiteral(red: 0.9294117647, green: 0.9294117647, blue: 0.9294117647, alpha: 1)))
                            .frame(width:44,height:44)
                            .cornerRadius(12)
                        }
                        
                        Button(action:{
                            
                        }){
                            VStack{
                                Image("Icon-2")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width:40,height:40)
                            }
                            .background(Color(#colorLiteral(red: 0.9294117647, green: 0.9294117647, blue: 0.9294117647, alpha: 1)))
                            .frame(width:44,height:44)
                            .cornerRadius(12)
                        }
                        
                        Button(action:{
                            
                        }){
                            VStack{
                                Image("Icon-3")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width:40,height:40)
                            }
                            .background(Color(#colorLiteral(red: 0.9294117647, green: 0.9294117647, blue: 0.9294117647, alpha: 1)))
                            .frame(width:44,height:44)
                            .cornerRadius(12)
                        }
                    }
                }
                
                HStack(spacing: 3){
                    Image(systemName: "star.fill")
                        .font(.system(size: 20))
                        .foregroundStyle(Color(#colorLiteral(red: 0.9843137255, green: 0.7450980392, blue: 0.1294117647, alpha: 1)))
                    HStack(spacing: 3){
                        Text("4.8")
                            .font(.custom("Sora-SemiBold", size: 16))
                        
                        Text("(230)")
                            .font(.custom("Sora-Regular", size: 12))
                            .foregroundStyle(Color(#colorLiteral(red: 0.6352941176, green: 0.6352941176, blue: 0.6352941176, alpha: 1)))
                            .padding(.top,3)
                    }
                }
                Divider()
                    .padding(.top)
                
                VStack{
                    HStack{
                        Text("Description")
                            .font(.custom("Sora-SemiBold", size: 20))
                            .foregroundStyle(Color.black)
                        Spacer()
                    }
                    HStack{
                        Text("A cappuccino is an approximately 150 ml (5 oz)\n beverage, with 25 ml of espresso coffee and \n85ml of fresh milk the fo..Read more")
                            .font(.custom("Sora-Regular", size: 14))
                            .foregroundStyle(Color(#colorLiteral(red: 0.6352941176, green: 0.6352941176, blue: 0.6352941176, alpha: 1)))
                            .padding(.top,1)
                        Spacer()
                    }
                }
                .padding(.top)
                
                VStack{
                    HStack{
                        Text("Size")
                            .font(.custom("Sora-SemiBold", size: 20))
                        Spacer()
                    }
                    HStack(spacing:16){
                        Button(action:{
                            
                        }){
                            Text("S")
                                .foregroundStyle(Color.black)
                                .frame(width:96,height:41)
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .overlay(
                                    RoundedRectangle(cornerRadius:12)
                                        .stroke(Color(#colorLiteral(red: 0.8901960784, green: 0.8901960784, blue: 0.8901960784, alpha: 1)),lineWidth: 1.5)
                                )
                        }
                        
                        Button(action:{
                            
                        }){
                            Text("M")
                                .foregroundStyle(Color.black)
                                .frame(width:96,height:41)
                                .background(Color(#colorLiteral(red: 0.9764705882, green: 0.9490196078, blue: 0.9294117647, alpha: 1)))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .overlay(
                                    RoundedRectangle(cornerRadius:12)
                                        .stroke(Color(#colorLiteral(red: 0.7764705882, green: 0.4862745098, blue: 0.3058823529, alpha: 1)),lineWidth: 1.5)
                                )
                        }
                        
                        Button(action:{
                            
                        }){
                            Text("L")
                                .foregroundStyle(Color.black)
                                .frame(width:96,height:41)
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .overlay(
                                    RoundedRectangle(cornerRadius:12)
                                        .stroke(Color(#colorLiteral(red: 0.8901960784, green: 0.8901960784, blue: 0.8901960784, alpha: 1)),lineWidth: 1.5)
                                )
                        }
                        Spacer()
                    }
                    
                    .padding(.top,)
                }
                .padding(.top)
                            }
            .frame(width:327)
            Spacer()
        }
//        .padding(.horizontal,10)
    }
}

#Preview {
    Detail_Item()
}
