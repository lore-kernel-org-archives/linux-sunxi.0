Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538371;
	b=f7FUNAkqhgwIwzeQjCPgf16wTybc6pZvJ+Vfn+X+V4aevaBnFxihsTCYWewappYFQpR7
	 sehpygDBNzw5HgXFrIyuPj6Xb1/viodFi/suOFx3I1yYMVPsv0WIO/RuMY50EyyBG5hn7
	 xkuvvKjDzKza6TfhMmea1SdnZMYTpjb7/5IRsBBYdrREg93dpTfawA7s8Bt1cNr2SaOET
	 nbhgw2AOP41F79KhHLrABzzvKUFgWg2qTonCYHg9j3epDkVSaZOXM6pVXd1KAqFdjz1+d
	 9+lRUEds/D5z6nxQefGABxrrTDCOhA+8Q0EIlBWHBc8y8zUWJVDoMwxPB47qucmQfeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=570aCQXkuxCXJdxwz/WdjgDhPZcX6WMc3h1hRMrLV5c=;
	b=u/svGRaM8fajjy+j0T4lgDzBJbQOk/f4XsMGE8F1xGEvku3J/+cpIIluHK4oi7VLL5RU
	 8YBsEAjD4FI/iMOVKyRE+KcW3PnkVC9el5MBqb2Ls4WTUkW7EkwgK/NDsHOCV7YlDLsgY
	 dewqVDS+ZExOhcALpJRUwjWGseOy0AucM/g1ZpyFj6wFKXFG8DwxYb4et9+Qa0j5Rr7r+
	 KSE5oLLAMLw2japuC0NKvKbSelvs3L5gPDQ5LqxTedfSS6kMcO05STB2N7zM7LHQYTnfz
	 02GIcLvvcXY9myPtQIRS+dJ266zc+zF/tXYIBD4pBRNuZAfrTspsLiEYhAJoC0dVZ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="SYNKDLZ/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F56A606A329
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 20:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F56A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SYNKDLZ/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so12293205e9.1
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 12:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538369; x=1798143169; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=570aCQXkuxCXJdxwz/WdjgDhPZcX6WMc3h1hRMrLV5c=;
        b=SYNKDLZ/Sv6+N2UUTtJYXPUyjEKv0aswG9gxx/4uGmtTnze/dhk9UFlRRlqTCwXgp+
         2GG6yeEUG0/pwWUsNDjDIF0LiZ77E6FbHgqi0CAkU6Da54KWfgBwljerVrpMlmNhoGgG
         ltZ4K7N9xHS0ziJh1bsnt5luDMV44qYcOGO+SyCT2z3gStO1r70IwAERCVoR4m3/McIz
         VRsDmZUUbetcMT9IXshXF5kq4s5ihPYm74XVCpGCOMDBRXRiDHs9OPWh8Ax6Nz7FVVL1
         kpb7QVSuW203AZk3MjQJHOwzlJUHUv/Hkt9u/oLzNLSUkJQ41gYfKve7bs3jJ2JmZ0Gy
         bd5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538369; x=1798143169;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=570aCQXkuxCXJdxwz/WdjgDhPZcX6WMc3h1hRMrLV5c=;
        b=B6o5UEmPXVuBw+QMmfGxh6aaL+Ag2xSTaqXpNfPZgg/djBois4ZXbzMqs5ljaoo3N6
         TPf7kRNJjvYbjK3cxJJkMCR+z9/24ONtN7zf//KjTfZo5im8Foulw3lrQ4/IpwVrcIB4
         FwYJzsclO9fdhynE+zmxlUqiOFq83u73grhsfxmbF3ZgFsDtRMMjJEjboHaAnQ+eAqpT
         YPYdM6vhxAIdeqla8smiLoWCDoHSOrzHLYZFxQW9r5YcAvJD52QbT35LPMpvKw91v3ih
         L+Cysv3TIPqpQswnKYYWWHW8bYXRDDR4MmCaztX3jIuAko6iuDR+6GmB5bE/GwCBkijX
         lLIg==
X-Forwarded-Encrypted: i=1; AL+hErHRFsgsaWc7K6VapDjbu8YsOOw6l0lP99szVbef1Yeq46WB8Q35dHK4RfIn9lmy+rbypIiuvQII3uypGw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF5fYvkBdtoLFV3Qh/cvngqqmaB/+kSU1+Guq/yfjUY4X9cbloC
	+HEdnIypdvTDRv+sYK+4mRrv5pG/bA6Md6uc1SZZYpD3/L9piYaJm2dwYz7k0XWekaE=
X-Gm-Gg: AZFdTZcvk7/qnH618rewK4puWV5DNYdfhXlEzUbOsai66vcdGZFE0qiNpaiUG5gxe+l
	+2oQVW6LckpdNZv7svNdEWtORhJM+wJfPiuIVCJ8hi1cr1VvfbLm/LHBqWMtIB6liboABxvIHd/
	Ft9I/naLT8ea1+Elq0a81GVNM+KirORIia26w/E5QYrmHxv7o6BkbDtk73Fn8fAXwLBu7EMlVUW
	1FYdgmSst+5yGlmdUKq1guEwutdYCM2to3+eZpADrMweZh6WxCISTTLtITn5Oi7x9U+gPQ6SZQN
	AuPcJhNC8uBXw6IDQ7IAZkVxFLuz4fCtIWI4c7lB96+dVJV8noA2tvCRZuElDipkFf9PM1Yy2ms
	wz2kbK8UJV44wUsTCmplycsuRODGA2N21m4r9Uv7SsCQS8/q2qahZAkxSMxGxVTUBy3/xkt35Xb
	omi6zHQ3AGj0Py9GzBGztLSH0Tv0YCpDdHZ0TxWyLvEvGDLGBGJLgUJO4nESUUql6dm6tXPtd2c
	GR8qPMcTBnv+jn76H+7xZZNWLPbf+f3RM1FPLC3+PvHNTxO0JOCDqH1rV8p7NyEhFawLzdbeJk7
	iRBe9Ac2J5xMj0hkHjlVAAhmw23Yr+vi5aD9T8gmTUlailnWHEVd9Hj71ylsnRtkQV35Sw==
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr55194135e9.4.1797538368554;
        Thu, 17 Dec 2026 12:12:48 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm250889925e9.11.2026.12.17.12.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:48 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Subject: [PATCH 0/3] arm64: dts: allwinner: a733: Add DMA and SPI support
Date: Thu, 17 Dec 2026 21:12:41 +0100
Message-Id: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDQAxA4atI1g04GX/Aq0gXUaOmUJWJLYJ4d
 0ddfov3djAJKgZVskOQv5rOU4R7JdCOPA2C2kUDpVQ4ciVy6T12X0ZbFFlykp6bjMlDTJYgvW7
 3rn4/tl/zkXa9HnAcJ1kcN0BwAAAA
X-Change-ID: 20261217-a733-dma-spi-ae52efab4a23
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=959; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=qcgPdhSzqmWf/SbOParjMASa0ujKWNanMbHxb8AC/UY=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTvbvOdX/zuzSn9xWFurtxye+Z86Xeds+LUivmV7/3
 Oczp6JFRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACby/C4jw9VDEXufdFXu/3H1
 ivjW0Ctc340MFIrdPx1oCw9fyaPPLsTwV26a/KGgu/sO/3ZXWaacpfOXZ5V9Sa7UR0vpOg3Nb/y
 fmQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

This series adds the DMA controller and the SPI controllers to the A733
dtsi, then enables the SPI-NOR flash of the Radxa Cubie A7A.

The DMA controller is part of this series because the SPI controllers
use it. The request lines of the UART and I2C controllers are described
as well.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
Jerome Brunet (3):
      arm64: dts: allwinner: sun60i-a733: add dma support
      arm64: dts: allwinner: sun60i-a733: add spi support
      arm64: dts: allwinner: cubie a7a: add SPI-NOR support

 .../boot/dts/allwinner/sun60i-a733-cubie-a7a.dts   |  15 ++
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi     | 154 +++++++++++++++++++++
 2 files changed, 169 insertions(+)
---
base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git sunxi/for-next
change-id: 20261217-a733-dma-spi-ae52efab4a23

Best regards,
--  
Jerome

