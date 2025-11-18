//
//  ContentView.swift
//  ChartDemo
//
//  Created by Avyan Mehra on 18/11/25.
//

import SwiftUI
import Charts

enum level: String, CaseIterable {
    case Sec1 = "Sec 1"
    case Sec2 = "Sec 2"
    case Sec3 = "Sec 3"
    case Sec4 = "Sec 4"
    
}

struct Data: Identifiable {
    var id = UUID()
    var time: Double
    var num: Double
    var lvl: level
}

struct ContentView: View {
    @State var dataSet: [Data] = [
        Data(time: 1, num: 10, lvl: .Sec1),
        Data(time: 2, num: 14, lvl: .Sec1),
        Data(time: 3, num: 9,  lvl: .Sec1),
        
        Data(time: 1, num: 7,  lvl: .Sec2),
        Data(time: 2, num: 12, lvl: .Sec2),
        Data(time: 3, num: 15, lvl: .Sec2),
        
        Data(time: 1, num: 5,  lvl: .Sec3),
        Data(time: 2, num: 8,  lvl: .Sec3),
        Data(time: 3, num: 11, lvl: .Sec3),
        
        Data(time: 1, num: 9,  lvl: .Sec4),
        Data(time: 2, num: 6,  lvl: .Sec4),
        Data(time: 3, num: 13, lvl: .Sec4)
    ]

    @State var selectedLevels: [level] = []
    
    func getCol(data: Data) -> Color {
        if data.lvl == level.Sec1 {
            return .blue
        } else if data.lvl == level.Sec2 {
            return .green 
        } else if data.lvl == level.Sec3 {
            return .yellow
        } else {
            return .brown
        }
    }
    
    var body: some View {
        VStack {
            HStack {
                ForEach(level.allCases, id: \.self) { val in
                    Button {
                        if selectedLevels.contains(val) {
                            selectedLevels.removeAll(where: {$0 == val})
                        } else {
                            selectedLevels.append(val)
                        }
                    } label: {
                        Text(val.rawValue)
                            
                    }
                    .buttonStyle(.glassProminent)
                    .foregroundStyle(selectedLevels.contains(val) ? .blue : .black)
                }
            }
            
            Chart {
                ForEach(dataSet) { data in
                    if selectedLevels.contains(data.lvl) {
                        BarMark(
                            x: .value("Time", String(Int(data.time))),
                            y: .value("Value", data.num),
                            width: MarkDimension(integerLiteral: (60 / selectedLevels.count))
                        )
                        .position(by: .value("Level", data.lvl.rawValue))
                        .foregroundStyle(getCol(data: data))
                    }
                }
            }
            .chartLegend(.visible)


        }
        .padding()
    }
}

