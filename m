Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265962;
	b=sg2eRI8qE78jt88EEwwWK/fImNJ6+eiVzDd5dzsHJVIp9vM9CuISfFIqx9BrigKJuxXq
	 lnNWoKkWmaAbVPqCeJd1CS0mNeYOonT+FWM/crOiEpcKXjgWaFHAm2bybnf7L93RDeazB
	 tDnAQHRo/iWzOE6L9MPiFH6Oz/2J6NOgeQOMgRekuf3b37a43yRb3gJvbyTBTsK/+jxFx
	 nTuYUksh8WlfFFL+EhNAH35DYGjFxki/WL2yF/H1qBN5sw1pMhFpZJMBRFYjMgn1YzKTj
	 I29v2iVR5SjyF9WcHw6BhBsEoWX7q5lbp2XyI8lRKVxh2gAA/BtTsKudnWQkKf34ksA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sfonlJfdd8SqIYCFkZbXSVH2NFN+YOgaRb68OR9Hsyk=;
	b=BGvetYXrcTOVI5bf2Ar0TFKEu51j1e+ZJrSVkkUumWypLIY226eNGYvsKAiZsAAc7k9h
	 ZklpInFcrvQ3VNSZHP6jjpapj5t372fGXrRmKnovWO2CUSFSQIoOaBQR6DzxLZdZgUYpz
	 prapOUK0hwwgWKNj+a5kNiC2OoNbXWo/URDxqnrDUupTFz7/+sKDGnM8DrCGvtYsIqRtD
	 nBf5F85d+kRFvwZxlFAOkHuTBh+mLqQORXYYg442+3zAt77dPW3iGknliZ72d432qXsUv
	 BmN9Sbs22fL7SP4IxzW2+3Ja+vbIDGLiJxlFPBXCRkZpymL+ocJwn1jYG0shFDeHotw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmmDs+1R;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E8F606A330
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 02:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E8F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmmDs+1R
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso10714999eec.0
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 18:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265961; x=1796870761; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfonlJfdd8SqIYCFkZbXSVH2NFN+YOgaRb68OR9Hsyk=;
        b=DmmDs+1RigifwNM7ANeRxMZ7geYmEC2lZO8xGYWegvnyhvYAH6SdnQVdHla72F830D
         uoJuqEr0Ja3seiUErWQ8A06TEZAMKy66pP9oQkqlGoLkgQAJuvzkBbasO5XxTcpkJdQt
         O68A3vxZ8vC6Tbw5pFyAkWB/Yek/HLKAZ20biLjsmzNE0ZRjoC5F1XCjdnYgv0tUqykc
         epVdY0BnlQbZDlurH9xHQXS8BrY3c69/YAhZhzeGP1ZtgjsaKmQdwK/217YXpdZ5hRlt
         Yc+fpW2yITLaIfxqOByF/t++hayBYLaFjj2fhwG7DYBoi3LBqjXxFDQiV61pwE4kFE1k
         UruQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265961; x=1796870761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfonlJfdd8SqIYCFkZbXSVH2NFN+YOgaRb68OR9Hsyk=;
        b=SPGJrDRDZE7CxaaRPC57fOA6Z1WMndldKr4VPJDICNFqgljnVHKc7KHCwZ1o+9XMwY
         mgdkw0q8L9XrhCfXuaWAgR47G18ylrgrous8AA1priDH/XSeQqdmnd6pypSrA4nY3/ra
         Ns7iaqdRYdYE3YyuU+dh3boH6ggS9kAJem8bnkKCwvxWI28JJTXb8/biZT7HxRucKSPK
         BDJe6gF46eMtv815oIpiqmNuylJEIoUhyveAYg0VuwH0i9LBQt3TpYtQCLlAhzDlvod+
         Hdzfy8GznjvuFwoloTb9JfUIGezrJKs9sB+2lI5NDc/uq/qPTWJQqkYRZd1UozuCeAh/
         6oJA==
X-Forwarded-Encrypted: i=1; AL+hErHNxarDEsvb7B4zYi9f1tlG17DiXY+1Vaq07v89zL/jNzhZPVEABQ2G+wDFQv6PLWvEq9TvFiIt1b5+AQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/NffNxgc/rz4YBAxhOqk5GNDo6uemmdH7FfLFo1xa8moGVwlnY
	cMMqAfmNkjqF1ZXmv7mJsvyoRX0v0fW+l2NWNqBZoQfTGRQmzcQ542OK9GFy/Q/LY6XU3Q==
X-Gm-Gg: AZFdTZfljjBKaJoLzc4D5DxAd4I4lYdSd0rTmc8073B8ncHVLGAPE9AYp3vZOYIAsAP
	HZkoRk851CyMUkMfWew4CKDTBSNSwWJ0widuJqrw4PSusIYqTLCFifxCwodzSO7qBHarLDfmEVR
	uMle/KH1TiJQH570uuaA6VBYqVDHR8pMppr3s/iRQTlTpUmSdCGD68caTVKk2qG6x2awSWg9ei4
	T3c2yLkv/IAyuGIePg1L9byY8Akd1QQgdqR+eUaCCwZPb2YkJIi1OJDICdE1OkVbzCVbUWnbk1S
	iQ9Hx5pwLEec96VN+R66yqHe22DvnjE1JBrYN2+mSNYmPiVjMN0DIKLLjPxUlf0PH29ZzyTA0Il
	lviNUzs6WNJcuiD5BCa5pyyAobLh53Vu6Vl2nSbLg4UW8eonRubBCA7DPTIcD6cJDOVT2BePA1E
	kBGnz+YE1ZBcgt1ehh3p5RQq5xyKkNcQgx3/mTQOVitPd0VTzlO1zN28U+FH1uESiCyuw3C+kVU
	/dFkLOCL4dZy8fzOvSzG/6oPQ5ElUp1UutKc9ML7y88gu49xOkqbnpJSGJ/A2N9RylZszWqdZUW
	TMys+OxfbG4J8jhBQHbGLQ6Tp59NCxwSxPMhlqjRz8/8QncwP6yE51E=
X-Received: by 2002:a05:693c:415c:20b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-386c4f1d23dmr34056237eec.21.1796265961242;
        Wed, 02 Dec 2026 18:46:01 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:00 -0800 (PST)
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
Subject: [PATCH v4 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu,  3 Dec 2026 02:43:34 +0000
Message-ID: <20261203024338.13729-1-pmazzini@gmail.com>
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


base-commit: 5ae02132d8038b5290a21e05c0fa5376472c191a
-- 
2.52.1

