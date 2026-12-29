Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546520;
	b=kdLx6RU9OvKbBGFMUgvjK2s98N0g7noQ0GrbBYAPd4GjKzKNGJgfY3FXLs+JT0wryuKT
	 ZNSIj+oiv1gxUe56pLXFDIMeV244IArH/F59K6pvbmFjQhoV/XcVtVCy7x8pgos9u4wXw
	 zqBEkCT6KwWZPjtgTVJLA1CljtMe407ONkE/g59slB1QmJ6kxbC7Xql1E+NVJNS8GVviL
	 NOifAsCuyd6YECw3gWeD2cQ1oe9EW8ryHmaOEwQpihRbMHkQvbPlOfEKgx86n+29LyV4i
	 Q9zDJBru36jXS17mnye+rziLHzfyXUAogwgGF0SQgO5D9+HDIN9vzdA8NswFk4HzwQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ULUJcZ4XAowNYRAFWhbyqEFD8zB8E+NtUWwC0wlZy7Y=;
	b=4sKZnEgp3h7Td5j7kle5CGJIMIlaWOnrxUCkuScgEQa3whtMo8NHvgtLu1hTclJ4ZQRa
	 3KuEwQW7uY6QkkVC/rGhDKabgPCdta4IhMTdSHVNGVHjNaXgsF8F+6dD5cHbJvp44KePG
	 1PCIdOMzGQTyU+Q0k+Z/ku1D/aej2xwFBe9XcnSQhSx2/zfsFvB6sc7l9CVDbwtnHUWBI
	 Enoru+ZNED2BuwDPXsCxJH2E6THwvq9SItxyvP4VF/RzpXpsZ3nZfZksnYTbnEW3aB4Vz
	 FGlikMEHqD6cw2f7vFAHWCzVzz5pWh0VZZS7mqhUIfVVrR3c+TinXResIP+EFTH6loA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gIz+ZLZl;
	arc=none smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A12606A330
	for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 12:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A12606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gIz+ZLZl
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4f13d8d6e62so467722f8f.1
        for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 04:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546519; x=1799151319; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ULUJcZ4XAowNYRAFWhbyqEFD8zB8E+NtUWwC0wlZy7Y=;
        b=gIz+ZLZlg1bqqs4mDe8Rgmcwpw/pDpTn0rd2BjstLU7DV2ZOdp85FgTVp178llDyKb
         idnTEyi8ITGa/d0YPpmw+jauYLf/cIPe0UFhgxhW5RL3La9eur56dCsQXFsFpxm2QnGN
         KvsUnpBAp3QvrALwq3CXluwZbHX3AuRRu3vWD032zCmjiMz4BQq2I+2iR3zAVp0BXU1r
         ff/pTqsREsVltS6AJQFQyttrE+QZ/Y3OT8JSY9QMQj4EqW7yScaDHcSKFGrtRCy5GwHt
         NQuXjp4WuOU+hZWFvNISgN61XiCCz6tMr0G35c/+Ks2fLs6l6fKjybm/dvdAgeAqO6SF
         3TaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546519; x=1799151319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ULUJcZ4XAowNYRAFWhbyqEFD8zB8E+NtUWwC0wlZy7Y=;
        b=gaBkDdKRQRt249/ShEwROBOyCzRhRmwb43BiXlCqZMtCiulU0ru/1m/qyAhaRCeO1b
         DPoIv2J0uwULn2BHPJSHtdTyhaMCmUoevEprNNsd5AxJj9pkGWPrNX674dAX5B8Jmg/A
         QDjuRTsaQzhxjVO91v1eRVwOS9+u2anbbme4WKOyNWIvi5w/MnZxqJOn+lXT3ROFu7QV
         ihLCeUU79R2IHAmWK/Kn7vNGUS8WyCYlUh6JEfmRPCz66lbX+weSnrRFbtiwPGZsF0eN
         G/ZYjmBbX2wpa+CX2Uqx+xTFLtYNGmYoPRSwoKd30UfYFWNdNK0R1Eig1k4ySNop5ajJ
         lmig==
X-Forwarded-Encrypted: i=1; AL+hErGN3aLTrriAm2/H/EyKoNJTXb2/oEc3ei42zBe0tvpSMkaDWwWVNelIr8earz3aA2UkcUAjrC4/J5T9RQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFWKfCW9X5DQs/TiOyqgl2bxxxOfYC9dT/TPt5SB4XtxwxYDnoz
	O7VhaiyOFUwtwWNOMTriSGq5C8/jVqChFXe2NcpxsiZCkOlx6YRmiNTO
X-Gm-Gg: AZFdTZcmOu/UacJb2DL9Er61nxy+B5ETW6Sgz+KtqwOoJuM3dcs7/KU9GIan22Tm12z
	BZT/bqvTH3RpHn0VVtAZJBgtjgSQKHKHJliWloWOO4+xJHUwJmR7J4xcuO+sBjT9tDjKJbqC0qP
	IXZ0myv4bNJxi+tAuX9NOlfwuUsgBdErhp/aapCv8oll0HrNfSIWANfq4Q1etvGDbyxJwbAwBIl
	5eu3MuAPgGXukHt68UfdRjxRGB/6bbtQteMjgHhv4NDvTagP4/jbe6EepKuiPxRdshbZpPFI0OL
	Y3FL1lkCXcHtZDB3rVSuXN7glRbH72mU4ukNhMK8+M9w7kLgWUvkIBSJc7DAMJyN3Ys8wZTSD/K
	KFg2UHrQuQpFsze2NOJrG5KzPJXWBfdTv2jLH2wUGbBgiN4kNddS5y6X9Qpox5z0V0k+a/LFknI
	ywZZuZ4YwiFFrFMPz2ZZwUYZH0WvMKLgBMM6p5prYr5vVDR3mdpy1sOtK07rOwNGmNVUg+gGUt1
	+eS3/olSd+9THgThGfRu2fyoBYE2meqv3LdcUe4PpfZfmX6zcxOOkT7MXOsqOZY+V3QMeZzZ92W
	0qIFJ8XL2aRtfgMRpIUBDlcLEzZxjcG/nlKTelWRfllfpQx7fzvX2VDHL1CogfyIAe6Jc0Opmt8
	vzNvStaVXI2KX07CiSGOpzamoucNWcrG6
X-Received: by 2002:a5d:5f48:0:b0:4f1:6f40:9604 with SMTP id ffacd0b85a97d-4f16f4096edmr6681029f8f.8.1798546518489;
        Tue, 29 Dec 2026 04:15:18 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm43693802f8f.32.2026.12.29.04.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:15:18 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org
Cc: trini@konsulko.com,
	andre.przywara@arm.com,
	daniel@makrotopia.org,
	peng.fan@nxp.com,
	neil.armstrong@linaro.org,
	dlan@gentoo.org,
	dlan@kernel.org,
	enzo.adriano.code@gmail.com,
	junhui.liu@pigmoral.tech,
	hdegoede@redhat.com,
	ilias.apalodimas@linaro.org,
	jh80.chung@samsung.com,
	lukma@nabladev.com,
	tanmay.kathpalia@altera.com,
	linux-sunxi@lists.linux.dev,
	u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 19/26] sunxi: dram: a733: Add Allwinner A733 LPDDR5 DRAM driver
Date: Tue, 29 Dec 2026 14:15:15 +0200
Message-ID: <20261229121515.1322604-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113023236.569054-20-alastair@d-silva.org>
References: <20261113023236.569054-20-alastair@d-silva.org>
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

Hi Alastair,

Good news first: your RAM training works on my 8 GB Orange Pi 4 Pro. I
booted the SPL over FEL, with a few local changes, and all 8 GB passed a
full write/read test with no errors.

I ran into a few things on the way:

- The size comes out as 10 GB. My board has x8 dies, so MR8 has one byte
  per die: I get 0x5450 on rank 0 and 0x5050 on rank 1. mctl_read_mr()
  only uses the upper byte. Taking the smaller of the two gives the
  right 8 GB.

- Sometimes the SPL hangs before it prints anything. The boot ROM leaves
  interrupts on, and if USB has one pending, the core never gets into
  WFI and the RMR reset doesn't happen. With a short delay before the
  switch it hung 3 out of 3 times. After clearing ICC_IGRPEN1 right
  after it's stashed in boot0.h, 5 out of 5 were fine. The A523 uses the
  same code, so it might have this too, but I can't test that.

- Some of the RAM settings look like they're for another board. boot0
  uses these on mine:

    0a13001c = 1f1f0808, 0a130004 = 3f18 (one more row bit)
    MR11 = 1b, MR14/15 = 1d, MR17 = 86/ae
    byte 0x1c of the message block = 0f
    ca_vref_rank0/1 = 33/37

  and a few timings are one clock longer. I used the boot0 values and
  didn't try yours, but with one row bit less I'd expect half of the RAM
  to be an alias.

- boot0 turns on VDDQ (DCDC6) last, after DCDC7 and ELDO1. The SPL does
  it first, and it carries on with the RAM if the PMIC setup fails.

- sun60i_a733_dmc_clock_setup() writes PRCM 0x310/0x314. boot0 doesn't
  touch those, and training works fine without it.

What size and which RAM chips does your board have? If it's x16 dies,
the settings probably need to depend on that.

I can send patches for any of these if that helps.

Thanks,
Alexander
