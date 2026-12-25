class Skillsaw < Formula
  include Language::Python::Virtualenv

  desc "Linter for agent skills, plugins, and AI coding assistant context"
  homepage "https://github.com/stbenjam/skillsaw"
  url "https://files.pythonhosted.org/packages/a0/87/901ae47202be1bad3bd1e88445e877c95a770cb1979f334262322d5b6fee/skillsaw-0.25.0.tar.gz"
  sha256 "b0cded7973673497b37f66c50461cc1601b8f4d149688c7495a8f527205ef748"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/stbenjam/homebrew-tap/releases/download/skillsaw-0.25.0"
    sha256 cellar: :any, arm64_sequoia: "51d5ec3e1f721a8d8370584cb57712484d979f83648946a709b1c7bbeb710cb3"
    sha256 cellar: :any, x86_64_linux:  "e4f4d3b85e334d0a04f5399e83d5d1889cdbf5ba7713c7be5de4a57927281bff"
  end

  depends_on "rust" => :build
  depends_on "libyaml"
  depends_on "python@3.14"

  resource "attrs" do
    url "https://files.pythonhosted.org/packages/9a/8e/82a0fe20a541c03148528be8cac2408564a6c9a0cc7e9171802bc1d26985/attrs-26.1.0.tar.gz"
    sha256 "d03ceb89cb322a8fd706d4fb91940737b6642aa36998fe130a9bc96c985eff32"
  end

  resource "bracex" do
    url "https://files.pythonhosted.org/packages/e5/26/46723beea0b22496e0f7aa45652d931ee6fcbe4b50b48b9ce5a5eeb30914/bracex-3.4.tar.gz"
    sha256 "97b698bd66691da354db9b8886070376ca7d42b104de2b520c67d251eeffbff8"
  end

  resource "json5" do
    url "https://files.pythonhosted.org/packages/16/1f/58a4d7ee466f81bc3c7337036380fc6d49de3afb7855d74f8121b1e89b32/json5-0.17.3.tar.gz"
    sha256 "8d0278ad34ebaa9c3af76d9519274811830224a2d1cd5af156dbd067f461b8a4"
  end

  resource "jsonschema" do
    url "https://files.pythonhosted.org/packages/b3/fc/e067678238fa451312d4c62bf6e6cf5ec56375422aee02f9cb5f909b3047/jsonschema-4.26.0.tar.gz"
    sha256 "0c26707e2efad8aa1bfc5b7ce170f3fccc2e4918ff85989ba9ffa9facb2be326"
  end

  resource "jsonschema-specifications" do
    url "https://files.pythonhosted.org/packages/19/74/a633ee74eb36c44aa6d1095e7cc5569bebf04342ee146178e2d36600708b/jsonschema_specifications-2025.9.1.tar.gz"
    sha256 "b540987f239e745613c7a9176f3edb72b832a4ac465cf02712288397832b5e8d"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/d6/42/7307c420a8571c10f5a10ecc9f5cccbb433093f4ba69e03f32efb09e05e6/markdown_it_py-4.4.0.tar.gz"
    sha256 "fd3818d620986c906b06e15cd8d2013a55fe58c948ce1fe6f2ebf926145a0503"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
  end

  resource "pathspec" do
    url "https://files.pythonhosted.org/packages/5a/82/42f767fc1c1143d6fd36efb827202a2d997a375e160a71eb2888a925aac1/pathspec-1.1.1.tar.gz"
    sha256 "17db5ecd524104a120e173814c90367a96a98d07c45b2e10c2f3919fff91bf5a"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/e8/84/61687654a726c5a28b92f74c70745ee9bf769167e0222135399fe183abbe/pyyaml-6.0.5.tar.gz"
    sha256 "0a4ff1cc504d5eb9d6b29df2b701379809d9a98a6d30c09a0ae135feb9b3b5f4"
  end

  resource "referencing" do
    url "https://files.pythonhosted.org/packages/22/f5/df4e9027acead3ecc63e50fe1e36aca1523e1719559c499951bb4b53188f/referencing-0.37.0.tar.gz"
    sha256 "44aefc3142c5b842538163acb373e24cce6632bd54bdb01b21ad5863489f50d8"
  end

  resource "rpds-py" do
    url "https://files.pythonhosted.org/packages/42/68/3bd46b8a5e01d3c2ebdf9c5e9497912e3fe0cde02bac21a7130ca866e403/rpds_py-2026.9.1.tar.gz"
    sha256 "4793ef7f78268b124b73fa933440f01d258bbae01de9fa53e9080c9ab0425a12"
  end

  resource "ruamel-yaml" do
    url "https://files.pythonhosted.org/packages/c7/3b/ebda527b56beb90cb7652cb1c7e4f91f48649fbcd8d2eb2fb6e77cd3329b/ruamel_yaml-0.19.1.tar.gz"
    sha256 "53eb66cd27849eff968ebf8f0bf61f46cdac2da1d1f3576dd4ccee9b25c31993"
  end

  resource "wcmatch" do
    url "https://files.pythonhosted.org/packages/73/4d/175fe4afa45e3dbdfdb7fb261f46b8061233e11f0251c09a3d08f14a0cf2/wcmatch-13.0.2.tar.gz"
    sha256 "d11f6f1990fdd1e789228af4149ad7967ba9cd8a1c94a2aba9fa7d68afdb12c2"
  end

  def install
    virtualenv_install_with_resources
    # Deprecated alias for the old project name; new installs get only skillsaw.
    (bin/"claudelint").unlink
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skillsaw --version")

    (testpath/"skills/hello/SKILL.md").write <<~MARKDOWN
      ---
      name: hello
      description: Greets the user by name. Use when the user asks for a greeting.
      ---

      # Hello

      Greet the user by name and ask how you can help.
    MARKDOWN
    system bin/"skillsaw", "lint", testpath
  end
end
