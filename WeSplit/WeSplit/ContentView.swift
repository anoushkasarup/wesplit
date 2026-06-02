//
//  ContentView.swift
//  WeSplit
//
//  Created by Anoushka Sarup on 5/29/26.
//

import SwiftUI

struct ContentView: View {
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 2
    @State private var tipPercentage = 20

    let tipPercentages = [10, 15, 20, 25, 0]

    @FocusState private var amountIsFocused: Bool

    var totalPerPerson: Double {
        let peopleCount = Double(numberOfPeople+2)
        let tipSelection = Double(tipPercentage)
        let tipValue = checkAmount / 100 * tipSelection
        let grandTotal = checkAmount + tipValue
        let amountPerPerson = grandTotal / peopleCount

        return amountPerPerson
    }

    var grandTotal: Double {
        let tipSelection = Double(tipPercentage)
        let tipValue = checkAmount / 100 * tipSelection
        return checkAmount + tipValue
    }

    var pinkGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 1.0, green: 0.85, blue: 0.93),
                Color(red: 1.0, green: 0.72, blue: 0.85),
                Color(red: 0.98, green: 0.58, blue: 0.78)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    var body: some View {
        NavigationStack{
            ZStack {
                pinkGradient
                    .ignoresSafeArea()

                Form {
                    Section {
                        TextField("Amount", value:$checkAmount, format:.currency(code: Locale.current.currency?.identifier ?? "USD"))
                            .keyboardType(.decimalPad)
                            .focused($amountIsFocused)
                            .font(.system(.body, design: .rounded))
                        Picker("Number of people", selection: $numberOfPeople) {
                            ForEach(2..<100) {
                                Text("\($0) people")
                                    .font(.system(.body, design: .rounded))
                            }
                        }
                        .font(.system(.body, design: .rounded))
                    } header: {
                        Text("\u{1F9FE}How much did it cost?")
                            .font(.system(.subheadline, design: .rounded).weight(.semibold))
                            .foregroundStyle(Color(red: 0.78, green: 0.25, blue: 0.5))
                    }
                    .listRowBackground(Color.white.opacity(0.7))

                    Section {
                        Picker("Tip percentage", selection: $tipPercentage) {
                            ForEach(tipPercentages, id: \.self) {
                                Text($0, format: .percent)
                                    .font(.system(.body, design: .rounded))
                            }
                        }
                        .pickerStyle(.segmented)
                    } header: {
                        Text("\u{1F64F} How much tip do you want to leave?")
                            .font(.system(.subheadline, design: .rounded).weight(.semibold))
                            .foregroundStyle(Color(red: 0.78, green: 0.25, blue: 0.5))
                    }
                    .listRowBackground(Color.white.opacity(0.7))

                    Section {
                        Text(grandTotal, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                            .font(.system(.title2, design: .rounded).weight(.bold))
                            .foregroundStyle(Color(red: 0.78, green: 0.25, blue: 0.5))
                    } header: {
                        Text("\u{1F4B0}Total")
                            .font(.system(.subheadline, design: .rounded).weight(.semibold))
                            .foregroundStyle(Color(red: 0.78, green: 0.25, blue: 0.5))
                    }
                    .listRowBackground(Color.white.opacity(0.7))

                    Section {
                        Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                            .font(.system(.title, design: .rounded).weight(.bold))
                            .foregroundStyle(Color(red: 0.92, green: 0.32, blue: 0.55))
                    } header: {
                        Text("\u{1F64B} Each Person Pays")
                            .font(.system(.subheadline, design: .rounded).weight(.semibold))
                            .foregroundStyle(Color(red: 0.78, green: 0.25, blue: 0.5))
                    }
                    .listRowBackground(Color.white.opacity(0.85))
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("\u{1F4B8} WeSplit")
            .toolbarTitleDisplayMode(.large)
            .toolbar {
                if amountIsFocused {
                    Button("Done") {
                        amountIsFocused = false
                    }
                    .font(.system(.body, design: .rounded).weight(.semibold))
                    .foregroundStyle(Color(red: 0.78, green: 0.25, blue: 0.5))
                }
            }
        }
        .tint(Color(red: 0.92, green: 0.32, blue: 0.55))
    }
}

#Preview {
    ContentView()
}
