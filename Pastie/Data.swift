//
//  Data.swift
//  Pastie
//
//  Created by erin on 23/04/26.
//

import Foundation

// Test Commit

struct Brand: Identifiable {
    let id: UUID = UUID()
    var name : String
    var image : String
}

struct Pasta: Identifiable {
    let id: UUID = UUID()
    var name: String
    var image: String
    var duration: Int
    var brandName: String
}

let allBrands: [Brand] = [
    Brand(name: "La Fonte",   image: "LaFonte"),
    Brand(name: "Barilla",    image: "Barilla"),
    Brand(name: "Agnesi",     image: "Agnesi"),
    Brand(name: "De Cecco",   image: "DeCecco"),
    Brand(name: "Borges",     image: "Borges"),
    Brand(name: "Balducci",   image: "Balducci"),
    Brand(name: "San Remo",   image: "SanRemo"),
    Brand(name: "Biondi",     image: "Biondi")
]

let allPastas: [Pasta] = [
    Pasta(name: "Cocciolini",     image: "cocciolini",    duration: 5, brandName: "La Fonte"),
    Pasta(name: "Elbow Macaroni", image: "elbowmacaroni", duration: 4, brandName: "La Fonte"),
    Pasta(name: "Fettuccine",     image: "fettuccine",    duration: 60,   brandName: "La Fonte"),
    Pasta(name: "Fusilli",        image: "fusilli",       duration: 600, brandName: "La Fonte"),
    Pasta(name: "Penne Rigate",   image: "pennerigate",   duration: 660, brandName: "La Fonte"),
    Pasta(name: "Spaghetti",      image: "spaghetti",     duration: 600,   brandName: "La Fonte"),
    
    Pasta(name: "Elbow Macaroni", image: "elbowmacaroni", duration: 450, brandName: "Barilla"),
    Pasta(name: "Farfalle",       image: "farfalle",      duration: 660, brandName: "Barilla"),
    Pasta(name: "Fettuccine",     image: "fettuccine",    duration: 750, brandName: "Barilla"),
    Pasta(name: "Fusilli",        image: "fusilli",       duration: 660, brandName: "Barilla"),
    Pasta(name: "Linguine",       image: "linguine",      duration: 600, brandName: "Barilla"),
    Pasta(name: "Penne Rigate",   image: "pennerigate",   duration: 660, brandName: "Barilla"),
    Pasta(name: "Rigatoni",       image: "rigatoni",      duration: 750, brandName: "Barilla"),
    Pasta(name: "Spaghetti",      image: "spaghetti",     duration: 600, brandName: "Barilla"),
    
    Pasta(name: "Farfalle",       image: "farfalle",      duration: 660, brandName: "Agnesi"),
    Pasta(name: "Fettuccine",     image: "fettuccine",    duration: 630, brandName: "Agnesi"),
    Pasta(name: "Fusilli",        image: "fusilli",       duration: 630, brandName: "Agnesi"),
    Pasta(name: "Linguine",       image: "linguine",      duration: 570, brandName: "Agnesi"),
    Pasta(name: "Penne Rigate",   image: "pennerigate",   duration: 690, brandName: "Agnesi"),
    Pasta(name: "Rigatoni",       image: "rigatoni",      duration: 750, brandName: "Agnesi"),
    Pasta(name: "Spaghetti",      image: "spaghetti",     duration: 480, brandName: "Agnesi"),
    
    Pasta(name: "Elbow Macaroni", image: "elbowmacaroni", duration: 480, brandName: "De Cecco"),
    Pasta(name: "Fettuccine",     image: "fettuccine",    duration: 600, brandName: "De Cecco"),
    Pasta(name: "Fusilli",        image: "fusilli",       duration: 600, brandName: "De Cecco"),
    Pasta(name: "Linguine",       image: "linguine",      duration: 540, brandName: "De Cecco"),
    Pasta(name: "Penne Rigate",   image: "pennerigate",   duration: 660, brandName: "De Cecco"),
    Pasta(name: "Rigatoni",       image: "rigatoni",      duration: 660, brandName: "De Cecco"),
    Pasta(name: "Spaghetti",      image: "spaghetti",     duration: 540, brandName: "De Cecco"),
    
    Pasta(name: "Farfalle",       image: "farfalle",      duration: 660, brandName: "Borges"),
    Pasta(name: "Fusilli",        image: "fusilli",       duration: 660, brandName: "Borges"),
    Pasta(name: "Penne Rigate",   image: "pennerigate",   duration: 660, brandName: "Borges"),
    Pasta(name: "Spaghetti",      image: "spaghetti",     duration: 600, brandName: "Borges"),
    
    Pasta(name: "Fettuccine",     image: "fettuccine",    duration: 720, brandName: "Balducci"),
    Pasta(name: "Fusilli",        image: "fusilli",       duration: 660, brandName: "Balducci"),
    Pasta(name: "Penne Rigate",   image: "pennerigate",   duration: 720, brandName: "Balducci"),
    Pasta(name: "Spaghetti",      image: "spaghetti",     duration: 660, brandName: "Balducci"),
    
    Pasta(name: "Elbow Macaroni", image: "elbowmacaroni", duration: 540, brandName: "San Remo"),
    Pasta(name: "Fettuccine",     image: "fettuccine",    duration: 690, brandName: "San Remo"),
    Pasta(name: "Fusilli",        image: "fusilli",       duration: 660, brandName: "San Remo"),
    Pasta(name: "Penne Rigate",   image: "pennerigate",   duration: 690, brandName: "San Remo"),
    Pasta(name: "Rigatoni",       image: "rigatoni",      duration: 780, brandName: "San Remo"),
    Pasta(name: "Spaghetti",      image: "spaghetti",     duration: 660, brandName: "San Remo"),
    
    Pasta(name: "Elbow Macaroni", image: "elbowmacaroni", duration: 480, brandName: "Biondi"),
    Pasta(name: "Penne Rigate",   image: "pennerigate",   duration: 660, brandName: "Biondi"),
    Pasta(name: "Spaghetti",      image: "spaghetti",     duration: 540, brandName: "Biondi"),
]
