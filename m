Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082926;
	b=cNFtszdpr0KcqOwov3QmoUCqu8i96EpWG1bGrYpDT+fUXOKz0xlGDa8ujON9NcMbbh9G
	 ek5KygCi5FhOEW0OeMCj/9WxNOyNwNUPFp6l/utOcOGuLBvPom8jTs6OGFqAwfrWCA8zr
	 ESL8Rwpgv5YNHn95DyNJWA8pnJrq7SN3LWd3VfEaZvxGDxU8ZYpvcRJMkmZGo6Iv4cxBo
	 9KR41ogDjtfXiBWqxSn5oa0cAHIcmAN5UpnDqcO9W7qymlMmLOil4yBz69f6U+hC199I9
	 cSC1eifwyIVgEN54qdroFZNnLue/TF93LFyQAfojSZZAg79d49dhwgGRuCwIS1JRW8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=E+EuA6aBKKzq97qinY7SYeGe/SlgplcB/iLX3pxCURM=;
	b=O7BsuC4peLTZcbi+Re/TZHJ0CEQYOMzYBRouJsRV+MaXFZQKshZgZBmN+toh+jbby8Fv
	 Ce0F4eGKNc8p8b6dmoZ3nFRmgISoKQ8XLrEhqRsjlUUR+OnodqTEoJOcqle8Zyon/ysyC
	 XuMAh7YpnNZWg+zLLCNd+4miltwfHFoj2av/hULNJc0qSi413/f+2h9RhLjMo5mWG2HSk
	 3vMoG+1ZAzemhH+adrmftAfovj3BEfrqCzFVqPQwXZ9lJVF9pBkiTtYkGVSqflYzBh5wE
	 e7oEwptdPq642eoNvBkgB86PHQ1I/TnCW8aacNmW96u8Yswjtc/PwtYCsbm8GrXW0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQZFKIPZ;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F74F606A320
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 23:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F74F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQZFKIPZ
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8633b750a12so4985237a34.2
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 15:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796082925; x=1796687725; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E+EuA6aBKKzq97qinY7SYeGe/SlgplcB/iLX3pxCURM=;
        b=YQZFKIPZjr4Vp2rcpswGlu17PqS7Z39Oez8lEh+k3XVR9iMYSqxBxBl8S4FXt1JTrU
         LWAsAkBot5SBHQ7IhvQiEQaQrUR3+fl+h5VtTcKDDs2Ag8Kd5sDcYXolIGHH/RxesebS
         QENH35c0+5eBH/mXifi+poD0J+q9b7SQSxxaHTdtEXafLoCIsOVFlW4EZrchDGVbX2Ga
         V31/+q+hzoZmIxxSY3hp522Q7+DdekFt7nZcwLGGUqJ3qIYQFS89pE5NfemyjXhf6Der
         bXHBohCSQgxqamDIsyh+GzTb0zOFWVXG8Dk8eHI49UieWFK1sgO9Q2gSraL1NU5HLif5
         9V6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082925; x=1796687725;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E+EuA6aBKKzq97qinY7SYeGe/SlgplcB/iLX3pxCURM=;
        b=ZiTyJrj2Atcyh7u5wZ4KhQPFW2qDQe1TtbJc2agTfEsXbOKSuWPm/6Mn/7td2F49p6
         8fliFHs6eP3lsi/IbXIzRKXBYBV+b1g23iXnaJe736E6/rmILQYRPQaa/twixuyLIbH5
         9GytkY/JW+V8ccV+FBL2yUeHQ7gyxlq55iH9y0p+oRO/XB+W2c/hyqyZPQVmhhEnAuKD
         srTsW/coqUzSS/Vnmen1VELlumQZU48seREEvoilUoJRvngrDivPpUSOl09XaGfg6n/N
         HmPYljbC9JDCmLWAlGabWazGZhNqRv6mnUzg+/RYqS0JRQh3TAOW8JTN5kuDcsV8fHLh
         9caQ==
X-Forwarded-Encrypted: i=1; AL+hErGvDcmvRBNcfPvCHsTDrvadnmyyUSEgZuNElXvauKqRVdRBkevTNvgbpWu4SVLabzGSJFHFGAY6vGWJzw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+pOHfTqrTXiI+F9Hk9nDF02o84sY2XvFdcC9+DcXzehz9s8BOz
	g//Koth83fNs9qzH23OA5najSI3KhDXiQAq8up8riJte3R9dlAoDNYBW
X-Gm-Gg: AZFdTZetPD2vQEXqt0YteUIfQkUFKFAMysA2EOD3PpxilL8o3iiXVtvUUQ3x/0KCtie
	PFMWFlJz8RkycCQ15BE0kKSo30ogZHBUrLDDGTqXLIA8ddpaaZEHVKJGWMd/YoGZq45zDocwT8b
	5uEo2XejeN/qtIFSguvzyPsd4hSFj5MnoDZ8w2h/07z0LcbQg2+GkCIlw5qTzHGGrUKUpIXvO7Q
	zrkglaeJCSYE03UFJXkLAJeHys1MoBRFioX1ezHWDYpYgzUEZt2ks6++yu1M9Kb6sgaYlqgRc/S
	wHBpLVmm4p/6xWMt10JeNJIGXlIYaQoBbY7qPMp7GfwQZ6cSdI6mj7M0O9dMeZYjTVhKgv2OHI0
	AL7mGDKwrxs+HLTXbQ9MkdLJVyMH98xT9QtizwwsW5jLcGuQPM31Qz5mqB8wodvOkgYztgSvT94
	r+wdv1Hr6C4FzDHf3vcGiWHurmbSiE3pEf9RhvkWqIhd6xqozB85uwoOluatRRlQ1KOp1E4QPgK
	hN9G+fObNKlx9hoiOf+d0M3/A9h4u+74XwTgeYQ9CNZnpTd2a6a2nZJKWkoOo1AVHjDce/JwkyR
	cGlowH32qZ6PraEOH35aKzTkrSau1KhrC9cVshggwknx0OJ/Q/UND5kpiIsIuCeOzZH2ObWKXSh
	Sq22V
X-Received: by 2002:a05:6830:2709:b0:845:156f:58b1 with SMTP id 46e09a7af769-86315a2d8bbmr35501184a34.24.1796082924987;
        Mon, 30 Nov 2026 15:55:24 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6d8sm24144680a34.10.2026.11.30.15.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:55:24 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: dockseed@proton.me
Cc: Daniel Golle <daniel@makrotopia.org>,
	andre.przywara@arm.com,
	jernej.skrabec@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v6 2/5] arm64: dts: allwinner: add A733 SoC description
Date: Mon, 30 Nov 2026 18:55:22 -0500
Message-ID: <20261130-a733-dt-v6-08-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <jnkvkeEaQj2vKU7QG1lBqq8HVnuERMCGLEfvfOF6jNJ5nil9PzhfwQGgJNSGcFBl8UUyGG0J0e8vFYEiweZ0PMeLXRg7lSX-6uPWoq11114=@proton.me>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-2@gmail.com> <p3YaXlLJTguQBGnWyMpb1w@gmail.com> <9ab5f851-1b56-49ed-bfdd-46abdbdda1c0@arm.com> <20261127-a733-dt-v6-01-reply@gmail.com> <awrsYdpvQe15l8KX@makrotopia.org> <jnkvkeEaQj2vKU7QG1lBqq8HVnuERMCGLEfvfOF6jNJ5nil9PzhfwQGgJNSGcFBl8UUyGG0J0e8vFYEiweZ0PMeLXRg7lSX-6uPWoq11114=@proton.me>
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

> Enzo, the mmc2 node in v6 has no max-frequency. sunxi-mmc sets f_max
> to 52 MHz before mmc_of_parse(), in linux-next as in our tree. On our
> kernel, with the same group but without max-frequency, the eMMC ran
> at a 50 MHz card clock in HS400ES and HS200, with the same data
> result; with max-frequency = <200000000> it ran at 200 MHz.

v7 leaves max-frequency out. No board in this series enables mmc2,
so a higher limit could not be tested here. Without max-frequency or
HS200 caps, the controller stays at the driver's 52 MHz limit.

The board patch that first enables an eMMC should set max-frequency
and the speed-mode properties together, tested with mainline
sunxi-mmc, which masks HS400 today.

> Not every A7S comes with the eMMC fitted; one of ours has it, so we
> can test the mmc2 node of the next version on it.

Thanks for the offer. v7 keeps &mmc2 disabled and only adds PC0/PC1,
so testing it there needs &mmc2 enabled locally on the eMMC board.
I'll Cc you on v7.

Enzo
