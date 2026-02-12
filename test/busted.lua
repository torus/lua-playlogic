describe("Busted", function()
    it("compares tables", function()
        assert.same(
          {a = "hoge", b = "fuga"},
          {a = "hoge", b = "fuga"})
    end)
end)
