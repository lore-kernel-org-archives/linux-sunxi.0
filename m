Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901975;
	b=ZNlP8WjhJRZV97Hi689qlM1vWuRwE6dNpQ35KZbhaKa4hiLOeD4jaESH87ashUzlmcUN
	 25MdvE+3lIDxfZYH9b+z+R4JimmK/NgZ4fi4GqBbK9wGwjzydmUVnuaBKYvO+eFjjXhln
	 CiSI41nVkABrw+7F26KumKLn4us6aMIPpziiDOeKL4NsnC3RVfNWFEAWjHjYqJUKnK79d
	 ly8je3HkKZGKLv/YESVlcod1rKCEH3nlGShWzD0l4dIEzY3kcFgPIvSU9uztbN/JupK3B
	 GwXsz92bN8MS8xQaVlLJvVJRTP2QbKI+rEuqoqw8nXDmtUwwRZyBNW+ugoIlvZqesgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4dVmgcqePnYXqHpkwSykvTH2t/Zpc5QOvOwOYLUwYgo=;
	b=IpsJorLqnp0Y0SKg45MV6CbNyKBMCBjN/aH8jQU+8R+rPK6Olkkb7v6w0jHklmGdDfFV
	 Vj5bAVItsMKdmP5L1Ti4xFyF3JGTY1vJ5YvWYxbOmg9BogMARSkAZ46p/4NGjfHIhRdKs
	 0O7EwgLdIpMnLEnnA2JB+YyG4LJEELUBYnn76W5B2FR6SmnqpcObDXw5ss0Ngg5L27cTm
	 twbC0cweZSEnKWFVf2O6JCohB89nPPvQG3zlr/doqLc/ATRtCvgKDZ4hWGzW4UmGl3yQm
	 8SYF9a6PWUkKcpy2o7bAYIiDX4+MkuffmODWeAe+DqbmxsYfqmgf6aizA65kzOViK4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/cNuSK6";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A6E606A335
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A6E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/cNuSK6
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso3892971eec.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 03:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901974; x=1797506774; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4dVmgcqePnYXqHpkwSykvTH2t/Zpc5QOvOwOYLUwYgo=;
        b=d/cNuSK6P3Re3v9H+uGyVm7DmLeh/aHxwD5qYxQMky7TaQ87uCzZ6As1uoTarP1EjN
         drXj8SA3sUf49SPj3pHWfuZaR/E4E2XnOAdNLK2z75wLD962OdBC1J80mxrUbqcqD383
         sQ8OMLE8AsfDgKeKZ8CliwZJah5ySjWiQTKxS8bCKFuazK2Frx5q5f6Qky2k0ilY00Oj
         D1lW0QFUjqSUDq4dKhi3fAtdURTTpxW23s3AGNKTs4sr5z/p+VC4BGWyYNGfzqCMa2Dk
         thcm2RQ9b+F+KZ26gHt5IjCdWt0GaHSTSJndtVNWXZJ4x7V8RM9g8lyBPqV9B5S+hkTM
         FeTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901974; x=1797506774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4dVmgcqePnYXqHpkwSykvTH2t/Zpc5QOvOwOYLUwYgo=;
        b=EBiuhXxtQmnVy+q38wSynbY0SfJJeqlEa2nRUQKXv0hDM4Y/nXJSnxEqceoeV1bOQm
         jsSVaNxrmX+xecIc7U7M6U5VCWjbi49VUR3vwMse/R6s9AwoCOSbxYbu3t5usmDejgCc
         /voZug8Pj+dkemrMzZ1ZvUfT/pjaDtVVV4cAdJXbVWDUEQJTM4+vnJkyTDBljIYrZAtp
         rG5JfyTVJIO1sOJ6IBP9BugewFLMJEIGzSq6a1IRXe1LPSVLffh6tVUHvrQ9mlvmLuX9
         DlCjWLde3kEJ32hkQHLHBtv4MMT6JQ5h6uTcNeRVMfNWjtYaeyuE5tz0bY9h4JKEiiVu
         Cl7A==
X-Forwarded-Encrypted: i=1; AL+hErEPv3wzhoUUQZgrOzR8/n+J+vIQTAg0RvedNPb/EwfsJvJwWHuExlpIzxOIAh8HPFrQyGob+W5UmVPZCg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHzGiiFCVduK0UFD7bicdWsjDRchWeKSxHhjcFnegnb9edtgSVZ
	anqhxOpRDithni69k5riZFCXp2PcR3ZkmgagnVzYSQMdQW/OxFraEZE+
X-Gm-Gg: AZFdTZct7c3vdAqbB1tBFRioNadNDkWIwd7k2RBeSpZA8ZL8Nhit/fyDuAWyaAumgb8
	HOfe78xNuAnl3+8xgXQfjeIvjs1ZBiqE47miQ3SDjeGPviBKsVNjfJ5EAc4GRA1pemaMqp2ip02
	ecjxuGd/EBn1RHPUd4fg+nVZDmv7j7XSBoLSu+oisne9jedNbevJiYzlrS84RAm+zX++QNtCBDA
	uW8ZEICgdK4mqu1x9f2OPYGW6Q9POXs4xfqKOfqLdjqjceiyijGtBvoP7BFAYWICnaJIon8rCMm
	4ATWaitMSSZjpUvvQsJGrnhRlgxEyYdUkbKj8Z5frGwvdlC2r5B0qeChYCL5+BV1oyorhnNa1I7
	ht6ZuA8WfbqsbjgqfHkhqdCKnMMn0Daj/SR3UoBCnwETE/DTotQxBY3FBdrNMzHNQXNmAycsIm0
	lg4QXEgL9dXVYKkB1Cp+yApytvR/+uw4epj8b9LAlzbPJQdHlm0Bo+LR4QN2J9bNsm8AOqTA99t
	wBCS9hpuHv3y2ldIbBLqDHgf8vo0hg6PB9Bldj18guHfg/mVh33a3pNfWyvBOd+/KBv9Mds3ouH
	yRpmtnx1V7sVS9/CE1M4EeSAlwYJztYAXBrJhV3/uKkfjIexkWp3W6p5eUR2cpyIgXjVz16Ik6F
	ygkoxwUSBPVzkilwsa9SPOM/YWoAJfPBbANMHMcL6P9BVrGt3
X-Received: by 2002:a05:7301:618b:10b0:386:cef4:1ffc with SMTP id 5a478bee46e88-389bc56039dmr4758346eec.12.1796901973939;
        Thu, 10 Dec 2026 03:26:13 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:13 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/3] phy: sun4i-usb: A733 USB PHY binding and OTG bus clock
Date: Thu, 10 Dec 2026 08:25:54 -0300
Message-ID: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The A733 PHY0 control registers are behind CLK_BUS_OTG. Alastair
confirmed that accesses to those registers require the gate to be
enabled. Following Rob's review [1], patch 1 requires a third "bus"
clock for the A733 compatible. Patch 3 enables that clock for PHY0
from phy_init to phy_exit.

In v3 the A733 compatible kept the D1 fallback. Krzysztof asked [3]
whether the device works correctly when bound by the D1 compatible. It
doesn't reliably: the A733 shares the D1 register layout, but I saw
intermittent USB1 enumeration failures with the D1 reset/SIDDQ order,
and PHY0 needs the OTG bus gate to reach its control registers. v4
drops the fallback. Patches 2 and 3 are unchanged from v3.

I tested USB1 on a Cubie A7Z using two lab kernel configurations,
alternating six warm boots of each. The previous configuration was
the stable lab kernel, which uses the D1 PHY setup with a local SIDDQ
fix and local PHY tuning. It is not the v2 series as posted, so it
isn't evidence about the unmodified D1 code. The new one used the A733
configuration with the v3 driver changes, adapted to the lab kernel.
The onboard AIC8800 enumerated at 480 Mbps in all 12 boots, and
bus-otg remained disabled. No cold boots were performed.

These tests used a lab-only DT, not the exact upstream DTSI. It has
an additional pmu1_clk in the USB PHY node, which isn't in the upstream
binding, local PHY tuning, and it still lists the D1 compatible after
the A733 one. The driver matches the A733 entry either way, but the
A733 compatible alone, as in this series, was not booted. With the
required "bus" clock removed from the test DT, the PHY probe failed
with -ENOENT, as expected. The USB1 EHCI and OHCI controllers stayed
in devices_deferred because their PHY supplier never registered.

PHY0 was not exercised on hardware. The PHY0 clock handling has
been reviewed and compiled, but not tested on the board.

The binding passes dt_binding_check, and the driver builds with
W=1 without warnings. The schema rejects the A733 compatible with the
D1 fallback and the A733 without the "bus" clock, and the D1, A64,
A100 and A523 forms still validate. Alastair's A733 USB DTSI [4]
already uses the A733 compatible alone with the three clocks, and the
A7Z and A7S DTBs built from it pass dtbs_check against the USB PHY
binding.

While reviewing the PHY0 clock lifetime, I found a pre-existing race
between the detect work and phy_exit(). I sent a separate fix for it
[2]. The patches apply in either order, but taking the detect work fix
first avoids late register accesses after the OTG clock is disabled.

Changes in v4:
- Drop the D1 fallback from the A733 compatible, and explain in the
  commit message why sharing the D1 register layout doesn't make the
  two compatible (Krzysztof).
- Patches 2 and 3 are unchanged.

v3: https://lore.kernel.org/r/20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com
v2: https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com
[1] https://lore.kernel.org/r/20261207203810.GA3287559-robh@kernel.org
[2] https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com
[3] https://lore.kernel.org/r/20261210-gleeful-cockatrice-from-sirius-cc326a@quoll
[4] https://lore.kernel.org/r/20261130011623.3475209-6-alastair@d-silva.org

Vinicius Pedrosa (3):
  dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
  phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
  phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733

 .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 ++++++++++
 drivers/phy/allwinner/phy-sun4i-usb.c         | 46 +++++++++++++++++--
 2 files changed, 65 insertions(+), 5 deletions(-)

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
