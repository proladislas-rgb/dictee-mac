import AppKit
import SwiftUI

/// Le mouvement de Voxile : les ressorts et les fondus ont un nom, et vivent tous ici. Une vue choisit le nom qui dit ce qu'elle fait,
/// jamais des valeurs à elle (un contrôle de `swift run DicteeControles` refuse tout ressort écrit ailleurs).
/// Ne sont pas ici : les minutages de contenu (barres de son, progression, titre qui défile, fondus enchaînés avec un délai).
enum Mouvement {
    /// L'enfoncement d'un bouton sous le doigt.
    static let enfoncement = Animation.easeOut(duration: 0.08)
    /// Le retour après l'appui, la forme qui gonfle sous le doigt : très court, léger rebond.
    static let presse = Animation.spring(duration: 0.25, bounce: 0.3)
    /// Le fond ou la couleur qui répond au pointeur ou au clavier : sans ressort.
    static let survol = Animation.easeOut(duration: 0.12)
    /// Sélection, tuile, pastille, barre qui grossit : vif, un soupçon de rebond.
    static let reponse = Animation.spring(duration: 0.28, bounce: 0.12)
    /// Une hauteur de carte, une page, une disposition qui change : sans rebond.
    static let deplacement = Animation.spring(duration: 0.32, bounce: 0)
    /// Un contenu qui apparaît ou en remplace un autre.
    static let fondu = Animation.easeOut(duration: 0.2)
    /// La liste qui suit la ligne choisie au clavier.
    static let defilement = Animation.easeOut(duration: 0.12)
    /// Aller à un endroit d'une page, passer du clair au sombre.
    static let glissement = Animation.easeInOut(duration: 0.3)
    /// La carte de prise en main qui change d'étape (et de taille) : plus posée que le reste.
    static let accueil = Animation.spring(duration: 0.5, bounce: 0.15)

    /// L'ouverture et la fermeture de l'encoche et des panneaux (validées par Hugues, 180 à 220 ms).
    static func ouverture(rebond: Double) -> Animation { .spring(duration: GeometrieEncoche.dureeMouvement, bounce: rebond) }

    /// « Réduire les animations », réglage d'accessibilité du Mac.
    static var reduireSysteme: Bool { NSWorkspace.shared.accessibilityDisplayShouldReduceMotion }

    /// `animation`, ou rien quand « Réduire les animations » est actif ou que la vue est figée (rendus). `reduire` : la valeur que la vue
    /// connaît déjà (moteur, environnement) ; sinon celle du système.
    static func si(_ animation: Animation, reduire: Bool? = nil, statique: Bool = false) -> Animation? {
        (reduire ?? reduireSysteme) || statique ? nil : animation
    }
}
