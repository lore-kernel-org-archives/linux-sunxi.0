Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813955;
	b=SAegFj3xgP1wf7QXK6nIWLfG6/vQEHnVvGJJONJ46z1kWVRHiZegM1aHX891KodduMqD
	 kq2+2gp0IghNPMX7/6FR8GvASkCr0bgVXFNGj5sSbatKweKI9nNLruw8uCv/Powh58eBC
	 Wu1UvhNx8cG4OA1i/mtV9p7/7OBsCp5Y8m/DQcwOouNHH2Ew+dXfv55lAkNT+m63GD0Ec
	 QZmR7GHLIgwfQ8+UBfH6PGFCIw3s6UDFzQcQn2XEQ84fzbOC8xPgYn0rI5CrVD7MKoKWY
	 hvHG+/IdL2kBOjffoGtDMFskK1++/2E66U+U2aCBT+jIEVbDXygD0B3tz4jaavFGZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n+d5HCL5JAhiFCaJ1UFcKP76GmLUb/jl6jLW/IwRbIQ=;
	b=JShab0E9R4A7BvmAOqnt3/LvmJKsBSonQgrnnvVCSUBi5/l603B2ewTrFOrME6q3pX+u
	 Kd8c1LYpcb1ODdSWfP2qnZeXYvlot4zgoaUMMfjklGoG673HqKat1RYcBTDDRYicAKmc+
	 3altDL2G4WhQidq3X6YJSxh2svdEeuU3k9w3PWwN3sJB1rfO0289gauv8+13+AqsMo+xW
	 FQXwRMfma06BRM77hwZ/PRX90QLEhG18R8CDsUagFOiWyMLA0mkl12SHyIK80/JekNAXS
	 ViLdl/sK4tfEQMDCuXrJsXkYEvrWfpbng7LI/vCwlGKF4QNasotDO/pAY0toz0fUEBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDQ06T2S;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CE7606A332
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 00:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37CE7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDQ06T2S
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso2558051b3a.2
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 16:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813953; x=1798418753; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n+d5HCL5JAhiFCaJ1UFcKP76GmLUb/jl6jLW/IwRbIQ=;
        b=rDQ06T2SMzhrtnCf3GF2uaR8SFlO6wiwXBIAmtgrjJxrrDYQIkx+Ajzn6HE4+X5ssG
         wJXhvXeK1wO6hVAlaASv4v+3MvGBqRE27eut7V0Em3GroDXFn1hR45zPPnt70xUz+OI1
         PZYUsQ6FKiDxv45fqDEPrzmFErmMfOMcAksgwQIViYPfpbcS3YVVD8ljae0vNLpNs1/Y
         a01xe59xcay2+2xxdOiUsxpJpO1yiMPE2uB4lTfXkpF0g+qPuWcl2vnrw1doBECnxh/J
         00Aur3KgsIleeTIVjF8c72HgJHeQrK4uVtqC8FFi9oNHr3E7xeh/POqqAehM7ouFahvU
         USKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813953; x=1798418753;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+d5HCL5JAhiFCaJ1UFcKP76GmLUb/jl6jLW/IwRbIQ=;
        b=oAgf6quUIMDBOkDlVFYA6hStljVE/mkRxZtydJ0pUFw2uxIiJdhHV/NQ4pd0KgxWzA
         ANrbF5FqEovMv4Lw+sjlLg5YOXvBIgAESPcL4ldaJ8xuCJ5pWA4hC6Y4nJZbT/So/HsA
         F7V7zgst5xdfCaEzCyRQigqNKU9rrY4/CfReW8ITrfDZyCKhmDUggpz9bu7Ir3zT8A6l
         8I0Mt153DqsVuTA72ovdu9QiqYLlUpyOGuyl+UbOEjYy0qjZVQoLeGMG+J4ogqAXyeYX
         XxJWhr95LncoYJsSvW2bmqfqFW0/gkzfyOjXc871sqdmEYJufQ5RsoORUWxmrQIeENbZ
         ALXg==
X-Forwarded-Encrypted: i=1; AL+hErFDVQBEwQ/7OMzkwjYYDNSGvcvvdhx7SYxOZN/BWd3/GF6D6F6MHXTv4pNg5jTePkNgGgOCrX911/3BAg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFUImYpzjRY7IZaALnlsg23BzTWxkF1KgKuwBTh9hmGqlNOHTYU
	yZIcH2vKzDc9XHUhKzMmwoyJEfOYgBuvoY81Alr8c0S6zf/sVRob9IyC
X-Gm-Gg: AZFdTZd5BxfdLApQ0WzGnEQYhjMB2QfvWpRVj4YxYEofmOATbdvnOjcc94mUrnjvViD
	VyZZFvV/I7E4t104SoFjS3vGOC5XkI0sr1ZPXHSLWJsU1oVaW9XAgGhPAq7Qj08CwEv9J4ReQ5R
	AEyaFccl5P4FZvXDE/zgOOQi82sckCMSHfet7FV3cHW96qo+KvzwY2XyvVQcyHYVjY/J4/8wBBt
	O0kmRVwZ+RwG1fONTfPfy9/HS5UqG30lNcqQ6LaI6jhxczwTwy558c+2zMrj9mNPNE8a35/L4G2
	szgYUKbhfxGyDA5ltco0t/iCwLr9/kbv1JY1UoRrXPgM0ZoNnNUsn+Nug5H967ThCLf3DQ61+2w
	hx3WWg17pWJQGQgDpQa2ZkD0eS1D4sVKIlmt1tkZpRbYwVhgkiwt9+RefVGnu6tnfYldILnxmEc
	juhxyBGCxy+5tJIzcpGNIgxBksgdNL8qEg+9t0Ylro2sp/0zaf7LfJeeHYVVD6CneQlCG8w3Zy1
	svgUxmRZQnjcTrIIZFDS+18JXLny+pXnPTKbMKHVpk3YHt9cnvnGLvqXM5nn46VCXQEEnYll5ep
	efMJO8ZKmz01lF+U350cV6OAaryjx1TpJ28HsAK2qubtqR5Z6Dljdc6paWyNCpQ=
X-Received: by 2002:a05:6a00:4286:b0:8e0:8606:43d0 with SMTP id d2e1a72fcca58-8f2460db97dmr4018010b3a.47.1797813953492;
        Sun, 20 Dec 2026 16:45:53 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:45:53 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] arm64: dts: allwinner: add WalnutPi 2B (T527) support
Date: Mon, 21 Dec 2026 08:45:30 +0800
Message-ID: <cover.1797812116.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds initial support for the WalnutPi 2B, a single-board
computer based on the Allwinner T527 (sun55i) SoC.

The first two patches add the WalnutPi vendor prefix and the board
compatible; the third adds the board DTS and its Makefile entry.

This initial submission enables only what mainline supports today:
UART0 console, four-wire UART1, IR receiver, microSD, eMMC, 8 MiB SPI
NOR flash, GMAC1 with RTL8211F PHY, the USB 2.0 ports behind the onboard
WCH CH334 hub, USB-C peripheral mode, SDIO WiFi, Mali GPU, RTC and the
AXP717/AXP323 regulators.

The board has an onboard WCH CH334 USB 2.0 hub on EHCI1/OHCI1 with three
downstream ports wired; its fourth port is unconnected. EHCI0/OHCI0 are
the host side of the USB-C OTG port and remain unused in peripheral
mode.

SDIO WiFi requires an out-of-tree AIC8800 driver.

Display (DE/TCON/DSI), MIPI CSI/VIN/ISP, PCIe 2.1, USB 3.0, the PWM fan,
the A523 audio codec and other blocks not supported in mainline yet are
deliberately left out for now and will be sent separately.

U-Boot support will be prepared and sent later.

Ready-to-use images can be found on the Manjaro forum.

Based on 7.4-rc7.

Mikhail Kalashnikov (3):
  dt-bindings: vendor-prefixes: Add vendor prefix for WalnutPi
  dt-bindings: arm: sunxi: Add WalnutPi 2B board
  arm64: dts: allwinner: add WalnutPi 2B board

 .../devicetree/bindings/arm/sunxi.yaml        |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 ++
 arch/arm64/boot/dts/allwinner/Makefile        |   1 +
 .../dts/allwinner/sun55i-t527-walnutpi-2b.dts | 422 +++++++++++++++++++++
 4 files changed, 430 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun55i-t527-walnutpi-2b.dts

-- 
2.56.1
