import Foundation

// Le mouvement reste cohérent : un ressort s'écrit dans `Sources/Dictee/Mouvement.swift`, nulle part ailleurs.
func controlesMouvement() {
    groupe("Mouvement")
    // Exceptions : « Fichier.swift » → pourquoi il a le droit d'écrire son propre ressort. Aucune aujourd'hui, à garder courte.
    // (Les `SpringKeyframe` des rebonds en images clés ne sont pas visés : c'est une chorégraphie, pas un ressort d'interface.)
    let exceptions: [String: String] = [:]
    let motif = #"\.(spring|interpolatingSpring|interactiveSpring|snappy|bouncy|smooth)\b\s*(\(|\)|,|:)"#
    let dossier = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().appendingPathComponent("Dictee")
    let fichiers = ((try? FileManager.default.contentsOfDirectory(atPath: dossier.path)) ?? []).filter { $0.hasSuffix(".swift") }.sorted()
    verifier(fichiers.contains("Mouvement.swift") && fichiers.count > 100, "les sources de l'app sont bien lues")
    var fautes: [String] = []
    for f in fichiers where f != "Mouvement.swift" && exceptions[f] == nil {
        let texte = (try? String(contentsOf: dossier.appendingPathComponent(f), encoding: .utf8)) ?? ""
        for (i, ligne) in texte.components(separatedBy: "\n").enumerated() {
            let code = ligne.components(separatedBy: "//")[0]
            if code.range(of: motif, options: .regularExpression) != nil { fautes.append("\(f):\(i + 1)") }
        }
    }
    verifier(fautes.isEmpty, "aucun ressort écrit à la main hors de Mouvement.swift \(fautes.joined(separator: " "))")
}
