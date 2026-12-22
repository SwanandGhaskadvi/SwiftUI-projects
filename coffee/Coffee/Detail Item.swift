//
//  Detail Item.swift
//  Coffee
//
//  Created by Student on 16/12/2026.
//

import SwiftUI

struct Detail_Item: View {
    @State private var selectedSize:String = "M"
    @State private var hoveredSize: String? = nil
    @State private var isLiked = false
    
    let sizes = ["S","M","L"]
    let brandBrown = Color(#colorLiteral(red: 0.981852591, green: 0.9593228698, blue: 0.9435481429, alpha: 1))
    var body: some View {
        NavigationStack{
            VStack{
                HStack(spacing:119){
                        NavigationLink(destination: Home())
                {
                        Image(systemName: "chevron.compact.left")
                            .font(.system(size: 24))
                            .foregroundStyle(Color(#colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)))
                            .multilineTextAlignment(.leading)
                    }
                    Text("Detail")
                        .font(.custom("Sora-SemiBold", size: 16))
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                    Button{
                        withAnimation(.spring(response:0.3,dampingFraction: 0.6)){
                            isLiked.toggle()
                        }
                    }label:{
                        Image(systemName: isLiked ? "heart.fill" : "heart")
                            .font(.system(size: 24))
                            .foregroundStyle(isLiked ? .red : .black)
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
                        .frame(width:327)
                    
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
                            ForEach(sizes,id: \.self){ size in
                                let isSelected = (selectedSize == size)
                                let isHovered = (hoveredSize == size)
                                Button{
                                    withAnimation(.easeInOut(duration:0.15)){
                                        selectedSize = size
                                    }
                                }label:{
                                    Text(size)
                                        .foregroundStyle(Color.black)
                                        .frame(width:96,height:41)
                                        .background(
                                            isSelected ? brandBrown :
                                                (isHovered ? Color.gray.opacity(0.08) : Color.white)
                                        )
                                        .clipShape(RoundedRectangle(cornerRadius: 12))
                                        .overlay(
                                            RoundedRectangle(cornerRadius:12)
                                                .stroke(
                                                    isSelected ? Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1)) :
                                                        (isHovered ? brandBrown.opacity(0.5) : Color.gray.opacity(0.3)),
                                                    lineWidth: 1.5)
                                        )
                                }
                                .buttonStyle(.plain)
                                .onHover{ hovering in
                                    withAnimation(.easeInOut(duration:0.15)){
                                        hoveredSize = hovering ? size : nil
                                    }
                                    
                                }
                            }
                            Spacer()
                        }
                        .padding(.top)
                    }
                    .padding(.top)
                }
                .padding(.leading,40)
                .frame(maxWidth:.infinity)
                Spacer()
                HStack(spacing: 60){
                    VStack(spacing:4){
                        Text("Price")
                            .font(.custom("Sora-Regular", size: 14))
                            .foregroundStyle(Color(#colorLiteral(red: 0.6322571039, green: 0.6322571039, blue: 0.6322571039, alpha: 1)))
                        Text("$4.53")
                            .font(.custom("Sora-SemiBold", size: 18))
                            .foregroundStyle(Color(#colorLiteral(red: 0.7764705882, green: 0.4862745098, blue: 0.3058823529, alpha: 1)))
                    }
                    Button(action:{
                        
                    }){
                        Text("Buy Now")
                            .foregroundStyle(Color.white)
                            .frame(width:217,height:56)
                            .background(Color(#colorLiteral(red: 0.7764705882, green: 0.4862745098, blue: 0.3058823529, alpha: 1)))
                            .cornerRadius(16)
                    }
                }
                .frame(width:400,height:120)
                .background(Color.white)
                .clipShape(
                    .rect(
                        topLeadingRadius: 24,
                        bottomLeadingRadius: 0,
                        bottomTrailingRadius: 0,
                        topTrailingRadius: 24
                    ))
                .ignoresSafeArea(edges:.bottom)
                
            }
            .frame(maxWidth: .infinity)
            .background(Color(#colorLiteral(red: 0.9436392188, green: 0.9436392188, blue: 0.9436392188, alpha: 1)))
        }
    }
}

#Preview {
    Detail_Item()
}
