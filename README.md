# 🎨 ArtExplorer

**Course:** MWD3A – iOS Development
**Assignment:** Assignment 5 – API Navigation App
**Author:** Wubit
**Platform:** iOS 17+ (SwiftUI)
**Language:** Swift
**IDE:** Xcode 16+

# 📖 Project Overview

ArtExplorer is an iOS application that allows users to search and explore artwork information using the Art Institute of Chicago API.

The application demonstrates modern SwiftUI development practices including API integration, asynchronous networking, JSON decoding, MVVM architecture, navigation, and dynamic data presentation.

Users can search for artworks by artist name, artwork title, or keyword and view detailed information about each artwork including:

* Artwork Title
* Artist Information
* Artwork Date
* Medium
* Department
* Artwork Identifier

# ✨ Features

### Artwork Search

Users can search the Art Institute of Chicago collection using keywords such as

* Picasso
* Monet
* Van Gogh
* Rembrandt

### API Integration

The application retrieves live artwork information using

* URLSession
* Async/Await
* JSON Decoding
* Codable Models

### Artwork Details

Selecting an artwork displays

* Title
* Artist
* Date
* Medium
* Department
* Artwork ID

# Navigation

SwiftUI NavigationStack is used to provide a seamless navigation experience between screens.

# Error Handling

The application includes:

* Search validation
* Loading indicators
* Error messaging
* Empty state handling



#  Technical Architecture

The application follows the MVVM (Model-View-ViewModel) architecture pattern.

```text
ArtExplorer
│
├── Models
│   └── Artwork.swift
│
├── Services
│   └── MuseumAPIService.swift
│
├── ViewModels
│   └── ArtworkViewModel.swift
│
├── Views
│   ├── ContentView.swift
│   ├── ArtworkRowView.swift
│   └── ArtworkDetailView.swift
│
├── Assets.xcassets
│
└── ArtExplorerApp.swift


#  Technologies Used

* Swift 5
* SwiftUI
* MVVM Architecture
* URLSession
* Async/Await
* JSON Decoding
* Codable
* NavigationStack
* Xcode 16

---

#  API Used

Art Institute of Chicago API

API Documentation:

https://api.artic.edu/docs/

The API provides access to artwork collections, artist information, dates, departments, and other museum-related metadata.

# Screenshots

# 📸 Screenshots

## Home Screen

![Home Screen](screenshots/home.png)

Main application screen with artwork search functionality.

---

## Search Results

![Search Results](screenshots/search.png)

Displays artwork search results retrieved from the Art Institute of Chicago API.

---

## Artwork Details

![Artwork Details](screenshots/detaile.png)

Displays detailed artwork information including artist, date, medium, department, and artwork ID.

Shows detailed information for a selected artwork including artist, date, medium, department, and artwork identifier.

# 📚 Learning Outcomes

Through this assignment I gained experience with:

* Consuming REST APIs in SwiftUI
* Using URLSession with Async/Await
* Decoding JSON using Codable
* Implementing MVVM architecture
* Creating reusable SwiftUI views
* Managing application state using ObservableObject
* Building navigation-based applications


# Future Enhancements

Potential future improvements include:

* Artwork image support
* Favorites functionality
* Advanced filtering
* Pagination
* Offline caching
* Search history
* Dark mode support


#  Author

Wubit

MWD3A – iOS Development

2026
