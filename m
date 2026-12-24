Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130072;
	b=GCEEVsY/ZmlvPRoeWpqMu1bfgAXOnoqE7kM/EApuwZnjzZhBB+UGpgzK/w9nT6YPFpAF
	 Mo22ULf03CQTJ3JvmZ0SoNgJuwURJMLpX36sDQ17/ONbB//bhD/09JfTQNZjLHtMKvzC7
	 yLDXs5nHT/cOJxM2vS+tAIZ0FS/anzTcHcFoP7I6q1RF4gFXrW9Dyol0Bzm+L96YI94Gx
	 strfH0gOrMOCSS8Lp1KUIkdA6VLSTWRNLKQ9PuRdOOlTcXOv2W6f1PAUPkqLeBobVpdzX
	 RSE8nvBHt/9oepWhRtAPYnyd9eNq2eSetVXFiuzAqvHzqtYNDI08L7AE1ehADo/VHXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=0vhlSZAD4V8q3YDVrrwHjFnQzXsKKGDa+NNgrySTiLU=;
	b=KPYv7PUeEuMe+GSRKPbp5wG0oPhpTgi9hKzx+abq9z7bU4dledyVyq6kLCCH3AFgiCdq
	 wV3xknQO75K2ji8VkaxqstkhlyJtZrEpYhYJ7X1wllC0s7PnQtMHRsJ7YOX/gZk2uUnBx
	 Xa453AjIXKRcTw7yFz/FtTXOjec0sLau+pNRlJPKOXaH7cSOJIkucdMuXjSGoRcZmjyLd
	 5lW3+g5jBw92gRZSmAlXI8Pq1GN0WUjIIDRxGWoeIIaj3Guc1yvVouw8tbFTJqrjGteVi
	 OeVaUnWqV1UXkuy5aPdg/5BzA/F2zZrihoVCRBr/Dm5/KZtIfcY18ahQ3oeeh4vZcBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfQ1hEVC;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E0F606A31F
	for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 16:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfQ1hEVC
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94b0361b7cfso280975685a.3
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 08:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130070; x=1798734870; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0vhlSZAD4V8q3YDVrrwHjFnQzXsKKGDa+NNgrySTiLU=;
        b=HfQ1hEVCvm6Ak/RHbCJ1J4EUbItlcuzn2T86zhRbMDtMxDF7P1a+7c/SOl9aoF+pmE
         BEfsqHW/CA+50HiWDPy7aiFkV+bFohcy2XUPtZqn8UJRc6AqVdsPhci/FgMLmnkKjzIs
         ziRovFNKpLtzXFXXmVKaqRA6vqgVvoH49SKOyMYar7Db7Tj8lXeBdigzDWxkquIBwKEB
         Nf0lXNWP7z34tbyK2DntYxpdl5sV5OMhFqH5v/MhuPO/BkoITJlnSQwGhlqWhfeRe33D
         lo1pHg5QXGwTJu9Az7oRTdkx5Y3xZ2455JHGC51tiq5knOSXeF5GE+hNYQsBwT0qMEv+
         z3qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130070; x=1798734870;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0vhlSZAD4V8q3YDVrrwHjFnQzXsKKGDa+NNgrySTiLU=;
        b=Ez2nI0cx3tLvEQizvanM4OcpYTIzi6tnzjG70/rmevLGBHIwDtBnIz8qRM3/cz2wFd
         fwmOQICiQdH/ceGW3kX+PbCROX2FEnGjEDgwGbcomfaLTKv6JyMDOvp1yd+GXFeO0PCH
         zBi5ElzgTIMn1gLYhIQry9wySD6Bb7fEYJscoUWbtf1PJ/g6wl5lvhyME9k47bSaH+4H
         bNrzNGXJV2P6rzhKjvWq8rVf0D1H/dNi/293p5VZrLp86LtQVuAth+rN54bkQjIAipFN
         A/qOtq5i5Ufq8ViDPDiD2zVCtOrH/iI50zHlaLr9V7DgYLeL/Az4XXZE9CrkV7D4JCMm
         4R0w==
X-Forwarded-Encrypted: i=1; AL+hErHpMf4cZ88OG4miO2al97N3pYyTSZ1JyXwjv8POsaFg6HKGV4i4g3Zr8smrIQSAVDWxFMv7IXkAOMv8cw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEsaY9npATYiQKa1+jwTX3qyEvCmBNzkyRMwXkfptoWPocIXBgc
	pWBGWBrj7s7z2mGg8/l0mANYRjZK2ZpDbXZhSMMM3DMvwGtLbJWJ1S2Z
X-Gm-Gg: AZFdTZdZT7fp/5ot2MGcM9heJcOMuMZdmfnaTpWxK3aztehJVW5DCB1kGB4ggg47PjC
	JnZr937tzTsM4fEUad96ny+8fuplhfqhGzR0HFlwrmnIckfi8y09kMjiff+prNYSC+ngCcTsDXP
	GoKl4MSufCCRYUpqCc7z/719Eq3CWESx6Z50DHz7LuAsK7OaC1lC7Zx+4o4zJZc8PjWKpzw7DZS
	vrphM2yekMzWAMohLcenirOS+jgnznovybN9+iGv8bjbR5AJMvFmUG0/w5cynmyliDLvxFfRLa/
	lVc9UfCum+cJ5GSpR8sy9JDQ3mzAOAHy56Clt/xgc/aDKIbtVlpbXrkk2HQ6hOm1vh5ulNC5RKz
	7+U5QT6K2OWG5K0pwc6BqM7hxADUYJ1SbGgxF2UwSkZtclVNbg9ovWf4sCsw4nhutENTGfszRgO
	Cy95PgANl9heK9DB0XxR7Zi2lzssh9aU5E5ffYvQNO+C/ZAbNnT2v38kFnt40IXfuDKV3VRfpr0
	nB3BwkKYMduzlZ4WhdjBQ2pUbWxwmetdp3Bly55jVS8/3scNwnvAI7rsTUiKS4Vqs+xK6kaHimw
	TMFD1mW4oMbzzxnlqwLHm+pNdqL7h3Xw3HFkICTYCYzxPA7s1JbvzNz5AHFppZ260po2oGcYNcj
	P6FRhC5B6o68dZEBhoVEQCco=
X-Received: by 2002:a05:620a:1a04:b0:95c:5f1f:88c0 with SMTP id af79cd13be357-95c5f1f89c5mr44608785a.80.1798130070479;
        Thu, 24 Dec 2026 08:34:30 -0800 (PST)
Received: from AMD.home.local (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm1324694885a.25.2026.12.24.08.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:34:30 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	"Alastair D'Silva" <alastair@d-silva.org>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Thu, 24 Dec 2026 11:34:28 -0500
Message-ID: <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221131357.2904549-1-wens@kernel.org>
References: <20261221131357.2904549-1-wens@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Chen-Yu,

On Mon, Dec 21, 2026 at 09:13:56PM +0800, Chen-Yu Tsai wrote:
> - Writing 0b10 (0xaaaaaaaa) enables adaptive mode as intended, restoring
>   1.8 V eMMC at 150 MHz 8-bit HS200 while keeping 3.3 V banks (SD card
>   on PF and RGMII Gigabit Ethernet on PH) working simultaneously.

Could we check PC on the Cubie A7S before changing all the banks on
both PIO controllers? Norman reported that with PC left at 0b10 by
the boot chain, mmc_select_hs400es failed with -110 on his A7S [1].
Both 0b01 and 0b11 worked for him.

That's a different failure from the -EILSEQ at 50 MHz on the A7A.
Norman, could you check whether your A7S still reaches HS400ES with
this patch, and whether HS200 works if you limit it to that mode?

> which states that the GPIO groups default to adaptive mode and that
> "In adaptive mode, each bit is set as 10 in GPIO_POW_MOD_SEL."

Which revision are you using? In A733 User Manual V1.00, section
18.14.4.6 gives 3.3 V as the default and says to use 0b01 for adaptive
mode except on C/E/K, where it says 0b10. Section 18.14.3.6 gives 2
for adaptive mode, but the tables in 18.14.6.1 and 18.14.7.20 list
0b01 as auto and 0b10 as 3.3 V.

Could you share GPIO_POW_MOD_SEL (0x02000040) and GPIO_POW_VAL
(0x02000048) on the A7A for the failing and working cases, and check
whether changing just PC (bits 5:4 of GPIO_POW_MOD_SEL) is enough?
PF and PH working at 3.3 V would be consistent with either fixed
3.3 V or auto. One other bank to check is PG on the Cubie A7Z, where
sun60i-a733-cubie-a7z.dts specifies a 1.8 V supply.

I haven't tested this patch. I don't have eMMC on my A7S to check PC.

[1] https://lore.kernel.org/r/wzwsbUKM-fEhYpTIhswvHly5oyuMCPDOExJEWjbSf-OS3Lrwx2H_l9CUfuMITJUK5CyEz4pNojUFRzjDDczUQmX_LmSWwF7DVSceD34XeHY=@proton.me

Thanks,
Enzo
