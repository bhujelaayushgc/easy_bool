# frozen_string_literal: true

RSpec.describe EasyBool do
  it "has a version number" do
    expect(EasyBool::VERSION).not_to be nil
  end

  describe ".cast" do
    it "casts truthy values" do
      expect(described_class.cast(true)).to eq(true)
      expect(described_class.cast(1)).to eq(true)
      expect(described_class.cast("1")).to eq(true)
      expect(described_class.cast("true")).to eq(true)
      expect(described_class.cast("t")).to eq(true)
      expect(described_class.cast("yes")).to eq(true)
      expect(described_class.cast("y")).to eq(true)
      expect(described_class.cast("on")).to eq(true)
    end

    it "casts falsy values" do
      expect(described_class.cast(false)).to eq(false)
      expect(described_class.cast(0)).to eq(false)
      expect(described_class.cast("0")).to eq(false)
      expect(described_class.cast("false")).to eq(false)
      expect(described_class.cast("f")).to eq(false)
      expect(described_class.cast("no")).to eq(false)
      expect(described_class.cast("n")).to eq(false)
      expect(described_class.cast("off")).to eq(false)
    end

    it "strips and downcases strings" do
      expect(described_class.cast("  TRUE  ")).to eq(true)
      expect(described_class.cast("  FALSE  ")).to eq(false)
      expect(described_class.cast("  True  ")).to eq(true)
      expect(described_class.cast("  False  ")).to eq(false)
      expect(described_class.cast("  Yes  ")).to eq(true)
      expect(described_class.cast("  No  ")).to eq(false)

    end

    it "returns default for nil values" do
      expect(described_class.cast(nil)).to eq(false)
      expect(described_class.cast(nil, default: true)).to eq(true)
    end

    it "returns default for unknown values" do
      expect(described_class.cast("maybe")).to eq(false)
      expect(described_class.cast("maybe", default: true)).to eq(true)
    end
  end

  describe ".true?" do
    it "returns true for truthy values" do
      expect(described_class.true?("true")).to eq(true)
      expect(described_class.true?("yes")).to eq(true)
    end

    it "returns false for falsy values" do
      expect(described_class.true?("false")).to eq(false)
      expect(described_class.true?("no")).to eq(false)
    end
  end
end
