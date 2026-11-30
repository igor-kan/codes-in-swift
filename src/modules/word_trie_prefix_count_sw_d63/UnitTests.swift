@main
struct UnitRunner_word_trie_prefix_count_sw_d63 {
    static func main() throws {
        try requireNonEmpty(1)
        let trie = WordTrie()
        trie.insert("apple")
        trie.insert("app")
        trie.insert("apple")
        trie.insert("ape")
        assert(trie.count(of: "apple") == 2)
        assert(trie.count(of: "ap") == 0)
        assert(trie.words(withPrefix: "app") == 3)
        assert(trie.words(withPrefix: "ap") == 4)
        try verifyInvariant(true, "ok")
        print("word_trie_prefix_count_sw_d63 unit ok")
    }
}
