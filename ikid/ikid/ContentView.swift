//
//  ContentView.swift
//  ikid
//
//  Created by Hrudhai Umas on 2/4/26.
//

import SwiftUI

// MARK: - Models

enum JokeCategory: String, CaseIterable, Identifiable
{
    case good = "Good"
    case pun = "Pun"
    case dad = "Dad"
    case knockKnock = "Knock Knock"

    var id: String
    {
        return self.rawValue
    }

    var systemImageName: String
    {
        if self == .good
        {
            return "face.smiling"
        }
        if self == .pun
        {
            return "text.bubble"
        }
        if self == .dad
        {
            return "mustache"
        }
        return "door.left.hand.open"
    }

    var backgroundColor: Color
    {
        if self == .good
        {
            return Color.green.opacity(0.18)
        }
        if self == .pun
        {
            return Color.blue.opacity(0.18)
        }
        if self == .dad
        {
            return Color.orange.opacity(0.18)
        }
        return Color.purple.opacity(0.18)
    }

    var cardColor: Color
    {
        if self == .good
        {
            return Color.green.opacity(0.08)
        }
        if self == .pun
        {
            return Color.blue.opacity(0.08)
        }
        if self == .dad
        {
            return Color.orange.opacity(0.08)
        }
        return Color.purple.opacity(0.08)
    }
}

enum JokePage
{
    case text(String)
}

struct Joke: Identifiable
{
    let id = UUID()
    let pages: [JokePage]
}

// MARK: - Data with all the jokes

struct JokeBank
{
    static func jokes(for category: JokeCategory) -> [Joke]
    {
        if category == .good
        {
            return [
                Joke(pages: [
                    .text("Why don’t skeletons fight each other?"),
                    .text("They don’t have the guts.")
                ]),
                Joke(pages: [
                    .text("What do you call a bear with no teeth?"),
                    .text("A gummy bear.")
                ]),
                Joke(pages: [
                    .text("Why did the banana go to the doctor?"),
                    .text("It wasn’t peeling well.")
                ])
            ]
        }

        if category == .pun
        {
            return [
                Joke(pages: [
                    .text("What do you call cheese that isn’t yours?"),
                    .text("Nacho cheese.")
                ]),
                Joke(pages: [
                    .text("Why did the man bring a ladder to the bar?"),
                    .text("He heard the drinks were on the house.")
                ]),
                Joke(pages: [
                    .text("Why did the math book look worried?"),
                    .text("It had too many problems.")
                ])
            ]
        }

        if category == .dad
        {
            return [
                Joke(pages: [
                    .text("Why can’t you hear a pterodactyl go to the bathroom?"),
                    .text("Because the P is silent.")
                ]),
                Joke(pages: [
                    .text("I told my wife she should embrace her mistakes."),
                    .text("She hugged me.")
                ]),
                Joke(pages: [
                    .text("Why did the scarecrow get promoted?"),
                    .text("Because he was outstanding in his field.")
                ])
            ]
        }

        return [
            Joke(pages: [
                .text("Knock knock."),
                .text("Who’s there?"),
                .text("Opportunity."),
                .text("Opportunity who? That’s it — you missed it.")
            ]),
            Joke(pages: [
                .text("Knock knock."),
                .text("Who’s there?"),
                .text("A mirror."),
                .text("A mirror who? You already know.")
            ])
        ]
    }
}

// MARK: - Views

struct ContentView: View
{
    var body: some View
    {
        TabView
        {
            HomeView()
                .tabItem
                {
                    Label("Home", systemImage: "house")
                }

            ForEach(JokeCategory.allCases)
            { category in
                JokeCategoryView(category: category)
                    .tabItem
                    {
                        Label(category.rawValue, systemImage: category.systemImageName)
                    }
            }
        }
    }
}

struct HomeView: View
{
    var body: some View
    {
        ZStack
        {
            LinearGradient(
                colors: [Color.gray.opacity(0.18), Color.gray.opacity(0.06)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 16)
            {
                Spacer()

                Text("iKid")
                    .font(.system(size: 44, weight: .bold))
                    .multilineTextAlignment(.center)

                Text("Pick a tab for a random joke.\nTap Next to flip.\nTap Next Joke to move on.")
                    .font(.system(size: 18, weight: .semibold))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

struct JokeCategoryView: View
{
    let category: JokeCategory
    private let jokes: [Joke]

    @State private var jokeIndex: Int = 0
    @State private var pageIndex: Int = 0

    init(category: JokeCategory)
    {
        self.category = category
        self.jokes = JokeBank.jokes(for: category)
    }

    var body: some View
    {
        ZStack(alignment: .bottomTrailing)
        {
            category.backgroundColor
                .ignoresSafeArea()

            VStack
            {
                Spacer()

                VStack(spacing: 12)
                {
                    Text(category.rawValue)
                        .font(.system(size: 16, weight: .bold))
                        .opacity(0.7)

                    currentPageView
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 16)
                }
                .padding(20)
                .background(category.cardColor)
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(Color.black.opacity(0.08), lineWidth: 1)
                )
                .cornerRadius(18)
                .shadow(radius: 8)
                .padding(.horizontal, 22)

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            Button(action: nextTapped)
            {
                Text(nextButtonText())
                    .font(.headline)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.black.opacity(0.08))
                    .cornerRadius(12)
            }
            .padding(.trailing, 16)
            .padding(.bottom, 16)
        }
    }

    @ViewBuilder
    private var currentPageView: some View
    {
        if jokes.isEmpty
        {
            Text("No jokes found.")
                .font(.system(size: 24, weight: .semibold))
        }
        else
        {
            let joke = jokes[jokeIndex]
            let page = joke.pages[pageIndex]

            switch page
            {
            case .text(let string):
                Text(string)
                    .font(.system(size: 28, weight: .semibold))
                    .minimumScaleFactor(0.5)
                    .lineLimit(nil)
            }
        }
    }

    private func nextButtonText() -> String
    {
        if jokes.isEmpty
        {
            return "Next"
        }

        let joke = jokes[jokeIndex]
        if pageIndex < (joke.pages.count - 1)
        {
            return "Next"
        }

        return "Next Joke"
    }

    private func nextTapped()
    {
        if jokes.isEmpty
        {
            return
        }

        let joke = jokes[jokeIndex]

        if pageIndex < (joke.pages.count - 1)
        {
            pageIndex += 1
            return
        }

        jokeIndex += 1
        if jokeIndex >= jokes.count
        {
            jokeIndex = 0
        }
        pageIndex = 0
    }
}

#Preview
{
    ContentView()
}
