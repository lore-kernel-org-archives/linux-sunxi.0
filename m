Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797198268;
	b=09QI8K0V0jdUWmMJN1PUdsAEiCYBt9SBLhGqE4DPSej2QuLBxmMauNGxHTdUEPm2iMY1
	 oq8mTD4cRIEKkXi88ZwEa0tSpq1ITqDu366WOVBrvp4ldIRJzI9aZWidvmFIwHK6GvfJN
	 nJZ+R2WCEg7zNI1Strkwn/R3bfFflxaGBTlgYWPqf1ET0MoA66Sde1FNOCRwqL6tM5zHM
	 G0ObAlRVwcKqM4gkLTUQCrixPacf4LmdFZQ8oCMtNpY2xWOniKHC2bHajWdlJRDDPZuFt
	 YbZ2XMHqfp5c9ENcXzXKCJM5t07VYRj5diHSJznYbMtWDYqWuh6HQd1oyAtAUXyLwpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198268;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0ZhphgQwBHJGk5YRG+HFURdmNN2JRZQ03idDxKUgfDs=;
	b=WmUFOQvM3LXMTmJqT0B0kny46aynxz/lCDLsEIs4LT2K00Qb3IKo0768m4bfxi/yBIku
	 K1SWY+DolDfFycemLUtzJWc/74tpFUk8mU9MOTS/OmJrbzNHy5RSNTFyP+apLVmz47Z51
	 XkYLGNugcTLL80H3bQxO/SqcV+O7WogkvCm0wjV2VXu0dVkrv9y2A9N8aVWnk59sU+L5u
	 e1Yp6g4SyeD66uBtiJvwnV6F4VobdHColw7IU12x4dPoqLmb59eM6sISa5jrbE9p2O4kT
	 K5OP/URQw+6uSRM4GRwja7hNO0YcEflOrd9EggC3IFbaPq0dQyNx09ygZtutzVSI9Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEBhFXME;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172D5606A32F;
	Sun, 13 Dec 2026 21:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEBhFXME
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797198267;
	b=E0sLV9p/SyUkkevWMuJsU88YMwGV814y5J1ZxKUl5fEZBuD056nvPM34GW6KoE02J6Ua
	 8aD78Rj8Yv24SKOT+ZYqHldQWXt43Zsh4ectzoItRv3T7n8Ey95BoAAYVyc9nBrWct8gx
	 4HEw/4S2dqCmMEx1Fq1AvwgugYunB5ZHK0LxdZ4lH3j+l20cMhiy368HRafAENsHpQQAo
	 oVR+QdICpv6j8I/CjPCaK+QZeVxLsq22aCUmLhxtE99iV257miS5SJ//aNKMXl/FHxl+r
	 HE00d6ksoRO4mPnECZ7H5Z6vTdVUTjvmuVYinoUdXG0GLBP/GxW4LPk85RMZPPzRp4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797198267;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0ZhphgQwBHJGk5YRG+HFURdmNN2JRZQ03idDxKUgfDs=;
	b=Ka3kE1P5FArVNhU2cyE/sxCeMXCZvNQdMFIfQZes/GfR19Ttio7KrR6XnOiZT4t9ZiEy
	 6uQ9j+Zu9Cg5CE9fLwyXUBl+GtwW8OHCWgdUoVS+e44L7dRW6D1cVBDhfTxOmBNYuQ8r0
	 6QDmltmMsg0vTWa+82FnQADxlJwMFeaicUNGRbEk4yQN4bKG7g/J4xpU49KfsxLgmBSHD
	 ZLXugFhEndmsdh8IrTuxOoZrrO7kKWDwzg3Y6CXBswzA/6xhC55xKzSbsWR3dh6z5Z7k4
	 RWL+0TAWXx+L3lfahwkohJVBM2Jlrgjo252RIMGQrYrgF0xM8LX7cnS4eex+4Pmlbgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 017E61F01568;
	Sun, 13 Dec 2026 21:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198267;
	bh=0ZhphgQwBHJGk5YRG+HFURdmNN2JRZQ03idDxKUgfDs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FEBhFXME0B1XxjEOhR2kjtWBio0Gi0MsAbHlTk8SIy7ZOuviILebKAjoB//fi8vL5
	 PtRuEtskf8reI34dTUdLh2krSaNmzRgv4GaMvP7e3tluS2KHGT2oXCcOTz3R5iZV3q
	 9WaSl07TDgcjQWh7Aft5ejJK07lvKZ9Ts+E/Twa2bO1un48TuUU2zAUOKrSvZ3gSYC
	 /xb2TezGXCxBUdqqcmA5hfOJXwo21FsmPryao18iIkpe6MGv+8ENLrF5ql9jz4o60Q
	 p1JTRIC9y/DPHEX6lafpekyDB2yclI4CoHMRmvNh0Yte2/vz/tLmUJpFTd5oEs5hsd
	 yfLxYSfDb7mYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5FD86536FC;
	Sun, 13 Dec 2026 21:44:26 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Subject: [PATCH v4 0/4] arm64: dts: allwinner: Add KickPi K5C
Date: Sun, 13 Dec 2026 15:44:25 -0600
Message-Id: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIALkRH2sC/23NTQ6CMBAF4KuQrq3pH21x5T2MC5gWqAoYikRDu
 LstLmyMyWxe8r43C/J2dNajQ7ag0c7Ou6EPQewyBG3ZNxY7EzJihElKGcHXHLCZ8Ewx18rKvNS
 CgkChfx9t7Z7b1un8yf5RXSxMcSA2WuenYXxtz2Yae/92wxFsCqmpqaWqgBybrnS3PQwdirszS
 6VOJQvSlsCkUEQUYH4l/0pGVCp5lJTzGpSiSuhUruv6Bj2TRnMoAQAA
X-Change-ID: 20261120-k5c-dt-v1-387e65a841c4
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <paulk@sys-base.io>, 
 Rajan Yadav <rajanyadav0307@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797198265; l=3117;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=ugaW/zxHHgsjHDWziuWC5nNpK0Fg1f74ML1u0QyoHDo=;
 b=RQZbdFzVzoKCg70k8QAXjlVpNhl297bhzQwrdQKNH8kWeisi04YGs7d8gWHEX9CwW9zERi29O
 q57MRT/HnMpBXIu/dvBHbXcvnE/Y88HtDeitbpwSo3hjQZ1jX+P3KSo
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
Reply-To: rajanyadav0307@gmail.com

The KickPi K5C is an SBC based on Allwinner A133 SoC.
4 patches add:
- KickPi vendor prefix
- board compatible
- I2C3 pin group on PH12/PH13 (for RTC)
- board device tree

Testing (KickPi K5C, PCB V1.3):
The v4 DTB was tested with:
2 cold boots; eMMC, SD, USB hub, LED
and cpufreq work, no errors. Kernel now
switches off the unused DCDC6.
30 warm reboots, 3 cold boots, soaks of 1 hour and 3 hours
under full load with no errors (with the v1 DTB).
dtbs_check with W=1 adds no warning;
dt_binding_check and checkpatch are clean.

---
Changes in v4:
- 1/4, 2/4, 3/4: no change
- 4/4: dropped redundant DCDC6 node,
  comment kept (Jernej)
- Link to v3: https://patch.msgid.link/20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com

Anthropic's Claude Code (Opus 5.5) dropped DCDC6 node,
re-ran dtbs_check, a W=1 build and checkpatch.
I reviewed the code line by line, ensuring correctness
and purpose of change. I tested it on my K5C board.

Changes in v3:
- 1/4, 2/4: added Rob's Reviewed-by
- 3/4: no changes
- 4/4: empty lines before status were removed (Andre);
  added Andre's Reviewed-by;
  ALDO3 comment dropped;
  PL supply shown as comment in &r_pio (Andre)
- based on v7.4-rc1
- Link to v2: https://patch.msgid.link/20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com

Anthropic's Claude Code (Opus 5.5) rebased the series onto v7.4-rc1,
removed the empty lines, ALDO3 comment moved into &r_pio,
re-ran dtbs_check, a W=1 build and checkpatch.
I reviewed the code line by line, ensuring correctness
and purpose of change. I tested it on my K5C board.

Changes in v2:
- rebased on next-20261127 (v1 failed to apply for the DT bot)
- AI notes moved below --- (Krzysztof)
- commit messages rewritten
- 1/4: subject shortened, trademark sentence dropped
- 3/4: added Andre's Reviewed-by
- 4/4: dropped the AXP707/AXP803 paragraph;
  Ethernet note now says the schematic shows an RTL8211F
  and the board has a Maxio PHY (Andre); DTS unchanged.
- Link to v1: https://patch.msgid.link/20261120-k5c-dt-v1-v1-0-d9681df67bc0@gmail.com

Anthropic's Claude Code (Opus 5.5) drafted v1 patches and their messages.
For v2, I wrote all messages. The AI tool helped rebase the series
and ran the checks.
I reviewed the code line by line, ensuring correctness and purpose
of change. I tested it on my K5C board.

---
Rajan Yadav (4):
      dt-bindings: vendor-prefixes: Add KickPi
      dt-bindings: arm: sunxi: Add KickPi K5C
      arm64: dts: allwinner: a100: Add I2C3 pins on PH12/PH13
      arm64: dts: allwinner: a133: Add KickPi K5C

 Documentation/devicetree/bindings/arm/sunxi.yaml   |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/allwinner/Makefile             |   1 +
 arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi     |   6 +
 .../boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts  | 223 +++++++++++++++++++++
 5 files changed, 237 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261120-k5c-dt-v1-387e65a841c4

Best regards,
--  
Rajan Yadav <rajanyadav0307@gmail.com>


