Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813298;
	b=AdeP336uIeBpALpd2OtjxNzAysb/ZkDcmB6FxvS/K8Ced6/BBL7ao/FZzzVesjYUXWn3
	 QEoZorP26dDuk2UVzZxwWlBpNv8LBwZegtsm5r/JjNj/SniyxdMzpdLkzAsnFMtHdZFC7
	 b1WffQog+5bLLC2bCo/SjmWOlbL/5+uUqfSDJVednmNu7rkHeKd3RUXWkfFv+4++tBIyF
	 xL4gtPaw/5UnD3ZkLVWH/ssagQ4ExhpFQuwbFSoSOkkuvEI50SaerumfMWxmiD6JEL16f
	 SxmOor9HCcDTVpFxFYe7yWERoQv1T5CGVNeC/uTFA/P+3lJmd/EMeykFizFcauSlEJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VvhIXreYetTxaOc0PF3txk+krFiNkpxDZOknOsPlR3M=;
	b=Z0bMbq6vBYDghPk56mqlbctA+Yh8Z9ITOjTPXT01c6LJIFXmYr7Yx3KL0yKXwg/5wAiE
	 nJUA9VjdFrDVYubv3iffjIoZ8CkolDvz8gt5wQg1rwvZJAzCYHH59H7jpzTmdJ3Ja81T3
	 a8asdqQuhCgzRHRfKp7G9c32OHiwdkQtjEmrIAiMh2tZgCOzjbx1vZmRIm8Z5eU9nWzLp
	 vTIMw2bWSF1pM1JrVEmIaSNm/6EMEuMR/CAlRNmsJ6kdO6UGS0SHK/9d5qSnmcM65hggn
	 dfvpJTcpQwOHurOaKgHMbqwQsO7mHz9fXwGh85mECyT9D30Gvy4L8K3FPZZJ+Qy0p0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mplOkUyN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403DB606A31D;
	Wed,  9 Dec 2026 10:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mplOkUyN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6DD81F0092B;
	Wed,  9 Dec 2026 10:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813298;
	bh=VvhIXreYetTxaOc0PF3txk+krFiNkpxDZOknOsPlR3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mplOkUyN1Gpsmcpb1Q5ssFNaG26DofEEM0I3gRmxDsv9pryYE/XpPLSaPF8cGbw4l
	 JHhOKIhcISiLx2hDFu85wjrbEXNIDNwaCc+agh4YIDlKz8453i/jzmoNpZnaDKzlDH
	 Dcvj8o7QpeMCtwX/zi6YthlxbJVknirX75sHPdVBLMG5h5yBTNEePCXcyUxR0F4cVt
	 3G/K3kR0qKFmz2vVNwGhSav53aZtlnC9O0zJZxb0y9xjeG3TPirVhm6HWKN5lLsBgn
	 74+jxBoOYgY3GlUUDLgjx4G/jrm2oLC5+4MEBjtCl+mSPmqyrS1ZOsN1lr9r5OCqcB
	 qPbrnLfoQ6J6g==
Message-ID: <sashiko-outbox-258546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733
 USB-2.0 PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vinicius Pedrosa" <vinicius.eduardo.pedrosa@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
 <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:48:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: invalid D1 fallback compatible for
  Allwinner A733 USB PHY
--

commit 541e97d71bff4adfcdf73fae902ec29032e20d4a
Author: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

dt-bindings: phy: document Allwinner A733 USB-2.0 PHY

This commit adds the allwinner,sun60i-a733-usb-phy compatible with an
allwinner,sun20i-d1-usb-phy fallback and adds a third "bus" clock required
on the A733.

> diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-u=
sb-phy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-us=
b-phy.yaml
> index 580c3296a18d7..d9e4484c2a3b6 100644
> --- a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.=
yaml
> +++ b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.=
yaml
> @@ -23,6 +23,7 @@ properties:
>            - enum:
>                - allwinner,sun50i-a100-usb-phy
>                - allwinner,sun55i-a523-usb-phy
> +              - allwinner,sun60i-a733-usb-phy
>            - const: allwinner,sun20i-d1-usb-phy

[Severity: Medium]
As reported by Krzysztof Kozlowski on v1 [1], is allwinner,sun20i-d1-usb-phy
a valid fallback compatible for allwinner,sun60i-a733-usb-phy?

Software matching the D1 fallback in sun4i_usb_phy_probe() never enables
the third "bus" clock gating phy_ctrl, so reads return zero and writes are
dropped when the OTG bus gate is off.  In addition, sun4i_usb_phy_init()
deasserts PHY reset before clearing SIDDQ.

Because the D1 fallback cannot operate the A733 PHY properly, should
allwinner,sun60i-a733-usb-phy be a standalone entry in the top-level
compatible enum instead?

[1] https://lore.kernel.org/r/20261030-adaptable-vagabond-skylark-bacc90@qu=
oll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209104025.8420=
1-1-vinicius.eduardo.pedrosa@gmail.com?part=3D1
