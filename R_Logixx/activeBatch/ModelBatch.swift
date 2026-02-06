//
//  ModelBatch.swift
//  studentDashBoard
//
//  Created by Parwej on 03/02/26.
//

import Foundation


enum BatchStatus {
    case active
    case completed
}

struct Batch {
    let title: String
    let subtitle: String
    let students: String
    let status: BatchStatus
}
