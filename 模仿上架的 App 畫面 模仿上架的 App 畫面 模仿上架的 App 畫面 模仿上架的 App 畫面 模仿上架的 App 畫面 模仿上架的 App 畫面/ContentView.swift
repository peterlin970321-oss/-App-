//
//  ContentView.swift
//  模仿上架的 App 畫面 模仿上架的 App 畫面 模仿上架的 App 畫面 模仿上架的 App 畫面 模仿上架的 App 畫面 模仿上架的 App 畫面
//
//  Created by 林佳諒 on 2026/4/5.
//

import SwiftUI
import SwiftData

// 資料模型
struct ContentListing: Identifiable {
    let id = UUID()
    let imageName: String
    let title: String
    let price: String
    let rating: Double
    let isGuestFavorite: Bool
}

// 主畫面
struct ContentView: View {
    // 首爾資料
    let seoulListings = [
        ContentListing(imageName: "seoul_listing_1", title: "位於首爾的房源", price: "$8,741 TWD / 2晚", rating: 5.00, isGuestFavorite: false),
        ContentListing(imageName: "seoul_listing_2", title: "位於乙支路洞的待客小屋", price: "$2,373 TWD / 2晚", rating: 4.95, isGuestFavorite: true),
        ContentListing(imageName: "seoul_listing_3", title: "永登浦的房間", price: "$2,540 TWD / 2晚", rating: 4.9,
            isGuestFavorite: true)
    ]
    
    // 東京資料
    let tokyoListings = [
        ContentListing(imageName: "tokyo_listing_1", title: "位於東京都的公寓", price: "$6,115 TWD / 2晚", rating: 4.98, isGuestFavorite: true),
        ContentListing(imageName: "tokyo_listing_2", title: "位於Sumida City的公寓", price: "$5,333 TWD / 2晚", rating: 4.95, isGuestFavorite: true),
        ContentListing(imageName: "tokyo_listing_3", title: "位於Taito-ku的飯店房間", price: "$4,170 TWD / 2晚", rating: 4.89, isGuestFavorite: true)
    ]
    
    // 大阪資料
    let osakaListings = [
        ContentListing(imageName: "osaka_listing_1", title: "位於大阪的公寓", price: "$2,372 TWD / 2晚", rating: 4.75, isGuestFavorite: true),
        ContentListing(imageName: "osaka_listing_2", title: "大阪的住宿", price: "$4,709 TWD / 2晚", rating: 4.91, isGuestFavorite: true),
        ContentListing(imageName: "osaka_listing_3", title: "位於大阪的公寓", price: "$3,329 TWD / 2晚", rating: 5.0, isGuestFavorite: true)
    ]

    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 25) {
                    
                    // 1. 頂部狀態列與搜尋列
                    TopSearchBarView()
                        .padding(.top, 50)
                    
                    VStack(spacing: 0) {
                        // 2. 頂部分類
                        TopTabView()
                            .padding(.horizontal)
                            .padding(.bottom, 0)
                        GradientSeparator()
                    }
                    
                    // 3. 首爾房源區塊
                    SectionHeader(title: "首爾的熱門房源")
                    HorizontalListingList(listings: seoulListings)
                    
                    // 4. 東京房源區塊
                    SectionHeader(title: "下個月東京的可訂房源")
                    HorizontalListingList(listings: tokyoListings)
                    
                    // 5. 大阪房源區塊
                    SectionHeader(title: "下個月大阪的可訂房源")
                    HorizontalListingList(listings: osakaListings)
                    
                }
                .padding(.bottom, 80)
            }
            .background(Color.white)
            
            // 5. 底部自定義 TabBar
            CustomTabBarView()
        }
        .edgesIgnoringSafeArea(.top)
    }
}

// 子 View 定義

struct GradientSeparator: View {
    var body: some View {
        Rectangle()
            .fill(
                LinearGradient(
                    gradient: Gradient(colors: [.gray.opacity(0.2), .clear]),
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .frame(height: 10)
    }
}

// 1. 頂部搜尋列
struct TopSearchBarView: View {
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.black)
                .font(.system(size: 16, weight: .bold))
            
            Text("開始搜尋")
                .font(.callout)
                .fontWeight(.bold)
                .foregroundColor(.black)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 55)
        .background(Color.white)
        .cornerRadius(30)
        .shadow(color: Color.black.opacity(0.12), radius: 10, x: 0, y: 3)
        .padding(.horizontal, 20)
    }
}

// 2. 頂部分類
struct TopTabView: View {
    var body: some View {
        HStack {
            Spacer()
            CategoryItem(imageName: "airbnb_home_icon", title: "房源", isSelected: true, hasTag: false)
            Spacer()
            CategoryItem(imageName: "airbnb_experience_icon", title: "體驗", isSelected: false, hasTag: true)
            Spacer()
            CategoryItem(imageName: "airbnb_service_icon", title: "服務", isSelected: false, hasTag: true)
            Spacer()
        }
    }
}

struct CategoryItem: View {
    let imageName: String
    let title: String
    let isSelected: Bool
    let hasTag: Bool
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack(alignment: .topTrailing) {
                if isSelected {
                    Image(systemName: "house.fill")
                        .resizable()
                        .frame(width: 40, height: 40)
                        .foregroundColor(.black)
                } else if hasTag {
                    Image(systemName: title == "體驗" ? "camera.fill" : "bell.fill")
                        .resizable()
                        .frame(width: 40, height: 40)
                        .foregroundColor(.gray.opacity(0.5))
                }

                if hasTag {
                    Text("全新推出")
                        .font(.system(size: 8))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(EdgeInsets(top: 2, leading: 6, bottom: 2, trailing: 6))
                        .background(Color(red: 33/255, green: 115/255, blue: 181/255))
                        .clipShape(Capsule())
                        .offset(x: 30, y: -5)
                }
            }
            .frame(width: 50, height: 40)
            
            Text(title)
                .font(.caption)
                .fontWeight(isSelected ? .bold : .regular)
                .foregroundColor(isSelected ? .black : .gray)
            
            Capsule()
                .frame(width: 25, height: 3)
                .foregroundColor(isSelected ? .black : .clear)
                .padding(.top, 2)
        }
    }
}

// 3. 區塊標題
struct SectionHeader: View {
    let title: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.title3)
                .fontWeight(.bold)
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.black)
                .font(.system(size: 14, weight: .semibold))
                .padding(8)
                .overlay(
                    Circle().stroke(Color.gray.opacity(0.3), lineWidth: 1)
                )
        }
        .padding(.horizontal)
    }
}

// 4. 房源水平列表與卡片
struct HorizontalListingList: View {
    let listings: [ContentListing]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(listings) { listing in
                    HorizontalListingCard(listing: listing)
                }
            }
            .padding(.horizontal)
        }
    }
}

struct HorizontalListingCard: View {
    let listing: ContentListing
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ZStack(alignment: .topLeading) {
                
                Image(listing.imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 170, height: 170)
                    .foregroundColor(.gray.opacity(0.3))
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .shadow(color: Color.black.opacity(0.08), radius: 5, x: 0, y: 2)

                if listing.isGuestFavorite {
                    Text("旅客精選")
                        .font(.caption2)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .padding(.vertical, 5)
                        .padding(.horizontal, 8)
                        .background(Color.white)
                        .clipShape(Capsule())
                        .shadow(color: .black.opacity(0.1), radius: 3)
                        .offset(x: 10, y: 10)
                }
                
                HStack {
                    Spacer()
                    ZStack {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.black.opacity(0.4))
                        
                        Image(systemName: "heart")
                            .foregroundColor(.white)
                    }
                    .font(.title3)
                    .padding(12)
                }
                .frame(width: 170, height: 170, alignment: .topTrailing)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(listing.title)
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                    .lineLimit(1)
                
                HStack(spacing: 4) {
                    Text(listing.price)
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.black)
                    
                    Text("·")
                        .font(.caption)
                        .foregroundColor(.black)
                    
                    Image(systemName: "star.fill")
                        .font(.system(size: 8))
                        .foregroundColor(.black)
                    
                    Text(String(format: "%.2f", listing.rating))
                        .font(.caption)
                        .foregroundColor(.black)
                }
            }
            .padding(.trailing, 5)
        }
        .frame(width: 170)
    }
}

// 5. 底部自定義 TabBar
struct CustomTabBarView: View {
    var body: some View {
        VStack(spacing: 0) {
            Divider()
            HStack(spacing: 0) {
                CustomTabItem(iconName: "magnifyingglass", title: "探索", isSelected: true, hasNotification: false)
                CustomTabItem(iconName: "heart", title: "心願單", isSelected: false, hasNotification: false)
                CustomTabItem(iconName: "suitcase.fill", title: "旅程", isSelected: false, hasNotification: false)
                CustomTabItem(iconName: "bubble.left", title: "訊息", isSelected: false, hasNotification: true)
                CustomTabItem(iconName: "person.crop.circle", title: "個人簡介", isSelected: false, hasNotification: false)
            }
            .frame(height: 80)
            .background(Color.white)
        }
    }
}

struct CustomTabItem: View {
    let iconName: String
    let title: String
    let isSelected: Bool
    let hasNotification: Bool
    
    private let selectedColor = Color(red: 228/255, green: 29/255, blue: 86/255)
    
    var body: some View {
        VStack(spacing: 6) {
            ZStack(alignment: .topTrailing) {
                Image(systemName: iconName)
                    .font(.system(size: 24))
                    .foregroundColor(isSelected ? selectedColor : .gray)
                
                if hasNotification {
                    Circle()
                        .frame(width: 10, height: 10)
                        .foregroundColor(.red)
                        .offset(x: 5, y: -5)
                        .overlay(Circle().stroke(Color.white, lineWidth: 1.5))
                }
            }
            Text(title)
                .font(.system(size: 12))
                .fontWeight(isSelected ? .bold : .medium)
                .foregroundColor(isSelected ? .red : .gray)
        }
        .frame(maxWidth: .infinity)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
