Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125471;
	b=fbZLPHMdgBIrgdO7v+iXiKaH95OlR0gskNa5vq4R6DUittdLVDgf3H1fOYquHonolCnr
	 N27dmg4meFpxMn0Ecblz6CMurFqfCJZq9TJA+vWyFUgJS9Sx4N43M2G6j4cP7RLoZIBdL
	 C4CWfsxSeNWikBU0W4h89MZ3nbERS/pdnx+RhUc/36d6a8Kg2d9jUQcJrCUv4/ngaTYBu
	 nqKGuXE0J8C8JqYKd4yU09MKFjcaw/PStEwgQfsnn99g3HabFgs5Zw/YYmA7T67KM/ydl
	 PuejDxnP7+op7/v+D0Yy8CD8jKG3zZw4G/euYskNuDaaEKwsX2FhF/cBWgLzYAR3WWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125471;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1TNtJsxe3YKwjVvd/ZNNOnZTBaZe7gacr+iC+USSCps=;
	b=Qjy4WAXT8TSeHZlIkGF+snMXo+x/TwYCPam0ln8IIV+FIN0g6oiOhSOLOm9bjizkVPnG
	 YxueaBIEwssLVnWwAypC/TW7ieQZ1yWtisvSo31173BrD5rlK3BKOWcvmIJ4ONDIu5Rkj
	 NJLC4lwz226tKbWfcaFpStWbgOfXVqo2SmPkgCDx1i3UGzq7eB2MmSnZjuoWrSO3TNieo
	 m3v1Q65jZe8IZzOZ1xLIgumd4jn7YtW0kQY9M5JrtEJjGqsrUAPTc5yTR6HwT2V35q/jC
	 zl94EgBwhOp7+qQF+4rg1ZCeCkIvgG2qQTW84BCt9XePhdCUUGSTKXUwU0DHl1gvqqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=dItjRQcI;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8E3606A31D
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 01:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B8E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=dItjRQcI
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 9A7F04036F;
	Sun, 13 Dec 2026 12:30:58 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125458;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1TNtJsxe3YKwjVvd/ZNNOnZTBaZe7gacr+iC+USSCps=;
	b=dItjRQcIRVG1wmgXpROz7OVUyA8XM082mShOMi0HHNwkjVP3hIrvF0l+ifCo3P0fjRXrMJ
	KPj1PHCHwGT7iA7vNEfFH1KLIBDXbJZ/n+rnBYz8pGlmUNOD1lbJMPe4t2qvwHVwmda/W5
	428AgfaONDeok2DeZ6TtuSrH2TZ4ldBYn44KX5vA65AdFt4zOsoN57EFLVClXPp8+zOSuF
	E7G/m+7LG0Je7yC/Oe/CLgi1ROH0klj2vfS9Z2xNvYQCNdq+JjL7dCuF3EvoPAYb0bN24G
	Tk4unVw60/QhnRBDnEztjyeokl6Z/W9jbHXZty3PJQhk37bLHI2oBBTinyj8Ig==
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] phy: sun4i-usb: A733 USB PHY binding and OTG bus clock
Date: Sun, 13 Dec 2026 12:30:58 +1100
Message-ID: <20261213013058.3204404-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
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

On Thu, 10 Dec 2026 08:25:54 -0300, Vinicius Pedrosa wrote:
> The A733 PHY0 control registers are behind CLK_BUS_OTG. Alastair
> confirmed that accesses to those registers require the gate to be
> enabled. Following Rob's review [1], patch 1 requires a third "bus"
> clock for the A733 compatible. Patch 3 enables that clock for PHY0
> from phy_init to phy_exit.
>
> In v3 the A733 compatible kept the D1 fallback. Krzysztof asked [3]
> whether the device works correctly when bound by the D1 compatible. It
> doesn't reliably: the A733 shares the D1 register layout, but I saw
> intermittent USB1 enumeration failures with the D1 reset/SIDDQ order,
> and PHY0 needs the OTG bus gate to reach its control registers. v4
> drops the fallback. Patches 2 and 3 are unchanged from v3.
>
> I tested USB1 on a Cubie A7Z using two lab kernel configurations,
> alternating six warm boots of each. The previous configuration was
> the stable lab kernel, which uses the D1 PHY setup with a local SIDDQ
> fix and local PHY tuning. It is not the v2 series as posted, so it
> isn't evidence about the unmodified D1 code. The new one used the A733
> configuration with the v3 driver changes, adapted to the lab kernel.
> The onboard AIC8800 enumerated at 480 Mbps in all 12 boots, and
> bus-otg remained disabled. No cold boots were performed.

Hi Vinicius,

I tested this v4 series on an Xunlong OrangePi 4 Pro (USB1 host, no
clk_ignore_unused, standalone "allwinner,sun60i-a733-usb-phy" with the
three clocks) on top of next-20261209:

- Both the onboard USB 2.0 hub (1a40:0101) and a SanDisk Ultra Fit flash
  drive (0781:5583) enumerate at 480 Mbps.
- clk_summary shows bus-otg claimed by 4100400.phy ("bus") with
  enable_cnt = 0 while only PHY1 is active.
- 15 consecutive ehci1/ohci1 unbind/rebind cycles (exercising PHY exit
  and siddq_before_reset init) all re-enumerated both devices at 480
  Mbps with zero errors.
- Sequential 64 MiB reads from the flash drive ran at 31.9 MiB/s with
  zero errors.

Tested-by: Alastair D'Silva <alastair@d-silva.org>

Cheers,

-- 
Alastair D'Silva
