//
//  SearchViewModel.swift
//  EmpyrealTest
//
//  Created by Tejash Barbhaya on 21/11/25.
//

import SwiftUI
import Combine

class SearchViewModel: ObservableObject {
    @Published var query: String = ""
    @Published var debouncedQuery: String = ""
    
    private var cancellables = Set<AnyCancellable>()
    
    init(debounceTime: TimeInterval = 0.5) {
        $query
            .removeDuplicates()
            .debounce(for: .seconds(debounceTime), scheduler: RunLoop.main)
            .sink { [weak self] value in
                self?.debouncedQuery = value
            }
            .store(in: &cancellables)
    }
}
