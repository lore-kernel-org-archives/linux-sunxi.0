Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665949;
	b=suzbuP51ZHmY7zSvvRRyX/8Kh1Fx6n0/wJXZxbltEBTAOgQaUfTMB92nj8xgC7fks4n9
	 pEea/LTMT3hMCR+S01jsPNsqPRmptQAd+K0pONitZVFuT00gBlB/8yctJgv2lTnbAWiUj
	 X2OP8cGMuLwWLWL5QD4bsGaIzHqt3hzNgaQz/CtiYhmffbD+NLmHzhDvSc4NZ7SKdz25n
	 toFUFXhYZKHHQgQWk4xspltjxOKweJcJqQhulSpPc5pk7V/3AYHaqfuvOmhP5W5Mfr8oz
	 y6ZUpKyvT2eXSK73JvWUOanSnCT+pdB6weEwZogiHeWAeUW1E+IbJcD7xMk4S8ZV+wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665949;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=tQYPh3R7L04fkYkw02LIhPLDDU2vwX2u5ivXgGyzFt4=;
	b=lwSwCrt5RizGdzLLk0DvOqZPaLmrN/E3zPa5oesywGMwJR8ZpZFcOxTEV5oQYC7SGOnC
	 lFGuj8Xwyeg4iSwjvTmG/QlFrkUrDALBmxx3njwxZwa2ooid6lHxABbduiaUcknFxvoxV
	 cMRCZ8UJIx1J2Tz393E18SiRfzAnuYnOrziQHuvwVja8YK9znNWIbbwZc/c/bp6Ut5sTu
	 IJV8WC4o1V1hbjLksJtWVEmPp5LjxrASi9rsjB+XE0B+5uL3VI9vPaZFcVcBTWmsN9ClB
	 X2a9AcVtcmH3ax49tM+NeBeSsBu0Epmde9N+ai7nV2CxUEOXkWFokmAZpasW3idiyzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbiidBKy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8168606A681;
	Mon,  7 Dec 2026 17:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbiidBKy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 954E31F00A04;
	Mon,  7 Dec 2026 17:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665949;
	bh=tQYPh3R7L04fkYkw02LIhPLDDU2vwX2u5ivXgGyzFt4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=EbiidBKyyLTF9blrHHzqJHBCH8tsnFMfxk+8Nab7Tlgcr4S0DYyHAuejPX9JGtRtn
	 KVNpOABkaPPYScg/k55IOuRdgbWR4ScOIcZpAscBthXgvhWsfteFzpp+XngVIUzjzX
	 W84VETbVT0F3Hxf6y6tK4eOj8gtNkZ7Rc/Z81+3eOKquNALfQPYyZufzRnF7wE3YJO
	 FoRTvfwr6nDx5SEXMS87zJeRcbz/f9/JLfQxE5ezTP5L4uH8HdZLme26GZPY425Ut8
	 WWPad4FCH1aWFtI2cC/Lt9pI+LKJM3EeYOiODoEGisZCpmBOqdLPB6idxkpQKkLpFf
	 PxuLBua8aGxOA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
 Martin Kelly <mkelly@xevo.com>, Jelle van der Waa <jelle@vdwaa.nl>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev
In-Reply-To: <20261203-arm-dts-nanopi-neo-air-wifi-lpo-v1-1-e768313a9e9e@oss.qualcomm.com>
References: <20261203-arm-dts-nanopi-neo-air-wifi-lpo-v1-1-e768313a9e9e@oss.qualcomm.com>
Subject: Re: [PATCH] ARM: dts: allwinner: nanopi-neo-air: Add LPO clock to
 WiFi pwrseq
Message-Id: <179666594736.1978496.1400534021570582400.b4-ty@kernel.org>
Date: Tue, 08 Dec 2026 01:52:27 +0800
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
X-Mailer: b4 0.14.2

On Thu, 03 Dec 2026 23:25:26 +0200, Abel Vesa wrote:
> The AP6212 module on the NanoPi NEO Air needs the 32.768 kHz LPO clock,
> which comes from the RTC clock fanout (CLK_OSC32K_FANOUT). That clock is
> currently only referenced by the Bluetooth node on UART3, so nothing
> enables it when brcmfmac probes the SDIO function. The WiFi probe then
> fails with:
> 
>   brcmfmac: brcmf_sdio_htclk: HT Avail timeout (1000000): clkctl 0x50
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/1] ARM: dts: allwinner: nanopi-neo-air: Add LPO clock to WiFi pwrseq
      https://git.kernel.org/sunxi/linux/c/dddf186b8e8b

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

