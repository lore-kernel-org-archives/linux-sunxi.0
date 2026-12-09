Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844885;
	b=SLEAIwoP0VAA1Ej9wkEegPiE211E4sV33praA8u8LbpT80VxwuaNuaxbQJRedM/j28zX
	 8fnUt5UYbflBYloKJvbn/cxG7NevYSJBRUU6xOuYBZlBEW37XZQ4y4bUibOm5wh8P/gfB
	 ty+KRqpTKORBvgwNE5xZtkVbudnz0SiWwHfeXjHq+gOQ//nbT7SU7KO9zTiK1sOZvVb4I
	 FF9sjmwHg97DT+jwDuxP9ZKa+zExZGSKmzx4pV2g2MgefTesokS1tdSU9RgA3ft7OPQ5I
	 2uocsJv8rQzkPY2ntI5Jk9QKfjVzjyMgnr7rTXfOnC3aXy7YCH7VdE9awww3s1t9dKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844885;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0VJ2f/JTmtp+wo8rRwQZMx/9TSZXeX1Jdv3rWlU80Gk=;
	b=4I/YFX72DIumdMznj9bpfqY+wYelJdxItRAh+PAf/2/VynyxADKHN1bVTLBkMT2EJExE
	 K5uT8NN7ryF82o/ABGniVyMqNoGfazzt2qgwtTN76dEcCGVT1MX2pAu26uGc64dwvIXIN
	 u4L26ew94uP4i99It586oPgfW7btUXG0F3THLMQBi75bV5A96r0zFMr7nJ2k6Mkft4QPw
	 /26jpYgn14KktX3HX6oKEqvj2NDtQylmTJNp+X9Nzk0VqP/eVmcjZrs4uoXUWZ4gGfpvl
	 gva0pJfNV2KpulMrSOrx2lHEUI2HspFh/tFeJK/CsdKXF9yLoo1XziQNVthF6E+3aNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dv6dpdx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E1860A3809;
	Wed,  9 Dec 2026 19:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dv6dpdx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2EC1F00A14;
	Wed,  9 Dec 2026 19:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844884;
	bh=0VJ2f/JTmtp+wo8rRwQZMx/9TSZXeX1Jdv3rWlU80Gk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dv6dpdx0su6rZif3rFqABsfNErYNkZSHe7++TIeNfG8yKNGfuWJbiF+/Zke4mcCak
	 o3gvaamofc09xxhX3WR+qd1bsl5r4EqUMeHWbcQh7yGaZLpArloQSkmoZFTvm9C1Yd
	 rJ9yx/aX878Rj6rUKk0DfFfMtJCj1bkXAMqWeFVffTqkRA2iGtQa1YmvlwcosPW6tM
	 Rd0uvpTqdAXcJX+h2IMpGFEwMf8RDh3UWaENWCFrynFETPjNllJHpTGrnlbZtjy3IA
	 M8cqZjJwzvyhGrx4AD5qXlqxS0iPAIbyGa+doiG9JQMYZH36bktvrU1QZDdVLPK/Cu
	 5O3AqiZ3Oec4w==
From: Mark Brown <broonie@kernel.org>
To: Andre Przywara <andre.przywara@arm.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Hans de Goede <hansg@kernel.org>, 
 Jerome Brunet <jbrunet@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 mfd@lists.linux.dev, linux-sunxi@lists.linux.dev, 
 Sashiko <sashiko-bot@kernel.org>, Conor Dooley <conor.dooley@microchip.com>
In-Reply-To: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
References: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
Subject: Re: (subset) [PATCH v9 0/5] regulator: Add X-Powers AXP318W PMIC
 support
Message-Id: <179683598611.65207.14430309972182087223.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:06:26 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1485; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Gj2aFTJkNPp3JA3QVHHZu5iGRWhi7gM+f2/ogDt8nvw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIl1/ovuzzrqobj92ec/Mbvi3uPxz5x7YvaOeve9YKzJ
 ydHr/So6ihlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEwtsZ/hn/OHRQKr+o5f8R
 pvs38vKYA9fNuOLacrev6XZLV9xqlm0Mf0WnX9+jfoHNcs3H2/M2HD2icHFzwjOJ27mbsjeFdS3
 qN2QDAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 27 Nov 2026 11:37:34 +0100, Jerome Brunet wrote:
> regulator: Add X-Powers AXP318W PMIC support
> 
> This patch series adds support for the X-Powers AXP318W PMIC, which is
> used recently on new boards with Allwinner SoCs (the A733).
> 
> The PMIC features 9 DCDC buck converters and 28 LDOs, plus the usual ADC,
> interrupts, and power key components.
> A datasheet can be found linked in this Wiki table:
> https://linux-sunxi.org/AXP_PMICs
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[5/5] regulator: axp20x: add support for the AXP318W
      https://git.kernel.org/broonie/regulator/c/d0ba303a2bb4

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

