Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696378;
	b=PyjQ7n52QS1XlVOM11+NVcHGrzLg6KkQK7OP1LHI8CQT/enEXjUwWImRgSvW7f5uOSeE
	 9hWk8hEoE04aRDFuu13BBVbIbyTeG9L8VLIVwW9BfmP0aDTCYVAYoGbuJFFxyRUYlwO1k
	 nixNTyIay0OeFBGO/xfp80SVVquq8J5mOSA6Sn2irKh0oW0fXv1gZVlPNeExos9GjaPzh
	 ooH5ZQc4ZPhYj9AzCo/KJNth/DRyCg6wjiJfLgZlrN6/Dfy737u01+s87S1q47g8+ZP9G
	 +X+ic61fhE6FglcI8esl5jbRZMnlrpkHlrpijE7dQB9lWSEcNtTow9bdOTJOpoG3IYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696378;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MCmQFJNrpa2JTHlW04lXgrzU8qJuMSygqf+yO7TVid4=;
	b=0oPefY01T10pfkBHCDkWHaFJDqx4R3OIAgtMN6xnZ/gRr0t7zoHdtYl3QBqEhJp6n3D+
	 szEJMBqCNBZT4QV+N4hiMZ5gCybNRdYkw1OgPj+CKeJPw7FM6SlgxmRBLFtxRFeg8ylzf
	 0gyh0TZEBue8tCVvSqx4Ja6TxslbGw4spyxKcmUpvcwZsvhovYwqTlPLQHKiu7pnfJmQM
	 ANR47NI97i8v3lZsn7dgww8AY2HNO+JJbrFOVkA4uFs6NSo19yf+ojXcN3XSPKAmM4OuL
	 RAUF8EP5J5s1gZHXMoQ1ripNexjIWKimSF9Yg2ap5BVq68lZI+HKfIe1zoGUnJCDTdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LM5Tu/eu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7659E606A32D;
	Tue,  8 Dec 2026 02:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LM5Tu/eu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796696378;
	b=EGgdhd2YGgOxoczqLzNBiIT+zFbmYqs3jHI8nptZiDdUlzSrshkQC4BtAlUV8pXI+Ky3
	 zDEvMron9VOH/DaXrVApm9WocOGqr5a/qLE6jgm0MwJh9BWfwpD9Hhx3AooDC1vLtC1Gj
	 MMyKAlP52BWQZvqHQ+k3P92D3sZ2cp40f5TaqlFKKNF75rsuHH/E/pE9VHHQGlrI49BVv
	 99bV4Kfrem7uetWNQeg8oWpaePHqYa1LMbt0toKAvp2Biz5wjViJi001JLV5ti9cLjCj6
	 9YV589nTUxEKl5ym5qhjV7cymeXkpNANMl5uHiDtJsNQx+VUhvAIMU7W13pA+SPG0yw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796696378;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=MCmQFJNrpa2JTHlW04lXgrzU8qJuMSygqf+yO7TVid4=;
	b=Zf9dKR6IVTEkkcpNV7AldjyJOcWPCyGXaiCprUstb/RofC29qOLPjrImkX0VVeZt2D7D
	 pQz5ATeqKQY1Z9ANzL0aEt2PaWZbnD6wGy2F5EA91ALckVc5CZroYR0jO+NpbthbOGQF0
	 c9AfhiBgNI+d/DXtame4Om2P5zdmwY4XVb64WpcUWsSnPhHJI0UYE7Vej+zfYTmWb/vYA
	 NeVb2hkbqrgyTHenfSvNJwVcqc10EtJVyk1nj1dYc1W2l5AVNw2wO3mT9x/P9+D/9vqfR
	 VOhyT+nPTdj1Rf9NxA0TUOWgX24wAPO3FIGyxmIi/nMimYgIRbgt93yx1Vu2+b2nHAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D61C1F00936;
	Tue,  8 Dec 2026 02:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696378;
	bh=MCmQFJNrpa2JTHlW04lXgrzU8qJuMSygqf+yO7TVid4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LM5Tu/euRd7Pk+l80McpzKE5Z44uqHILO2FSgKX2AA8hRVWrWqGOkI28kj1C3FHvR
	 GtGzWuU0HKydOOgH6dY9amf//iIsdfomSssXkaFKhtEQi05KL3pIgY433YWWqbFlRl
	 p2gfIZybAhBDANcR2hO+PgpAVSiXwjJ+Ur8vlLf8VP/Wbz3XVdwoQx1c1f96bW0S98
	 oAt5QWnZ/GlOlN8+o6C9u2LuU4mNnWmw2h5JvC+DpHyDJW/T6jM7tnO+UiNa7kfQXI
	 6Ib28zMCW9B/hyUkk+7a0c0vV5R/lFLp0ZgK5vb/HRD799nA2D5Xj8ErDZ92ZwcbFw
	 qoCUkPv/6AVdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E05CB510A9;
	Tue,  8 Dec 2026 02:19:36 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] arm64: dts: allwinner: Add KickPi K5C
Date: Mon, 07 Dec 2026 20:19:35 -0600
Message-Id: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIADdpF2sC/22NQQ6CMBBFr0K6tqYtpRRX3sO4gOkAVQHTYqMh3
 N0WNyxMZvOS/94sxKOz6MkpW4jDYL2dxgj5ISPQ12OH1JrIRDChOBeM3gugZqaB01yXqIpaSw6
 SxP3TYWvfW+ty/bF/NTeEOQXSord+ntxnexZ42v3rxmPUVEpz06qyAXbuhto+jjANJHWD2Jt6b
 4poYg1CyZLJCszeXNf1C9jbr7juAAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796696376; l=2608;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=oxV7eYlO3z6+QV+FVveZn0pwgsfQNQXtBt/z1e4StT8=;
 b=1LCmYpXipU6ztid1IYWvB44BZmvkgbH8wpUEP7ApAe5uxIatvSvzeny7fnQ6yecWJAiIJML9F
 jWBEiA57yPDDkInOmXNbU6+Kxvo1w8RsrJZW8B1q52g9db1TopimL4F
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
Compiled board file is identical to the one tested for v1.
30 warm reboots, 3 cold boots, soaks of 1 hour and 3 hours
under full load with no errors.
dtbs_check with W=1 adds no warning;
dt_binding_check and checkpatch are clean.

---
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
 .../boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts  | 226 +++++++++++++++++++++
 5 files changed, 240 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261120-k5c-dt-v1-387e65a841c4

Best regards,
--  
Rajan Yadav <rajanyadav0307@gmail.com>


