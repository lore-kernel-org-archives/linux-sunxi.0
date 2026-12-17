Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533693;
	b=cJinxE39hqW3sf5vcLScTpXCtg9cXoWX+cJIA700FWB4zUE211k0n9sSvoAI7nH6QdJp
	 BAgXtXJwGgg8IVRGXLka/9MkSLA5uMWCeblfPOhuY9vb8Tk9wLy1H4Ah2Rc+37+rDzGSE
	 rO+ugqK/h4t8paDtpdyEOv0aKq3FKUq936oni9MbwZUc2WmK+xOioSGpXl5nLh2J8spVu
	 Hw6TbYHTYftZJrREOrINF9rMItu8qRTPL6/DcdyMam7G32oZv69n3W8eN2AdFp8M9NJwc
	 /sgPMtRfx9q4nTfG3q6MsN6l5+WUbdYR4yPjV9tGMURlWjEB4uhO/x8sgU6LqOOD3AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=8IisWScpWJrZ7ZbEzaoSqqLh83nWcuagMwv3N6n0sZI=;
	b=3ciYoWnzykG3+9DFXqS4HW4k64iLsASM2/H3EWcLUrNbLsk/mQCTPVSTj9QNacwesI1T
	 IiOS+VXVJ9pwrzqvczZf5F8VNHryKl/L2csauSo3vHz73ozbIO+ocV9rsS2HGpVThgS8T
	 ujaAHEBD0zeJWYp5AuKD+wZel+/FCkdmBNSu4h6Yu7hfgoKogWSmK0D2MPBdm6M4Znwbm
	 wlMSNQ7d2XgPAmP/onXGTMBBdQYIckaA5VaXM4h2mO5qbJsZmepltz7ywpdV87OQM0tMU
	 wd/n1PUozKkqfHQblc4tgJCbwz2mnklFd8hY651uwA5LWHMgcHbGno+bfgTb/awV1Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GFciFM9l;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCD4606A69B
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCD4606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GFciFM9l
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so11308595e9.0
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797533691; x=1798138491; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8IisWScpWJrZ7ZbEzaoSqqLh83nWcuagMwv3N6n0sZI=;
        b=GFciFM9lxOxdqOPT8wWT9tuRaqD3E5E/cgMvZlZwTwMxed9sH4EeSvxJMK14Mc7Zwz
         ClfPgEZrp/E2bO8wG/JUiCEce5A9cD5X+cmbOIm7mz1FqAObOv2g7pE5K9ZaLDFhDLwO
         Vgd2XEKO7EZ1YgrugMBmS3AQGbtV7zfnegUrRBGCYCYIoKh7jZpg8dEvM+PjE1CWRKLt
         oow22P0HAG7j8Gbx/JrkVOOYdEaqQjNeHDSbzJE1No5vF3nDcjk41qg7hHTcFgxTmYL/
         SDDu8HLg8wdjpgCKmpOF90z784JMEMOn4wNHeA3iDNcWYw8xIXO2lXNM0qwtlnjxry4N
         Er6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533691; x=1798138491;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8IisWScpWJrZ7ZbEzaoSqqLh83nWcuagMwv3N6n0sZI=;
        b=QPi2QAiTvH+vGJw6arQmtwFxTcV3Y5yFhZOT/tmUulsC/2TPOLtN+IPQCivkGwvINL
         T0lzmaSs1BeTmVORXW8lZYRbPhmDtJYesLXUxQcxRxeaDyKeLiP00kQIc17KQkwvw9SQ
         RGCirjeM/soq6AyaYtVD+Weli2E4i7+y1dKtOCtdg+gfDODA5ehzs4LmgZ6zqheisof8
         IGEupd6j48aMqdhp08sz1l4ncTFnWgx2uZlU+/zkEqE/wFkbSlrJxjwyechE9zDUEMM7
         ovzxGOdOJe7vy1HubNIwjEKWPdRao8h7MZGCKN/ctl4zILowhZ7glJ33wX3gs2yVJLxs
         TUng==
X-Forwarded-Encrypted: i=1; AL+hErF4XHE/6VIyX7yHZQhcB6QJKrtwJMulBZX6mlgb2jnLt89x5RzSXlpoE8acyUmArEnSAWEdYSXKuzbXAA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGjcwJT3Wavq73XSE1GhhRqmUAtn07FmOOk2n73QzoKfsdXGi0i
	bkKFn+HXUnSDF1GExkZN30s1bT0ZaM0E7sgKXxNH0OJJFPTVTWizIPjktS0AYHKdWaE=
X-Gm-Gg: AZFdTZcCVBb2amfy0hbtBXw2Yd8H7/RcKlDaJfXdjvzu3sGcPWhQmIoEeI9/3DrZL1B
	sfJznq5uRg9jufBL9vC4G9P5LNyE9TmW/C+OXwDPL5UdivbLFCLz65wj0hAjwXUsoMj4a/V276S
	JBl8qYlnuZ0RxmGq84orf2LlWDmmTGKwAT+IWkBH8kzbkTGWz6DJfF/PbeD/Jn5A9+JggKEhkqP
	+CaXqQKOBYy8LE4cLAgUdUUI4tl4yIQvaPq3v9idO7fp3SfNzE+l8zTSevULmZavqcdFpxa7IGl
	U2oy1bcK1E5Kgp6+OHEJKkt4+BFcXZQHs0OEkcyCewPK5MwcpCpTRnDazItsipyqfW+s+uzlArP
	RpNFWnIZHJN/iI/kA3CTxTE8mqqBEhB0lD5J0jaTPxxT+qsr7Io6TZ7NgMKUAHfTP0Ps5yOlIrd
	ASN2n8NyEM/5xokbFc+6Aw+3mHnuljqMfRbJItAPoc0moKnkH5gLose9OJ9R/ZKko8jcalGVHYy
	QmjQAKo/Cd3whWMLlkeHk9jrP/QxtPkCzoBMmo7zGFxWgO3zZEgpIbD7jTPi+UMsbLahqBR2skB
	1SyUf45jG7lumzOWNTG2px8f4ooKb7NoaKHEOg76EDfIUrKjPDjU5xeS9j+g4h0AERtB1UQ=
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr58796155e9.15.1797533691362;
        Thu, 17 Dec 2026 10:54:51 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm6367189f8f.5.2026.12.17.10.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:54:50 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Andrew Lunn <andrew@lunn.ch>, Alastair D'Silva <alastair@d-silva.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH 5/5] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro:
 Enable GMAC0 Ethernet
In-Reply-To: <9d53ad67-33c5-4626-b98e-98c86393ecba@lunn.ch>
References: <20261125130613.4191841-1-alastair@d-silva.org>
 <20261125130613.4191841-6-alastair@d-silva.org>
 <292b18e4-dbad-42ba-9f1f-cfbe2af52148@lunn.ch>
 <20261125211335.719843-1-alastair@d-silva.org>
 <9d53ad67-33c5-4626-b98e-98c86393ecba@lunn.ch>
Date: Thu, 17 Dec 2026 19:54:50 +0100
Message-ID: <1jpkuz3fgl.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On mer. 25 nov. 2026 at 22:26, Andrew Lunn <andrew@lunn.ch> wrote:

>> For v2, I will switch the board DTS to phy-mode = "rgmii-id".
>
> Good.
>
>> and drop
>> tx-internal-delay-ps so the YT8531 PHY provides the standard ~2 ns
>> delays,
>
> Good.
>> while keeping ERXIE = 0 and setting rx-internal-delay-ps = <2160>
>> to compensate for the RX clock phase (matching existing dwmac-sun55i
>> boards).
>
> Not good. Please fix the clock inversion. Since this is a new
> compatible, there is no need to preserve old broken behaviour.
>
> The majority of boards should not need rx|tx-internal-delay-ps. The
> RGMII standard says there needs to be 2ns. phy-mode rgmii-id means the
> MAC/PHY pair will add 2ns. That is typically all that is needed. 
>
> rx|tx-internal-delay-ps are only really needed for badly designed
> boards where the lines have not been kept equal length.

Hey Andrew,

First, thanks for pointing this out. It allowed to unearth something odd
about this SoC, though not really in the direction you would hope.

Here [1], I was telling you that the PHY strap should have put 2ns on
the Rx path but, still I needed a 1.8ns delay from MAC to make it work.
This was not aligned with what we were expecting.

I tried setting ERXIE = 1, changing the clock polority, which is
basically worth 4ns one way or the other. Why this, on the cubie A7A,
no rx value between 0 to 2ns work. I pushed to absurd values and it
started working again from 4.68ns to 5.58 (maximum possible)

I think it shows that the PHY on my device does add the 2ns delay as
the documentation says. This SoC, somehow, needs a total of ~4ns.

I don't think unconditionnaly setting ERXIE = 1 would be wise. When
a PHY adds the 2ns, like here, it would put us in a tricky position.

We could add a 2ns offset in the driver, so the value in DT make sense
but we would have to make them signed. It seems simpler to just accept
show what the HW needs (1.8ns on my device, ~4ns on the one used by
Alastair)

Please, let me know what you prefer, I've change the driver accordingly.

[1] https://lore.kernel.org/all/1jecec3xnd.fsf@starbuckisacylon.baylibre.com/

>
> 	    Andrew

-- 
Jerome
