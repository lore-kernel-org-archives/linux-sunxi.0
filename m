Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927194;
	b=zbtdu+2qdL5EUzNVc7RsCXR2P1J1Xe1KKKtC/bVDz4pJwAIEHUXyorg4WzPR2cCh56CL
	 RQGsEnb/M2ahIKbQIIbjhJMVJ3tjhuZ4w/oqQn5rd7j/e7O17NoByDr2W+hci6KVSLdw9
	 oTU35ycZ+dxaCo3e918A915PlveQNc5oivqwDmKfiko+uLZEO0g/W2kjiZdNicOUVZYOB
	 EupFT67No9hvbFwwsjKmSF9IWMY5n4MrOe9OFRpcwLTDmaPnXZCkbPa4As4rIoNQm/eQi
	 Xkt8INu7OBvpkGJS4PFP5xtdFF6ehs5YAU7J3IwiDlyPKowbvFixc1iB8HJpHztGbqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
	b=TRGhVyyU6ICMj4eZQkJ9FGHCSWS+/Vwm8CN6rbm1Nl3vU1eSXrULTIIBuczFI+R1VQ4F
	 iibWoI8EQSM0HkG/O2iIrgGHKuFyPeI0JVVeagSA2jQ5ePjaBow2dcJRKPotqKUKUFAsH
	 ud7KD4GfcXOwh0TDa4KzUSx4kaIkn5X7SqHbs0+E6lonSV6H2f4m1JcQud1hcFYqPY6r3
	 0FNFJYf3H4ZuRAKDnIsjGl6IrP5pDoR7cS5vqwwp8TQeqB+5+Lt1vturSlfLQaCUUY14y
	 6Yh4fjTe+Ocb8WScKMt4Zxoicg5lcDpSEQfGQq6PfA8BcANOoV0VSfsq+TkJbd/SIwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNwMNxxX;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC57606A325
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC57606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNwMNxxX
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso32960f8f.2
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 10:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927192; x=1797531992; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
        b=vNwMNxxXRvyMSesFO8E1hPX3ijEAfVBysrozcPnUeNC2L4xI5uxU5QIriQcs2NtKpv
         0KRy/BtBOCKHvkmC1Mbo6fy7Q/oITg9a0rdHCjQhYQozsYCfS5uBqpQJB8Upc1HqdHuK
         ZtS3GD74oo2maCb4MPpUj8zTQ+DRdpl+ZXRfFw6Bnbrm5vxlcKXe718xgtrJh/VyHkfh
         JpLJo6gIOts35NombiMAwEd/XlDCCZ25nlJjlYSrsWyn84mA/9tut1jUXp7HKVd2NvxC
         HF/ifZI3cKTlDWg4oK+7aWemBfLLk5l5szbLU7IaxPOVyZ8WF+C8zVrjFSxVnNGV1pkz
         bdfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927192; x=1797531992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
        b=2U215P8F0sK3Nkt1Jtd4cLHnk9j/9AB5HIngZmkmu55q+L5FAek1WHo/jxX7IBstTJ
         fOMqUZ91S07iTJnct8Uaozzx/fg47rgKcBwUz1InKItovp+Vm85zgVv0tks6tfe3k3Bt
         z4m3AdxrhQ4i+4hq2CSl2SOGgneDDgn4RXvhGmF+hP0MdpOPKvT8lSU/+ZubjGPPkWXA
         IFVwozoLaOVuYzvvCvndievCyXHopwKkAlJEgcGVsuuhRrPlhinzj4xnilzx708rTdZB
         BkFnbxlCn3evd0MqGRsBlLbzzEs117Em5059MiyH0JPx22ElRk3YLQaXJ40u7h26KV/j
         gRYA==
X-Forwarded-Encrypted: i=1; AL+hErE+VEvUgt8+LzGh4ToHgsPRacLCKYzVXsXOKw2U7p16ffgYeTiBUN3W4VHVu1seCU7gxeTjuTh48pP5zQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHvpOhtBJ/1W4dipZc12+ezju12SPbhhuItRq+MqYZkCja6WvYh
	LFvUaJ5iZBgWUW7IGVsoi5hd1KLsOCBAH1iYjkStDpz0CmBSeeGYz3Ya
X-Gm-Gg: AZFdTZd1ujtLU3dS0TpqpxsvDz55mJumK7A+IntX5Wnah2G+okWzB8j4lHxc3N5IEb5
	X7NTLLXb2tM/u4xNqUkKdYNqsV/qkJDmHzEiFBRkXaXQ7j7wDVg3Dzutg5zPf3/nDo+xV2MrNwN
	FFhohN+8QSFMYIl2x3MrfBV94Qa990bHvBm9e4LldACe+OZKPJq8NQVBrukcgnNwtccxvrGmevR
	hHdk35e0n1vONIGDtVlJDIosVE5+CRy+slPMNeF7BXsOJQPBNOoPro79+oFYyWDofPkzvXSLatR
	TtHusWAnl1g+xHDEco/mKh9XbXPrEyvUucI55+Nt82uYQPQ8gTnrCWwcN3tK7Xk+KlNQ4Ca+785
	UOGFhNfkbEth5S3+BtCvi4Wyc5lS8crq5x0Hq6++CKKmuglcVWrWFcELS/HMB48SnNwPTEIzOvZ
	dshK7mKixezu2gdvc2JEW5V42C5fkTJw9JYGFgixgwPsNpgoWxUCxAdC/HXWN+OcsMPiV2jiymy
	FQzUR9iVi8v4m/ZapKdCDmEq6Ne81z2mnw2dLGL5NVhACn0ISxI0K0wvkMSdQJRKf1JUAEKCzLQ
	hbDLFXKykIamqFk9bSpQI52GOhU/f1xhwAzu5TGCAolDotrXzeIk7T4=
X-Received: by 2002:a05:6000:2c12:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4e33acde53amr202208f8f.5.1796927192349;
        Thu, 10 Dec 2026 10:26:32 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:31 -0800 (PST)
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
Subject: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 18:26:16 +0000
Message-ID: <20261210182619.377618-1-pmazzini@gmail.com>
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

v5 RESEND:
- rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
  carry the V861 context
- add Chen-Yu's ack on 3/3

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
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 7 ++++---
 6 files changed, 21 insertions(+), 13 deletions(-)


base-commit: 04b93ac5f0824e34715cd00c05785ecd149cd88d
-- 
2.53.1

