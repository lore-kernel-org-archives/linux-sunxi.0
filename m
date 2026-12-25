Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222473;
	b=DqQGY6VB3FAl4yYzCQTyeVA0JlcawG4rfNwFzJV17eT4o61M9Z/x03UBsiT6Gt0iJP3U
	 wT+hwsmeH7cnDX1ZQOUwsC7cq1W9YLe+CNQz/BnaThMKxKbhG3HuwMPBentYx4ozTqV3i
	 NfOHkylnq7tlu59qHPpf1KxWtEFVxYb95ksV+2DKPm1/9hhs1m2uiQRrQtJjcwfV8pIzr
	 OC0OGf3hwTNxhQcoz1EN97EDdynlGmf1a5X35hrRYt+SJwseu88WmDcxKawqaMlutqLJu
	 rTa+kF6hKyoMAxwYeARa36dwjIIpUZa0fl+2Eu6rWh5XyU+WYrk//tldmrSxVfREHzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=agSCBtkkv6bmRQI1/jwKXPV6pOAiI0toMDDddJ5mny8=;
	b=ZUb/X4UeQCHN23ACdmf379OXX+tPv6f1I3yM22f7xktWbfIWmJrQTnVAVOrWGozxGzSt
	 jAgmoH5xTzDcf5EjuqJ8z/1Xya5uv3OjAucvCC35jag3v4XaS9QpwwgpVshs1eQaFfyMl
	 EuGkFdLDsIl78QB8ErHtSTeLUQP58ih9mjjrzfff/Y4dXXGns7dTLscJD1h8R/swWccsG
	 SgNFEUl5UGs9VI29axK7NsNiEFu7yuZRm4God5fjgMTIuOv6FAl0PR8r8ZrhEb2pL9hpV
	 +GN8eA3i8cUdVrGFYpf8H+fWC/9j+4t0PI0I8KmIKNm7j3RAGzWelZK4+fUEFHEzdrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=floGGjhN;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812AE606A31A
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 18:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 812AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=floGGjhN
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso7635479eec.1
        for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 10:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798222473; x=1798827273; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=agSCBtkkv6bmRQI1/jwKXPV6pOAiI0toMDDddJ5mny8=;
        b=floGGjhNkTz76z0gPH/e00A9T1fmefrSvrxcblNx58sFeSjTWOhshO+AG1vThEjhgT
         2ByylNvEeIMcnyKX6Ru9cVkHYKqDvEsKvX9xdGI0dsKpfqK+C5ONh9eMH18RM2HdFyv1
         iXeNvnz7Gg1R93cIIZ0jFimN/gYdBZ0vGFUD/vmDiehBbtbXzrAvDUdZ+9TGf9s/uXJZ
         dK15j00pPfZFrTIcTuItb66ZL5XEdH5oyBlQEL0m7ZSxyNTKDN2BevfoTZAT/i/1C1NU
         ibktbmY7ChS75VmoB43v3QNphhWJ4a6w3F70ie2n44UGdEaWOKU0zo/znr/51CCe/dbU
         M2Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222473; x=1798827273;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agSCBtkkv6bmRQI1/jwKXPV6pOAiI0toMDDddJ5mny8=;
        b=dyktNC6YA3ly7HAy8HvPgVetpS9tmdqOMH2UcFw8/suq2k5ag9OnhdVIQhc0jMTyot
         buGVfKmP3+pHB76dzLy0qBGEmmN+ojV+QSu8jnOWQzb7H79+JBxvJxoTEw5wo8i1ydXW
         SCdGDqZBmtXnMHPmq8mc+a2XoxgreU19QzOVDYXeyuW/crSok1tlhSukasou68iqDRkx
         0GWVKsYDsZKbXQRCdwjqVjIjgEFysLdy3udRz1AksqNF/udmeLmB+ABiidyGfzzL/m5S
         kxtMDjdz6KnzGPqZxE+6/tZ/DVrFh5nkk2TnAMnRNZwPR1cEcGhagDK5aVeC4GqtG+Yt
         CEqA==
X-Forwarded-Encrypted: i=1; AL+hErHuLwl6n/pqCMWk4Sbk3G0+zZg6Mim8RpxhQq6a7ZJf3MKtRmX3VFadNiiG3pFoGadfADDsCQqh5YhanA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGWzU9fboEOPkxk2v1vPinCSKsFfpTMjbNA+fXfe0zaOa7L9mCI
	Pt6MpEOYhn/O7+oDoBev3FEZ8ptxmRqfrLPYRj3xfVDETe1uqOrp3Inp
X-Gm-Gg: AZFdTZe0czNPdaQkhArTOpR3ki782rQsAXHCfrkGdalUcFO/8LJcD9TNxnN1dxHKwD0
	KKEmVkZfVFPApNZU6vNrOm19rBDvLr5XeveqVJ0ki/PG6nMZLRFFIGaxIWC9UhEXvEOM7ueYWQ1
	HQWzqRc8t8L6hVTrDf0CUfcu9l/SpVLwNFIoHXqIfuNKwnSnRZ1d2n7coX3vanE91wPS4vJ78E6
	D1vrrqOyaMPZlnl2GoLxhrOVcghno+2m5EmHLGi6F+Bo6ctoT3u2HWDBIomAqVoaiTAFXBaTbR7
	+WcOnz89sokBOTjGGg/j9OAzDavI6mPWNr7kW1parqLecO6sr35G6FIkU0RAOT968IYmp+LzCOB
	dP5DCHzg+ejajuCJHcXFFwMWxBxwItenExEiN7PPdFcRkxDxzbPX5G67jw0rBZw1pz8VX1mSztz
	/fpBWp3ur0fsMLIOkNbDU4qmU1HgbOEqNeFbfkbTYyYDlPIDvx9AKLSfNK2uMF5byxpkTcQEnUo
	i+dgCtPrRJFEl/dZ5jHKA8/hg9F43lxrK64znZlXDTDG/iIv6NTGfRDP2qR5rgGULcN4wjDKpOJ
	wtnr6GqOxcBwWV+H11JtbpTmayDGcL+h0XYT/7aUV2V9hf/iBHkp4z9zC8H8IRCGdFF/pHGpQnO
	8TKBJ7AE/Z8S93rsn87o5mNV3tZzRUw7YCHT3TxI2TXxZvsVs+szE0c0XSW32VT/XFJEEONZEC4
	g=
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr16798651eec.6.1798222472490;
        Fri, 25 Dec 2026 10:14:32 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm60484758c88.6.2026.12.25.10.14.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:14:32 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Daniel Golle <daniel@makrotopia.org>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Fri, 25 Dec 2026 15:14:26 -0300
Message-ID: <20261225181426.16662-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com> <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com> <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Chen-Yu,

On Sat, 26 Dec 2026 00:34:30 +0900, Chen-Yu Tsai wrote:
> Good news is that my coding agent seems to have figured out a pattern in
> the values of GPIO_POW_VAL and SGPIO_POW_VAL that can be used to determine
> the revision. I'll send a new version next week.

Here is one more data point to check that pattern against. I now have a
Cubie A7Z (V1.10) as well, and unlike Vinicius's it is Rev A:

  VER_REG           0x03000024  0x19038100
  GPIO_POW_MOD_SEL  0x02000040  0x0aaaaaaa
  GPIO_POW_VAL      0x02000048  0x01044440
  SGPIO_POW_MOD_SEL 0x07025340  0x000aaaaa
  SGPIO_POW_VAL     0x07025348  0x00000005

Read once on v7.4 + sunxi/for-next with your patch and other A733 series,
booted with regulator_ignore_unused:

  PD, PF, PH, PJ, VCC-IO  01  3.3 V
  PC, PE, PK              00  1.8 V
  PG                      00  supply (BLDO5, 1.8 V) was off

On another boot, without regulator_ignore_unused, GPIO_POW_VAL was
0x01004400 after the regulator core had disabled the unused supplies: PD
and PJ (SWOUT1, 3.3 V) then read 00. So on this board 00 can also mean
that the bank has no supply.

The board runs from the SD card (PF) with your patch.

I can test the new version on both boards, but both are Rev A.

Thanks,
Paulo
