Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485838;
	b=LgwTtbkhz9PYrY9xgYa+6hkswcJh+b2nlr1JPXkoOP1/OGHuv6ypH2MjCuHdD81qNdPe
	 sQzqQ22X89OrtwEYzARGvVohakV6RtnY7OjdNTbG93oPxM0DArwbHWV/5vPNFovuN5dIw
	 LOYHZQMEKMDveJo976tTLPt/RyQPfLICQCATvFQVcTb3t3bHemj+Dw1RDbQXDPOIZ/oDu
	 FIpv87wfLhwY6e1SaDq2j7ocJofeDjIkm+JlAPVtHMhvxu8EoMH5IFNEJzUw/dhktBAj/
	 NS7Tn0adqwmU+fpLAb4qPmMXqyZNCkrq0J6GTfDq+HkDGc5X1nysx22NdB70p2O4DVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485838;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nqHJ+vBtnbvydE//D2yV8bvB5SDTD5UVQVR6A37HkcQ=;
	b=y9Egy7JjLQYDk4Zo0eV6rWFQvDDzI4tsNOuy590jLSdq/BtF5rt92wPWEvGOGpZ7poPj
	 rOIWhRUxhUi0TuDaTdwxvf4FadO9qgnoTSNuHVTqrxrYQF6W9OzDNvYurbmaEwJbySTzk
	 ++JOISyT7ursABFtexj7SPjbU/ix2HU+JGhuKluqqa0JCTdaJGwNHiLnoWQvB+WkoPr0A
	 bLkzRsFUboVnb35oOKvG0taB1EHnYyXWBz/ZlpLB1cSr8WevZ43+P1MMwwJE18SryIwDw
	 ejBmjwXrGmFcbX5Sv+jKbC2kbmC9efo+wF9Sbaj9YRIfWSN2xm5ujryzK9svPdkxowA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+yyAJjV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D16606A322;
	Sat,  5 Dec 2026 15:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+yyAJjV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3361F1F0092B;
	Sat,  5 Dec 2026 15:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796485838;
	bh=nqHJ+vBtnbvydE//D2yV8bvB5SDTD5UVQVR6A37HkcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B+yyAJjVSCihxv9Bs6ySx2Po+MlAr8S2I+Dbm+Mf39XjboHMVwyvcyQW36un4Fwuk
	 mPjTIcs51RAivkCQI0asDGJHhMp4prlsNrEQIoYz2d4vgWdv2t2kkTQG3TqufDuSGA
	 8m2EsgkaCf1mlXKQ/jtYKJb0z9lDRnAb0M5Cw8noFf5rZfc6tK73BnpPSm7fVhwGIZ
	 u+yX79bp3BIt+vtOPhgXBz5OCH+3i2IhGFYB71g6AzxureB3QrbZeyugr8ddCeqN9W
	 rEZlpnrjnAtmAMDAYttl7LZVNh00u29MvXHXusss5QaaG5LNppOl3zw6xL9j2S+IsK
	 oJNY1kKRK89ZA==
Message-ID: <sashiko-outbox-251714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3
 board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zunyi Hu" <roberhu001@163.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205154002.13537-2-roberhu001@163.com>
References: <20261205154002.13537-1-roberhu001@163.com>
 <20261205154002.13537-2-roberhu001@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 15:50:37 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: vendor-prefixes change combined into arm: sunxi
  commit
- [Low] dt-bindings: vendor-prefixes: ailian entry lacks vendor
  identification
--

commit c26959d72a4d0227d9b52d443d2e99fe581a9d3c
Author: Zunyi Hu <roberhu001@163.com>

dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board

This commit adds the ailian vendor prefix to vendor-prefixes.yaml and
documents the ailian,mr-dhv3 board compatible in the Allwinner sunxi
binding.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93f10..80315fd860b9a 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -76,6 +76,8 @@ patternProperties:
>      description: Aeroflex Gaisler AB
>    "^aesop,.*":
>      description: AESOP Embedded Forum
> +  "^ailian,.*":
> +    description: AiLian

[Severity: Low]
Should the vendor-prefixes.yaml addition be split into a separate
"dt-bindings: vendor-prefixes:" patch preceding the sunxi board binding?

vendor-prefixes.yaml is a global registry maintained separately from the
Allwinner platform bindings, so combining both under a "dt-bindings: arm:
sunxi:" subject hides the vendor-prefix change and complicates independent
review and routing.

[Severity: Low]
Could this entry and the commit message identify the vendor behind AiLian
more completely?

The description gives only "AiLian" without a full company name, and the
commit message has no reference link or explanation tying AiLian to the
MR-DHV3 board.  Without verifiable vendor details, maintainers cannot
confirm that ailian is a legitimate manufacturer prefix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205154002.1353=
7-1-roberhu001@163.com?part=3D1
