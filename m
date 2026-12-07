Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617713;
	b=AXonHkHLuMBa64rdG4RQRQcgv8xX4Ny1rADFXkHAiXKP+crzLWLJbisk+Z6z0M3MxvUL
	 tWzRA98yf3S0Jk0wsBJnaClKLUh4y5YDRwbRuAzU6oxYWWGFn9f7S5hcFBuJgqKR5e24H
	 MrGR6zgoTaX+W1jWuG2uJu2qiGd23cZ+EQFCC3DSXuAh3Uhi5bAqBqEp5HrSgeEfLxvDk
	 vO77sxXcjXm4uYNmtlKDVc7VW08WP69SyatOFzkU27i2U/3G6fuufDdZ8r3aSPsjQUyit
	 T87/q6ALSRgDxUJkNjuR5I2bcQqy4bLj6tfISgcw7ZbhMYg+jQTzoYK+8/Bv5Cnx/jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617713;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=IW9joBtMKGAuxp0TiO18sVF7renw9P7hv8ShotpQiTE=;
	b=jHLEG4E6FDmmlzrdaanCTPbERkec3grzKbUQkq6opekPoT0XBOL+aJAkOUlf4m42jjM+
	 qM9XTcg9Gc0b7Vc0FKEkhr8/RwwbmA839uU7cGv+f5qwHwfoPfY44lEpeSGY42/h/wdX5
	 VE+QBULca9er6CievH+Fq3iEtmRW43T3hEYBsVZQQrINOFAwLJYFzDtvqKJ6oZHsrA3bH
	 KndGY3SKYcS0tZFdqUSZdBCk2ROIPQ3//FPoPlZWycC9Atlz/+c3SX4dIzKOmfJhtQ3jW
	 V2TNXRP2bbd5AKSD687WlZLKZ+Xr3zpBTZubimdwTd6YaOrkiLsY1vdGSY6ngPgF14Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZj+DEeh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7031D606A31D;
	Mon,  7 Dec 2026 04:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZj+DEeh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38BBD1F00936;
	Mon,  7 Dec 2026 04:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617713;
	bh=IW9joBtMKGAuxp0TiO18sVF7renw9P7hv8ShotpQiTE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=oZj+DEehJDM2mu0P1cVSh0zrzjCphuNyhgR69NLjffftYVjkFP82JfM6TAc7knA7K
	 +15Hxj0JY/DRGsMFCc1k1nxv3EHf+VUK79gcw8ZEc4PKXvnCp+LxjVSOowHkErVPrk
	 FJn0Iqh0ib1m5MNZgxkrxbytkuSRzBjbJMeT/ld0yhx5iwIzZuX7GSJ1bfq59oizhA
	 r0h+RsPElGNCGTU6Dxi+i+5O1ZxqOz0KkjkOCvVSN3ZojOlz2/wlhWgPG600Y1jjtB
	 plJxJIZQCCa5GZgrU9oLVAvFSGyvd8BN0s9dwXcCrus9IJNuZGRuC66lRlv6wXoYhn
	 u+8pF259dIOfA==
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
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3
 board
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Zunyi Hu <roberhu001@163.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261206024746.6838-1-roberhu001@163.com>
References: <20261206024158.31959-1-roberhu001@163.com>
 <20261206024746.6838-1-roberhu001@163.com>
Date: Mon, 07 Dec 2026 05:28:29 +0100
Message-Id: <179661770935.531324.15521577899827993978.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-06 10:47 +0800, Zunyi Hu wrote:
> Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
> compatible string.
> 
> The MR-DHV3 V1.0 is a commercial Allwinner V3s OEM/B2B board used in
> China. PCB silkscreen reads "MR-DHV3_V1.0".
> 
> Signed-off-by: Zunyi Hu <roberhu001@163.com>
> ---
>  Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  2 files changed, 7 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
> index 28437c47ac01..f91c7f6159f0 100644
> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> @@ -579,6 +579,11 @@ properties:
>            - const: allwinner,mk808c
>            - const: allwinner,sun7i-a20
>  
> +      - description: MR-DHV3 V1.0
> +        items:
> +          - const: ailian,mr-dhv3
> +          - const: allwinner,sun8i-v3s
> +
>        - description: MSI Primo81 Tablet
>          items:
>            - const: msi,primo81
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93f1..80315fd860b9 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -76,6 +76,8 @@ patternProperties:
>      description: Aeroflex Gaisler AB
>    "^aesop,.*":
>      description: AESOP Embedded Forum
> +  "^ailian,.*":
> +    description: AiLian

Google gives me cosmetics company. Commit msg tells (helps) nohting...

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
