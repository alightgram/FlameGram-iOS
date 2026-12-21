extension String {
    var flameGramInviteLabel: String {
        var label = self[...]
        for scheme in ["https://", "http://"] where label.prefix(scheme.count).lowercased() == scheme {
            label = label.dropFirst(scheme.count)
            break
        }
        for domain in ["t.me/", "telegram.me/", "telegram.dog/"] where label.prefix(domain.count).lowercased() == domain {
            return "f.cc/" + String(label.dropFirst(domain.count))
        }
        return String(label)
    }
}
