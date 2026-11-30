@main
struct PropRunner_word_trie_prefix_count_sw_d63 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let trie = WordTrie()
        trie.insert("apple")
        trie.insert("app")
        trie.insert("apple")
        trie.insert("ape")
        assert(trie.count(of: "missing") == 0)
        assert(trie.words(withPrefix: "zzz") == 0)
        assert(trie.words(withPrefix: "a") == 4)
        let emptyTrie = WordTrie()
        emptyTrie.insert("")
        assert(emptyTrie.count(of: "") == 1)
        assert(emptyTrie.words(withPrefix: "") == 1)
        print("word_trie_prefix_count_sw_d63 prop ok")
    }
}
