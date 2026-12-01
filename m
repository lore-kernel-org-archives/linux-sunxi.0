Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102551;
	b=ehs/xiFK7VUNLksKMMwPIgtO3XSLKc/Fzx+KrKaoVRdpxVQv6VfSwU94Sef3OcaRE2Uq
	 CYY61zvIt8UNY83gkgA8roBK/Kse5RRfHjmtPW2rwsMNt5ZLmEfC23E+YD8oEH+6755HF
	 Ygg2cypUjacyXrUEwGfFjiug5JtxieXGKo5dxO4aWK8IoRCY3v6dFDHsBjUw47hLzLrIg
	 X0lAmWVszL0nWXV6zNojwNqbu3yhoROJ8r30oahs+g6kSpR2naNWRN06sYYOWzOz+moZY
	 SM4R0xy1Ej3ZHMbpNWRggOzRIrWa2iNSXdsLUm5L22RpnwkvMnUKayIGTdAM74qH9vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=fG+jKIzQo0tto6fNH66QTENhDJui44rhOhZyzwhKH1Q=;
	b=5H9cp69jWzfZ8CirDn84c7TGmDVyaJQpnK8av6kuHbu+b0gGR2MoCH/A4fDy2bgMsUUo
	 sf88j3MC947fNjY4/F/YoYAYOHR+mzJS30OUmQef4rIdtffZKpVzJauMHIUkYjRUeCqeC
	 ALXKHO3PFZ1DtnbvdJZr8ilrFhm+T9gqt+OhQY+73sLe7W9hVsWXOvhqn3ADh3lM2p7DW
	 AdUSnj0QRwIs4nRKFTS+XvoPiGKWCeQdfWdPAGhCJqnVo+iQTy/WBucblp+l8L2VrZPGy
	 7kjTZYUvJ9Af18hSkTqnUkbj8p7JC4yTmpj9LG/rsdS2yHHn6IHOY7nz9PpH97uHmWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONL2tPJ9;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361BE606A31A
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 05:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 361BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONL2tPJ9
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so56469555e9.3
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 21:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102549; x=1796707349; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fG+jKIzQo0tto6fNH66QTENhDJui44rhOhZyzwhKH1Q=;
        b=ONL2tPJ9dB7nGydSWeQORFnxTo2ba3hqWm4FvjPLgrfg5YOXjdJ81siAtaGSlCtgj4
         x4sixD5y2myAWftZhoajDIoDb3QlONn1gLuuCoGNscBf9ELJIPyfDZxI0qaahfPw+lXb
         PDiAKcpveMGB4/BehPQyCBtGvCeHafRBY5uRpxgc4y8m+29LtNsYmX1guReMoCAPnUIi
         OkdUNTRpKIGSlhEJSZ9kxKOjQ2LALKKbwS8TOKeFJKy+k2XlvYm3Cqpy6ZSRGlz4RBUy
         hjGilP8tyhbdyeQF+/HMOD5Mwv0/mJZ6zDss0PXEwuNoku514cYXXTvXHhv67QUjnLO+
         75Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102549; x=1796707349;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fG+jKIzQo0tto6fNH66QTENhDJui44rhOhZyzwhKH1Q=;
        b=n1fD5w9FAGZ9x9QEnnGCw3GkQvq9D0a0RgQIGcWdrgHSm1vo2TGark6mCoeNtayu/w
         gPwyr5vRcWD2PMM2TyoRSuaUQrbkuNP8i6dXWVW5tV/4NhxTskQgAe+y2eUNV2zqF3o8
         1bNvAcSa8Lcsu3PGHTTXvcCA3ZTZeLPYbbTrtDhXDJCxhL+gtv4coPP7JN/Dk6Tii93l
         GytrhPxbAxZG3te4PZSz07g1W58wxZGH8fZtKPQNG4ZQ3zmD7xD1HoVjrfl0EGGd5jqD
         BgGEnjG0PlhkNjaZJWbBNQwZYiP2FLEyxugv1Mw4lFYcvp1c+GtGIo2m9PqUo0oQotb8
         uuLQ==
X-Forwarded-Encrypted: i=1; AL+hErHwDMUYlE1ELSyeam+LJ6U8gN1QMYtry30prKIjjktc4PID4jIdwofly9kdcLLyJ3uy9yn5/seRmatOlw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+A3fyqZWRhK1B3C2a7juhGCrGr8Jf48Q29sha31p0pBk7nQPKp
	Sd8G+US6nlAC0WGgjtSlaOF9RjvtHsrhmDgdvDTK5n0PFHOT1xvS9/3F
X-Gm-Gg: AZFdTZfqeagb4L+MIbHaf+rs8oYS17wpFIYzCp4pGvU6dvqR7dgNXRKFJwgfLXrrfCx
	ra3nP/9GRS25zAzZvxg/h4rpG+F3JiGPsXGQj6hapCCRD8lM9PBkTjStgPx2ak1RVQtOR/rfr7o
	FcRwCICFgsrObtnjkaQXTQqqd0PgII/GjyiCZrDUG5n+0qqGvX+Fd4mhIsy0e0LLGu7g/6SI9pZ
	/dGo7FqobUFsy38+t6Jf6ZVbOwsOjc9MDU29ptL39Z82bmhtjVBa5moT/qVnBXPDliotGIPxPwC
	eSNCSLZ7j1x/jhGKGItZgsPa5IHXhRyiKaCnROtSoSIZz4MID3RoDEENA5VXHXSd0ozYcu7hvqH
	kXqYw+XyItQysbbmkAro7U07nJ832il3Ang0Fsh0VR+8pUHVYQlQfyQyvWXdlc10v71COh3Es68
	itW0jw6WP2tLQDq6jBd5oPY3QYvNYZex0l4bmc/1ijAAKqh9n46QEm3pKlHF469HCbUmo2kpBen
	3qyRPpEOcqNQ+ohgFhOBhMKyI2G+ZUd3qD16Mss54PaVrAt14s9m+3nQXQVSH07hmwQIa1SO1E8
	XrzRr8JOs9xNEb2sxCPxgAZghlAQ74ifU+bSRrb4J1za8irStTMLWoKUXHeYfGBK/2wIet/62uV
	0o2nazWdbMvduBH5/zevqSjrZ59Ke/IewdyiGVl9nNgSZ+Uw2dcWhSbGjvRhkbCxu3qCK8V15UC
	r7fnbkfrGzFGdlheXw857ACoTqtafP7tfiSKso3bDFJmEiSSwFw00Vi8cbKWfYP1LbioYAzBQTI
	MJQCWnQ8Sr2+8UlG2dK0J/Egnht04t0Z73yfa5SVM+wsewZDYbOF+xUh99mmdmDePz8C1lcg30=
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr781727835e9.22.1796102549545;
        Mon, 30 Nov 2026 21:22:29 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1800562175e9.4.2026.11.30.21.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:22:29 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: wens@kernel.org, samuel@sholland.org, Tim Douglas <me@timdoug.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, Tim Douglas <me@timdoug.com>
Subject: Re: [PATCH] ARM: dts: sun8i: a33: Add the Cortex-A7 PMU
Date: Tue, 01 Dec 2026 06:22:28 +0100
Message-ID: <cACh7CoRTFCbwq1N3-gbSg@gmail.com>
In-Reply-To: <20261201025741.74939-1-me@timdoug.com>
References: <20261201025741.74939-1-me@timdoug.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne torek, 1. december 2026 ob 03:57:41 Srednjeevropski standardni =C4=8Das=
 je Tim Douglas napisal(a):
> Add the Cortex-A7 PMU with one interrupt per core, GIC SPI 120-123.
> These match the arm-pmu IRQ resource (152-155) in the vendor 3.4 kernel
> and the PMU node in sun8i-h3.dtsi.

This also matches the A33 user manual, which lists PMU0-3 interrupts
at 152-155.

>=20
> Tested on a Miyoo A30 (R16) with perf stat.
>=20
> Signed-off-by: Tim Douglas <me@timdoug.com>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  arch/arm/boot/dts/allwinner/sun8i-a33.dtsi | 9 +++++++++
>  1 file changed, 9 insertions(+)
>=20
> diff --git a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi b/arch/arm/boot/d=
ts/allwinner/sun8i-a33.dtsi
> index 36b2d78cd..7348fb110 100644
> --- a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
> +++ b/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
> @@ -180,6 +180,15 @@ opp-384000000 {
>  		};
>  	};
> =20
> +	pmu {
> +		compatible =3D "arm,cortex-a7-pmu";
> +		interrupts =3D <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 122 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
> +		interrupt-affinity =3D <&cpu0>, <&cpu1>, <&cpu2>, <&cpu3>;
> +	};
> +
>  	sound: sound {
>  		compatible =3D "simple-audio-card";
>  		simple-audio-card,name =3D "sun8i-a33-audio";
>=20
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>=20




