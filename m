Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126332;
	b=d25TBZ4aGp/VGO+Ghmui1ge3tpW9FgQdhmRnUz6QH9VNDMCnQJGyd9OwJkdIsAUEjPc5
	 q5UraXs4s48ysNRFhR9kUEiyplygaMWM+TtRmLsZuwgVlR6AQULYdVpjP/JgyY8G4yfup
	 mK6PCFn0eriTT0gpzQe2kpjvgECzn+X7FEvq0ZpFvNvN9dGB4XEXfZJquM1S577tNmvFZ
	 3DnzCFxZcHfxGjJshLIevdQV/tNYAJ0Qp/oMagngovSk7yUc9n+kEZFyKUpAl8Wy40f7Z
	 BVkLQJDny5DzpwqqRUSllIDCZUnhfUck9bvTrcSGPsyXHHCEe2MveL31qgpC4JY+t4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZeYMXRDLfK7Qhl5vxa0XmSTLdbfbEZicMZ/s4ugu4cA=;
	b=eF+ycWMrZQEea2TWpff6AhM8ltI0hN3oNaPZbEEnzmZwDp51m3s2L+LM19BD+fQ2lzMc
	 1ZdvpmmZZyhHF7EHicrfbiNXDu1Rd3559/RWQxj8jAEA3vS80lMoSO8X8rDLjG8qFUFKl
	 NkMMmyq5nj8hHRlxMj2K18qIdqydjuekTaRMiK/6hMqHuF4rza8b6WED3PZjL6JujcNUx
	 UkutTQSjuxH9/oEWjq+CIHn1hp0A456o+vDmhJvzlimM1Sfmh5evKXO0AE6AytspJYg95
	 xa9IsVKV5XXrASNYiRoKtrQLhWGKgSUAJWDCZdAeZTVzELSrIlkC1kyNrC1ombKgB/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjAodWGD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05014606A31A;
	Sun, 13 Dec 2026 01:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjAodWGD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC7F1F00936;
	Sun, 13 Dec 2026 01:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797126331;
	bh=ZeYMXRDLfK7Qhl5vxa0XmSTLdbfbEZicMZ/s4ugu4cA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jjAodWGDS0UWZvkd9fbNoN4rijQWWOzEly2ojA671bD8TMo6ONE3yh1ZQkR5lV9vQ
	 8MCjyTXBrIc65wHSDiQnfp8ZwxMqOeHp4DUHN63e2paeR4KzcEO+c2HHhBehPZb1OM
	 9DBlpONuq6pZy+1y7aYxY3NcbQdOJDRDKBHY/JQ+uoavMoHVPuo3AbP3jS6f0X3Ss4
	 uaH98vc/26UsDYULNtBVkPIB3L+PzdSh0cs7rcuNMinde9V4geyCz7HeNo2jzB/MKC
	 93auMTpsZboJb3mIvf28wT80xFv/K+0BEG8dt083KnYhAJudL4KvqHUeuxI8SyJN0S
	 6FABnvHDQzM4g==
Message-ID: <sashiko-outbox-266182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and
 OHCI
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWxhc3RhaXIgRCdTaWx2YQ==?= <alastair@d-silva.org>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213013127.3204917-2-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
 <20261213013127.3204917-2-alastair@d-silva.org>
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
Date: Sun, 13 Dec 2026 01:45:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: usb: interrupts listed before clocks in A733
  EHCI/OHCI schemas
--

commit 6a51ed87da465d2cc98f27c004f4a410fba60ca9
Author: Alastair D'Silva <alastair@d-silva.org>

dt-bindings: usb: Add Allwinner A733 EHCI and OHCI

This commit adds Device Tree binding schemas for the Allwinner A733 USB 2.0
EHCI and OHCI host controllers.

> diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-=
ehci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehc=
i.yaml
> new file mode 100644
> index 0000000000000..44bae0bf1ccd7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.ya=
ml
> @@ -0,0 +1,77 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: allwinner,sun60i-a733-ehci
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: USB subsystem AHB bus clock
> +      - description: Companion OHCI AHB bus clock
> +      - description: EHCI AHB bus clock
> +      - description: Companion OHCI 12 MHz module clock
> +      - description: MSI-Lite2 MBUS DMA clock

[Severity: Low]
Should clocks be listed before interrupts here to follow the canonical DT
binding property order (compatible, reg, clocks, interrupts)?  The same
ordering appears in required and the example node in this schema, as well
as in allwinner,sun60i-a733-ohci.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213013127.3204=
917-1-alastair@d-silva.org?part=3D1
