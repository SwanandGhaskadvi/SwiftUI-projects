//
//  Product.swift
//  Coffee
//
//  Created by student on 09/12/26.
//

import SwiftUI

struct Product: View {
    var body: some View {
        NavigationStack{
            
                VStack{
                    
                    VStack{
                        Image("Image & Rating")
                            .resizable()
                            .scaledToFill()
                            .frame(width:140,height:128)
                            .padding(.top,10)
                    }
                    Spacer()
                    VStack{
                        HStack{
                            Text("Caffe Mocha")
                                .font(.custom("Sora-SemiBold",size:16))
                                .foregroundStyle(Color.black)
                            Spacer()
                        }
                        HStack{
                            Text("Deep Foam")
                                .font(.custom("Sora-Regular",size:12))
                                .foregroundStyle(Color(#colorLiteral(red: 0.6957297921, green: 0.6957296729, blue: 0.6957296729, alpha: 1)))
                                .padding(.top,1)
                            Spacer()
                        }
                        
                        HStack(spacing:10){
                            Text("$4.53")
                                .font(.custom("Sora-SemiBold",size:18))
                                .foregroundStyle(Color.black)
                                .padding(.top,10)
                            Button(action:{
                                
                            }){
                                Image(systemName:"plus")
                                    .frame(width:32,height:32)
                                    .foregroundStyle(Color.white)
                                    .background(Color(#colorLiteral(red: 0.822751224, green: 0.5611867905, blue: 0.3772003055, alpha: 1)))
                                    .cornerRadius(5)
                                    .padding(.top,8)
                                    .padding(.leading,40)
                            }
                        }
                        Spacer()
                    }
                }
                .padding(.horizontal,10)
                .background(Color(#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)))
                .frame(width:156,height:238)
                .cornerRadius(20)
                .shadow(radius:1)
            }
        }
        }

#Preview {
    Product()
}
