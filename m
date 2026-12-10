Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916580;
	b=QwXwpJ43vaTfaxbIvI5pDIcgsPiEIQ+OkPwWS783t7rYne/NSCnJWGJ7ARUFfaSjlF6J
	 ZdtgBROEvdwVPOUvb9uWN1V6tw2CJkKJtdLTesFzfMAGC9M/uhEM7IlSonFtVXLOM97Pc
	 9sO+3KZPqHvCqcUaw1s/TaZ/CERAgvFd9E1Wfu3zMDxsGqvU37VBCnktvyaCDjympH6IV
	 Jm1/fus4fO5tisOFh4/XO7rbyujvk7NWiwzMbFIHDxM8WgvZKkwgV7OinvDk1GUAI1ryU
	 9tLK8/MhQ8uclTcM4S8xVVzhG0Opy0qFfcb3e6drTiBPG77byY2DXYKF9CuOV9kTqRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
	b=P+w1YRiZxLVMRewgIwxx4FO1MlgR+u9MnY2uzGyddz49yv15u4Ep7Ac1J/kR8R9a6aYU
	 59x7IXF/RVgEttK9pLvsZAVh6FDDMg8+NjmQNhiFTrN5tDaglpugQuJ6dqUWohpBrTTwq
	 BJXBR6zJutrOzc4i3wUlDl9ZSMbj2WIea/f+KGeW/zlkM0Qd7wZ7AXcS2v2hrzTxgeRce
	 wsMrzA1RMBq6zm1AuLztWTg/81z876lCMby1FX41evEynebtYdfiJzfFxNWX5YwR2gpuF
	 auID1HF2K/bly0++p0BUI+4g59Vpmazbnmfb4MA88bswVWKbjSHWUCXiJ0u4u0dwTSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMzepy4r;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2094606A32D
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 15:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2094606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMzepy4r
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so20187265e9.1
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 07:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916578; x=1797521378; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
        b=dMzepy4rWKWw3kwKlwMsUBn9Qnq4HkBlHhwO+lRjlzDRkflwCqKyrCKtMfBsxg5cx5
         qWH9MlmPmp3xR8N3RD/BwNrPeP+/9Esfsr6KhZ41Zynn8tVdjRrRDVS68UfjTUJuwcxe
         Pi/bYX1e7tU1pVhgjN2ExdDBVqsXk7kRpPgJY1hXq1/gHelyy+LRTXfR6xRu0kK6Lc9O
         xl/BzLBHxCP9jTBJfL5Xl06QV4fR3c03wtQj+G6+H9hp1JOg+vrvAFyQCwjH1XTqkTqK
         EYMJN+hSLm+hsp5C0REX5NK46bP0B3HaAJtviSUqUppv5iUsRy7A2YX6l+gl5u0AJK89
         wsVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916578; x=1797521378;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
        b=h1fU/1u0S4shaFBghKofpenImaO3827Ve3ZmXNLg11LOsvFnL0uIBJyX/TvKxaCks+
         UHiiyPtkDXMlMV/1P5M9wewTwTSqzMnjYsRLbwocKerEksroaVYWgKLJphtOCwCO4kx+
         Kn0lCE4s9JQ/IQk2zIj9M5wf8pbxKS2dDEhCEdQr+Ba+h3xZXK7Cnh5vVDMKEex+erbi
         8QV5gD+FcbBl98YvHF6f9OjBTaBIDWletsRpugIOPJHmT2Wml7MTBW1588sNH8N25uu1
         wEYHiCkExrri4wkKKEiOeRy/YKVHCMKxu74ne8LOiUKKy7SlYevIA0HmRPOXzb4KioK0
         cx5w==
X-Forwarded-Encrypted: i=1; AL+hErFhnidhWOB1fr5rUguFRHgSpFmsm7QIbsyPamXwPicT/v6FBjcalKD4fgYqVLYDuuVaBW3H65Ka+FqAUg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8X9RIA2+d7bFGmh3KWWBx5ixkBr40xQlQlboLQJ5aUBIYdqn4S
	t/270ufA4Npio9OLWPgI1h4U55QpgbcNRNyuXD/xguu4RlJOCzpz5klB
X-Gm-Gg: AZFdTZfYmcV9Bd3WbpOxU0FLqOwDC92j3WR+OXWaEQ0EoW7b7xYUMmublSIaIqBH+6z
	uQHJ2PCDQyyCkfcoeq+gUjBIHtB4kDn5rEez2QazHQB/Bwuv1DeKOu96o5wlV0pvgzi460HOUKJ
	is12plbdykQ50isfSOZWoLPUsu+hNxmv9L4Jq5ukOOds5cPaJBhJBKFXhs9EY5HRP3n1irWfHJc
	Otcjfxk714u4gxmlcpWFihKqAgF4OBsuUnPbvnM6TsULPybobWIoFlAcxCYBBVZDMbcyRg+W4va
	UO6hIe+QfVa9RCWQDuJXjoY6k5JousZ+xBp/0QBHpScPwf4AhNS7x/5WSnhZusAokBb1OuV2CvJ
	KjnjxFiY7xWyKs69109zLqjucp9A4POvcrEypeEYE6PSV9qFZJIFkZXwYoBlzhtMpf5rhGe+1ya
	lmjsmEqL4ypUOBA5GYT3vIUh6UL7NB2sKcD9BC5lKOIALQd7xOc9dk5PQEx0oIO/U3hF02voYgF
	1195I3agtmUcUWaIaYLmqje0mOurSQ0zULq/SKTVeYLal8O5sCR78TAla+uEHwXl1URYTwzhFxS
	eXpmFUPKGq05OR07jDOgne8AmdmH3I1GFXtlySSPsHOwIQbfRVzPeCEWi1wNZj48SmgTjWYFo9K
	c
X-Received: by 2002:a05:600d:3:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc155dbf70mr58381795e9.26.1796916578046;
        Thu, 10 Dec 2026 07:29:38 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:37 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 15:29:23 +0000
Message-ID: <20261210152926.355111-1-pmazzini@gmail.com>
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

The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
around that, the A733 would need the same, and on both PK is written
past the end of irq_array.

Number the IRQ banks from the first one that has IRQs, map them to the
hardware with irq_bank_map on the A523 and A733, and drop the PA
interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
PD, PF and PG) then needs no made-up interrupt.

v5:
- rebased on the pinctrl for-next branch (Andre), keeping the V861
  irq_reg_base in 1/3 and its minItems: 1 in 2/3
- 1/3: add Fixes tags and Andre's tags

v4:
- rebased on the pinctrl fixes branch, where the A733 no longer sets
  irq_read_needs_mux
- 1/3: only start counting the IRQ banks at -1, comment the A523 and
  A733 maps, and explain both in the commit message (Andre)
- 2/3, 3/3: add Fixes tags, reword 3/3 (Andre)
- add the review and test tags

v3 RESEND:
- rebased on v7.4-rc1, no changes
- add Rob's ack on 2/3

v3:
- apply irq_bank_map to the A733 register layout too (Sashiko)

v2:
- give the A523 and A733 an irq_bank_map, and drop the PA interrupt
  from the binding and the A523 DT

Pablo Mazzini (3):
  pinctrl: sunxi: dt: number the IRQ banks from the first one that has
    IRQs
  dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
  arm64: dts: allwinner: a523: drop the PA GPIO interrupt

 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi            | 3 +--
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c                  | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 6 ++++--
 6 files changed, 21 insertions(+), 12 deletions(-)


base-commit: 1f6b42ff9a6d50b4fdc385a5b0ad2c7581b50fa4
-- 
2.53.1

