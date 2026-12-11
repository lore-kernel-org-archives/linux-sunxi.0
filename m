Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008726;
	b=eysXTQPb+P9IXdehKfRRknanifN6sjp7sxTauwntviybEy38++RZa3gqO/Y+u0F6y+G5
	 W6pB8pcPjH0COU80fsG8oCsfqImkro1e3C89DUAkf5jWi0wgLaI6rvzq1e4GwAYg99Ge7
	 ymGF1Qr01sGuqoloIvz48D13SrErpCaoe/flZhjGPHPPYIxyxWTJyX1KVuNFh5LxdqLUW
	 XXV7funaS3ezKl9fYcYxX/cxyE4BmFJwK4xqmFcE3bL6DbNqEX8exlHPvJGDVoStPy8iI
	 pHxDXLYGcXqSD60VGtgQdXH8RWh4Arv+6UsuCBaODEr/F5ra/tv6wR9X2vBDM6yzySQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=Ebhk3a/O6CWPrmSrda3Qlt3jMDjcR/SNoAhFMpvf8VU=;
	b=nQSXv3wkMdtcsybaQFAlztUFeIz1QzuEbE8/n02QS4ZzklOOHY6B8vwJWWRempXHEoRj
	 iuKVi6YOBQEDscV1YvHn5F/ZzkLRU7npOkUSLEqhbkkCxci9eVaG/69M+doO7LC0OW/UJ
	 E68ZCplT6VTh3zzMkmpLipBm8aMdbMigUy8anTz24WUMQ89Rci8ttnIgsbWC51tc2umWk
	 3iMHQGZsdsEhaGDklNFppVPTtJHCCD/oW15d6moNpzZi/Qm0DiSvwhsY68H2m00x3+oZt
	 YecnFJSppFAjtqXsK7XUvpMftlwJwTInxY5N243NrutJIqJhRi7dd1HHPFXue3gBOug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyWT8M6o;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3792F606A327
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 17:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3792F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyWT8M6o
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso570027f8f.1
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 09:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008724; x=1797613524; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ebhk3a/O6CWPrmSrda3Qlt3jMDjcR/SNoAhFMpvf8VU=;
        b=YyWT8M6o+zJwGsD7VcdCjQPDYHKazHjgaHG84J03xnSxbHWUlW6X9BJcT71Gz8+Vqa
         RtnXNNsk2Jtre3199nIw9OM6gMazRONmP6dA2rj6imbDz/rJ/dlZLiFtSIspx7eLbU2u
         CARrZl4nCS8mq/ycjF12A5n5YyvDo5EnkhSd9s25CDkKZA2MW/iglp8iKqW46/i42EkG
         B3kNPJJyIxSXvEz7fyywKqdritEptEfaAIX907pExE99SkjrjMkQ4dh19uoR3FgN6VWo
         CYlWGIsXAuFcJTf9JjtMg4cO0wxYP+34aF4egRlGW4UUX9zaDfmoSsd6ThXAU68PMSOw
         4KZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008724; x=1797613524;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ebhk3a/O6CWPrmSrda3Qlt3jMDjcR/SNoAhFMpvf8VU=;
        b=e8PKnTdIFhgkaNdxjgVbZ4uYQ7VbeRsJUFLwnYQbD5rU903iCLsvY3SlyO+K3FIPi0
         wTPnqmAlbyN43fDihdLv4IlFBZlf5qeSS5rbGJn96Ofwl9IoCTR8BgzsHe+wOVP7iwfn
         EZeZoy0Bm3znHxV/PaXmsivmnaZjNqMZ4PmXMbuW2K2JzdXOlbh63vBAV/6uJwckU9uZ
         NO1BO8LgC7AvakuGmsL9gG9qudGp+ZHG8kzG4Qa7yuOibJcQXs+6czH/j3lXfOVdNmyQ
         i91PutIGxoNuF+0BHOUifBl+U5h0pSn7HemMw5Ehno3VoRv8juFXV1RjqBEA8wy2kYbZ
         7iCA==
X-Forwarded-Encrypted: i=1; AL+hErFhAAXCGI5gnpou9r6w9EHZe23g4iAQNBfvpqWSEPCH4cZXSQU5deJgSN7IIBcCGdu9xbhxP+nlECt1UA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEXxx/ow4iF3WGUp4g8HgaaC4cB3K/z+8DFXJ/AN4/niR2+RW1d
	10Q6ulPW/G9jZjcXEqtCgXhotV4TCuYFYyRsWkC+eiLPpVvmIfttIpz0
X-Gm-Gg: AZFdTZcRnSFYGUJQPnXTPuuThoUBaUx0Vt6xfRFLeL6pm1UKK/EO665TcJdZaxfgnVL
	eumb6volxCTutFrChfgUEFTWksvezF5L8REV5tdnNSsn6UT7De8BLsWTadnxyAb9cCshuEyULVE
	JFf4QVmkY9m+VD2qIIJxWy4W4TUkoBvpFr+jKaomiuXj1qgWuXGSKOtVa4z3BHCza/NNU9DNa70
	aeshawnpbgmTdIAMaQJ12Vx41l31kgTRVqfDONnUNYT0GiVrIFQRLi1bxRO3tYUcf935ZSnzRBV
	4JF27IQNx2BDE2+ugtGBboW/I0RHlQpj4hVGsmtuste7qtxqUnSq7+UFvTiV9EMwosEGU02RsZ6
	lx56sVlLbKA73u6PNIFMHCh18WJrfNXvxJd2fyZs7is2UiL91tAkR9eLBJuXVgL/LKO+sHABpg8
	0b/jgE2qbBNqBhaZdFyuYYZQijM30LvsNpqkIHwXs2rOPSB/0xvgHYVDRDUlRwF5L0Y+gp7iz+H
	/cSNnKxVn5uPCQS3kzyNt7De9zDh5TGa/SKT4lTLV4HOkYekgz7PDDEwghTMwStB/DE6VEqtmvg
	jrq9Nib/oEoX9vrqZz3gzVsZkSbSen8ULsIbzcgFJR5HasQa3TDOmLVLJwlqAhMNaw5av3kvAyz
	s3IMv3F3j57xUVUy29LWwN+IwtaQgu0WL7xeFjXv9CoSDl+zUGJeZdqqZIXXTBa+43+lyMjgVsF
	JWPoK15HGxC6GORxYmjZ8I4QuIAOy0yNvW8qB576c4cPWGqC3+2WzTVZC0inV3qXAQ38cyAh3HY
	HpE5O5DPeTNQPf5Cm2HSkez6KmgEAPHrJPZ59wxgPTuj/+XCzdyoyj3rZlftWyt6ghXseQoOnXj
	Fg==
X-Received: by 2002:a5d:5e8b:0:b0:4a5:2e5b:51c2 with SMTP id ffacd0b85a97d-4e33ea6c14bmr5881438f8f.29.1797008724516;
        Fri, 11 Dec 2026 09:05:24 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm6291061f8f.46.2026.12.11.09.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:05:24 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Ryan Walklin <ryan@testtoast.com>,
 Andre Przywara <andre.przywara@arm.com>, aiyengar1990@gmail.com
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Arun Iyengar <aiyengar1990@gmail.com>
Subject:
 Re: [PATCH v4 0/2] arm64: dts: allwinner: h616: Orange Pi Zero2 GPU DVFS
Date: Fri, 11 Dec 2026 18:05:22 +0100
Message-ID: <xb9KDutKStGzF6YkqbzRqg@gmail.com>
In-Reply-To: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
References: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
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

Dne petek, 11. december 2026 ob 05:48:11 Srednjeevropski standardni =C4=8Da=
s je Arun Iyengar via B4 Relay napisal(a):
> Patches 1-4 and 7 of v3 were applied to sunxi/dt-for-7.5 [1]. This
> v4 contains the two that were not:
>=20
> - orangepi-zero2: Keep VDD-SYS at or above 900 mV
> - orangepi-zero2: Enable GPU DVFS
>=20
> GPU_CLK1 note on v3 3/7: with 1/2 the GPU rail of this board stays at
> or above 900 mV, and the OPP table allows 420 MHz from 850 mV, so the
> 400 MHz temporary clock is inside the table here. The divider change
> is not part of this series.
>=20
> Tested on an Orange Pi Zero2 with both patches (900 mV floor): with
> the VE at the vendor rate of 624 MHz, 36 Main10 and 72 other 4K decodes
> at 82 C and above were bit-exact. One earlier run at 900 mV had 3 of 8
> Main10 decodes bad, for a cause that was not found. Control runs with a
> lower floor: at 810 mV and the VE at 600 MHz, 6 of 13 4K H.265 decodes
> were bit-exact; at 890 mV and 624 MHz one hot (82 C) 4K Main10 decode
> was corrupt. The floor is 900 mV, the DCDCC power-on default, rather
> than 890 mV. "make CHECK_DTBS=3Dy W=3D1" gives no new warnings for this
> board.

IIRC VDD-SYS is adjusted in boot0 BSP loader according to IC bin. Can
you check that? If so, it is maybe better handled in bootloader.

Sashiko comment for GPU OPP table is correct. What I'm missing here is
test which rapidly switches between all GPU OPP entries during load.
In the past, exactly missing ramp delay in regulator node or driver was
the cause for GPU crashes:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?=
id=3D29219e5254abb48aa98feb1b5d7e7002bc917cec

Best regards,
Jernej

>=20
> [1] 7d86907c33fb, 05006ae70803, e39ccc7f7493, ce0fd2bf5732,
>     e51eaff703b1
>=20
> These patches were written with Claude (Anthropic); I reviewed and
> tested them.
>=20
> ---
> Changes in v4:
> - Only the two patches not applied from v3, renumbered 1/2 and 2/2,
>   rebased on sunxi/dt-for-7.5 2a36207d0e7b.
> - 1/2: shorter message, drop the regulator-core sentence (Chen-Yu
>   Tsai) and the incorrect vendor BSP sentence; why 900 mV and not
>   890 mV, and the test numbers, are in this cover.
> - 2/2: drop the driver detail from the message (Chen-Yu Tsai).
> - Link to v3: https://patch.msgid.link/20261112-h616-zero2-dt-v3-0-1cd266=
4230c8@gmail.com
>=20
> Changes in v3:
> - Dropped "orangepi-zero2: Add i2c aliases": the extension connector
>   is not covered by the board DT, an overlay that enables a header bus
>   can add its alias (Jernej Skrabec).
> - Link to v2: https://patch.msgid.link/20261111-h616-zero2-dt-v2-0-88d803=
0fc975@gmail.com
>=20
> Changes in v2:
> - h616: Add GPU OPP table: use <target target max> voltage triplets
>   like the H6 GPU OPP table, so that boards whose GPU supply cannot
>   reach an OPP's target voltage lose that OPP instead of running it
>   undervolted (found by the Sashiko AI review). No change on the
>   Orange Pi Zero2 (AXP305 DCDCC at 900 to 990 mV keeps all ten OPPs).
> - Link to v1: https://patch.msgid.link/20261110-h616-zero2-dt-v1-0-05506d=
760f21@gmail.com
>=20
> ---
> Arun Iyengar (2):
>       arm64: dts: allwinner: orangepi-zero2: Keep VDD-SYS at or above 900=
 mV
>       arm64: dts: allwinner: orangepi-zero2: Enable GPU DVFS
>=20
>  arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> ---
> base-commit: 2a36207d0e7b2d347b502f606eb092298d296c33
> change-id: 20261110-h616-zero2-dt-acb4ccecaa0f
>=20
> Best regards,
> -- =20
> Arun Iyengar <aiyengar1990@gmail.com>
>=20
>=20
>=20




