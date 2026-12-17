Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501695;
	b=Mo0BpvyslMraNntK5r1sE/I3POYXOqRCVhgqZerIGW7WGvHct1ZNzszU7ZwwOe+X/DZn
	 jnh2KKbHEw/y0w6QmzsZMENzRkPcpwgZQ6irTx6JL8WK4GtPAZrtQSoUSRAhsWkFGmXMC
	 DsWhQwEIM0nqUPrTJpEYenP3eug0Vf1crgLmO+x4PFWavPdcLIXBiVhzvLv29ZukbCnBm
	 kr47OQ0SVZLrR2pycz+V1YcqIdGfV+qFlfZWMJvAFp+Gfqh9SbFDTZI0LiXtlICFuFycG
	 YyGUBHfa6UrivhgXn6DqPFcn6FkEvcIrahhBro7Y/wb07Ys23pR9Jk63nwaZF2n4Pag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
	b=n60sO6AJJ4dJpv7cFeOEQ0nLXVjfajpfCvpW9e8w6wIYLtdCUxDp6lhp7poqAyvrvdie
	 2lvYwNtN053EyGTNmjInnGaZDVD9f0bupbTU9KqnbjjPN5ebM4cwnuP3sd2hUuHhfKPi1
	 sXtGfJtvdx2cLqCWifGAD/UemCxIHBesCCgXBg25egs+41z0ORMafFRee9LoXefvY9AzS
	 joeytTKeHZpNTikFf5stcO6UIuDmL9wnHRWDo6InpDaBhpikoTIjyyF2B8VTMyCOePT09
	 SiwglcpbZ+65+VOWh0X3joga4cG3rpQmc4x+LuryWUsyUT4wqczWh27ZubSRCeG0I1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1qNcUBL;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60651606A31D
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60651606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1qNcUBL
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6026885e9.1
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 02:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501694; x=1798106494; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
        b=g1qNcUBLVimtAExqxZM+b9BNeqC8ODMPE4j15l87rE2KdT5apCpWwpn8LzF7Z9aQpZ
         6RcNGBPnt8Vxj3WxPGPWfDEOc1VW16t8d3Yuf7PBfWMNDy9jRxEzUr0rxmEuWukolhzz
         y1u2aWyh+9E/rVL8Ev6tiECI7nI8whLDlsvhVfUdcWqn8c8m0S0R0sAdtOGd/8Oelo4/
         1PJATVATMNT0DzBYH6/8OhxVvkoKOpIv9S91Sluo7yXrjJc69KHJ467chHB7JPb6du3W
         HtJUJ8bHKgvAoD1J2GPUREDrP3Q6TtkP7JnhZy5b1T9NQ3T3/e54vsUnFUl5FMH5nkWV
         VDbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501694; x=1798106494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
        b=djotyjBRkp2/4lb9E/aSsFmyHZ85WYmqJaJ/FVsGyEfo0E6TUw3JBU3BrqbOSJkYQJ
         ttMNwTeu/gWK9YXMdBehRuiWQqhwZs0v3z6IrkEWvQG9T5td9RvPsiiYKuOedQT812Dg
         D0R3PONA6/CvKQSDv6g70dqPxOmEa8+JYYJoZpsSK0uD2FzlB8MDqGl5aRaEzPRh8rNX
         cMXnq0D3BM/UEApq5WBfWphnABrWGBHNmZ8NU9tbckmT/OlfoVfurGJyDJz+buU567NU
         +nT1PpINOioZ3yxOxTagajg4DqqV6djN64qohus0R9hVYkxaYKmckWjZ3T/8jAoLEGx6
         m39Q==
X-Forwarded-Encrypted: i=1; AL+hErFj84h2geshqc4lYYfDNNUW+MD4pjKf7obkOK5QACFXBTT/aBtK0ZQzmAkQR8+8MVjtYQQsUEtv2j796Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEGNrrP7pkdmzRwIoE428wfPrEh+NoR/FPZOvBGaoxSUSDjIuty
	MjFSYFgnkk7pj7a3100ynpWwWuT/gdHZ9bRZr5D0OdDRpeBSJhjvby8K
X-Gm-Gg: AZFdTZfhLKnJs/LtNzO8KWvGf2BPTYHzGmp0HczOBwIMSDlvscq5dpunFkB24JVeZoS
	suhMN6yPzUCqvLGcxzXW8lNDPz+v4//boZpoYn55I5U2eKSEAdLeKYmt17gLzWBWTjtLuar1uGG
	5fUOkvevETwR8SiJ8eHZHZ5twaH3RtcCHtViDjnZ3xbPFc6wVlmZVxolQDBPr2TAMTrqLXu6HDd
	By+QDGu5RXKZ5chkjoM1eqaowjbE7I10ag1LS4Pw/T7Hnw1R8JtUToHXn9fDBGPaIotxOW0+B/9
	HHZ778pVfQTly0Yi7MeR4fllYXPQC/NizdvjBgYFGJO7p2oz07hkUE0VT4fobrv9xNmHMwMrOtK
	o32sFqRiEX8esU3C3iKmyRWAZxK6UuFuc06og2Ntq646lUVXpuvxu7Cc35c3OPHLmfMGR+P8Pd5
	0djey+1mc4W6wjOBaJgos7pQQID4/lzvXNock9mzXRx+j6T0hVh0cifD7ANvMCL3XVtNMd+HlU+
	IPtM23Zd1krymc8UQC2vY79YO5sjs1465oCtps2LnY+zVCYrQ7N9jtogi3BGUYtmbzl/pIkyXu0
	PmdmBtbD+g57+pjFjqy9tjvxR4v8cYWlmFDhov1gIuYPiSHA+Be8fqSxn8R5g1BQ3x3aVmpu
X-Received: by 2002:a05:600c:4f45:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bd9df46e2bmr23867065e9.3.1797501693673;
        Thu, 17 Dec 2026 02:01:33 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:33 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/3] serial: 8250_dw: add the Allwinner D1 UART
Date: Thu, 17 Dec 2026 11:01:27 +0100
Message-ID: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register, so 8250_dw takes them for 16550A ports with a 16 byte
FIFO. Their real FIFO depth is 64 bytes on UART0 and 256 bytes on the
others.

Like on the A523, each UART reports its depth in the FIFO Clock Control
register. This series adds a D1 compatible and uses the A523 setup of
James' series [1] for it. The ports get their real FIFO depth and the
RX trigger thresholds that go with it. They stay in PIO, like on the
H616 and A523.

It applies on top of [1], which applies on tty-next with patches 1-5
of [2].

Patches 1 and 2 are for the tty tree, patch 3 for the sunxi tree.
Patch 3 needs the binding of patch 1, or dtbs_check warns.

[1] https://lore.kernel.org/r/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com
[2] https://lore.kernel.org/r/20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com

Changes in v2:
- Read the FIFO depth from the FCC register, with the A523 setup of
  [1], instead of a fixed CPR value with a 64 byte FIFO for all UARTs
  [Chen-Yu Tsai, James Hilliard]
- Keep the ports in PIO: v1 turned on DMA, and the sun6i DMA driver
  does not report a paused RX transfer, so 8250 drops its data
  [Sashiko]

Angelo Compagnucci (3):
  dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
  serial: 8250_dw: add the Allwinner D1 UART
  riscv: dts: allwinner: d1s-t113: Add UART compatible

 .../devicetree/bindings/serial/snps-dw-apb-uart.yaml |  1 +
 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi    | 12 ++++++------
 drivers/tty/serial/8250/8250_dw.c                    |  1 +
 3 files changed, 8 insertions(+), 6 deletions(-)


base-commit: c9d71c8cb21b7b227b736b28cb318867e0474f79
prerequisite-patch-id: c1aa5ee913301e746afecb6ff3d083cd62f67351
prerequisite-patch-id: 99401a13f5c91a3e1a785eded1488c1d07248d3b
prerequisite-patch-id: 7b9f7e053253af698ded5f5a55435353ddfcb35d
prerequisite-patch-id: 70ea245e79607da155b6b6b7a61a56c3c3fbccee
prerequisite-patch-id: 636f59cd05673dee0810da9127177307b13fd48b
prerequisite-patch-id: 49d0798ea5d414c232b5e9d7dc437861d95d33e4
prerequisite-patch-id: b045b718508b28af65a4339576477ab4e5f494e6
prerequisite-patch-id: c3b9620f2b5058b29c89046443dc98c92bc9c60d
prerequisite-patch-id: 693455c616e4cb5955cb774302abfcd7d263b613
prerequisite-patch-id: efbfd5e01f6e18f4e5e5693e6857bbd239b56d79
prerequisite-patch-id: 5145c7bf195abe42d253921ccf99a2aee4f9faf6
prerequisite-patch-id: 4ca9b93d4030f1677683b281ca4272c2a4d9b4d1
prerequisite-patch-id: 604f65ba0efee20863d84e69485cae0d2c561c8f
prerequisite-patch-id: 463b5327388bc4304fea789b6d6dd2eeab841332
prerequisite-patch-id: 4496c7c796a3e559cae2c5d31554e4dc6b6f1fcf
prerequisite-patch-id: 79aae106d8b7512438d5916ee23982fbe79f2cac
prerequisite-patch-id: 5a2646c71b1d11f22a8f7759cc43a8cb75f8367c
prerequisite-patch-id: a69c14d72ec7a71e94f23f1910bbd0fcbfd9ac4e
-- 
2.53.0

