Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756223;
	b=UGpHWzUL5YvEUXyGugqo8BiNgXAiXohip8GJNWAexzJHbF+vyz/zqLWGB9AA+Tlppj2s
	 NGVaQ1cjgWpkQU8xB/9MdTzdU4JncjMQ1VOAh+h0L2T8tHNXqQZAyiVDjjOxx7wMsSp+3
	 sHlPIrqga0QG0teUezP/+QJTvCTFYaLuhrnNBz1SdNythCs1pquQAb6Epjjkiz7+p1mRQ
	 A8T03QR4sdiwPT+JFy/Hf1XXCqS4rfEFuYqvoxu2HDpZX+7ejzWs69Ori5PBuMbi467ut
	 GEMYsENtKwO7Q8Rff40cnWbgZElkpLlbHB5R7xaf0jRMFSURmAZzZiV4SeRIOSChSow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756223;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Hj2h6IfYvMuhP5CZUvu6udRkWYceYBUVvWtpqE97aYA=;
	b=HwXqCSTWpwBBtOKLLnYzMw8PRfdqRZKFI0+Qq1ORz0VPrCVIgcsn7MbaULzUfLIrqyqH
	 SS8d/Hvlfi5XnXbyWSJDoJKChmYqx8b5mPOVBlsCXUjAYOk/LsWI7jhdDjq/PbKfI5YbB
	 CzeWJ3yyHC9/sjqRlsfpvYbUJbNPCx64g2w0WnkKwtXqlXDXIIlfavsnBEGUWmZmQiEjb
	 KEGaCm0l0+SanEVoFX57MxKE43F20xlbGNk7/jV1juHQs0YbwfaHl2k1AEI8N30PjiKuH
	 r61TusDqoHQ9VxZ6qzAbYUsVmz/SXopL/sSud3Z1ua64qJ1maEgCCXxpHL2zw/TGGJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtUyZtl+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FDF606A31D;
	Tue,  8 Dec 2026 18:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtUyZtl+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76F0C1F0092B;
	Tue,  8 Dec 2026 18:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756222;
	bh=Hj2h6IfYvMuhP5CZUvu6udRkWYceYBUVvWtpqE97aYA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=UtUyZtl+Ti9IOOQcl0PWaAEvBCArEJHm6EA0NWSxUGlnOeH5NZnO2RPY54768t3EM
	 9F3bJd4eUTYsYPx73OPH/M10lnj5rTIbOm0RTeA3Tgg51aVaU+0kf9Ddj1iwljpHTl
	 mO3kVLBF1+L9dZCYq1i3twX+32tiuh4y4PpVoXxV3vuLDgiybV3A0+UsZms2OhD0Nq
	 BB+Qm013f81HrHhsFGuMAoRiFGc2FhzhP43NeXUhMNRgeDwNwURlkmt4Gvmq9QkSOb
	 AtmUH9aU6A4lqYNoT4pLj1IKegqnEXQ0TsM3+DocQ8Uxjm5z1vHl+qyQafCH9GhBim
	 rbtn3jLb2zl9A==
From: Lee Jones <lee@kernel.org>
To: Andre Przywara <andre.przywara@arm.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Hans de Goede <hansg@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 mfd@lists.linux.dev, linux-sunxi@lists.linux.dev, 
 Sashiko <sashiko-bot@kernel.org>, Conor Dooley <conor.dooley@microchip.com>
In-Reply-To: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
References: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
Subject: Re: (subset) [PATCH v9 0/5] regulator: Add X-Powers AXP318W PMIC
 support
Message-Id: <179675621725.68931.10870661592093038741.b4-ty@b4>
Date: Tue, 08 Dec 2026 18:56:57 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Fri, 27 Nov 2026 11:37:34 +0100, Jerome Brunet wrote:
> This patch series adds support for the X-Powers AXP318W PMIC, which is
> used recently on new boards with Allwinner SoCs (the A733).
> 
> The PMIC features 9 DCDC buck converters and 28 LDOs, plus the usual ADC,
> interrupts, and power key components.
> A datasheet can be found linked in this Wiki table:
> https://linux-sunxi.org/AXP_PMICs
> 
> [...]

Applied, thanks!

[1/5] mfd: axp20x: Constify axp313 and axp717 cells
      commit: b3f05a99de8189bd1d3d503afa2f3ec5cc8c316e
[2/5] mfd: axp20x-i2c: Fix i2c instantiation
      commit: a28d723d238201c86bdd7e8ac0f83905aaace982
[3/5] dt-bindings: mfd: x-powers,axp152: Document AXP318W
      commit: 62958826e4934ea115d35f3cc547dc40ffe42286
[4/5] mfd: axp20x: Add support for AXP318W PMIC
      commit: d339479e1aa758dd50f1a66f601ee144f6dc1d23

--
Lee Jones [李琼斯]

