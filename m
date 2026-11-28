Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795908778;
	b=syFNYhkU2ajWQTBFpNL22QmJfLIQSH9HaBCr2Caut3mMDLkghsSJB6VNCF8tc+87OVDX
	 9IIYHi5rc1Yj0V7trbdDny1MseUSBv3GqJ/FcAfeWWmMS/+6JxAKmY2Z0Ye3ctm4rR06+
	 SUoGu/gV/0d8/fK9HZHPoWVb8h7dNMQf4FcoilRVPvf4a4BoWeSVUYdTTZXLX7dQM1LV4
	 QHg52BoJ89zKgprQz3fkdtU6FWKjp3uKW0iWW1Jk1TotdQsgBq5lnDw4RU8KBUc+Uyj8Q
	 QKrfrWAUN7DBXAm9u/I7mTP5AQAN3x16pgfZqg0yU6jAvn593PtxXlei+cS5+KC/F7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908778;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lLn5EOjLbJt99zPqolCyBAtiD2LQHC4Wt09vNQwvWNk=;
	b=pSZIdkuBg+3Po1hRi2ei2DpDbDVv2ib2d7z7FWZQ4hhHPFAl5JLC2I2hmGgDSCRjjf1W
	 xAexbWv992RZJv4JdydC6f8aShzDnVY9GWYNJFLw3SYLVx+oykUBV+w84XsLyI8yRdeiM
	 rgTbVwBxMLGCfk5lablkNiZ7vU3k7RlVmGxIFUoATqQ401ThFhHQNec/p+LXlZf20NYd7
	 bfqXqOeMCxOdQsnRp9KlhAUjNzHkrDMJmxxjipMq9byaBaG6bW2bcVREF45IAlE89vwDI
	 5BQKIT2LISKsrxF7LFufbMVFY0jZJqPQsGs4mxMIBuJ5IzBqzmhChdFa0+MX+fdqKgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToMwOU6a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F6C606A325;
	Sat, 28 Nov 2026 23:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToMwOU6a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795908777;
	b=IT5e8s9kI3RLdXgfZ6fC430xR46Ysg3nAOb4AukMTTn7dC5tuDsNBdTGZSiNcRBTiK2a
	 puFsn13qDsi64sYNMv5xrHv5Vne2FUvqCk9+Py2Gzz0c9sQxeVqVqlKhzdptwxOZo7gzS
	 ug9rLm/nLgT/6TCa2MAC91lu1U+Ft4XJFJILiLkzlJzrD2tGG7ARIuuYMmHc15YTI4Z2/
	 neo5Uh8h32ufrlEzi6TpEyivSLwKKVpM5RaiyH0OSpU7OQ1hN4hthlNYTi/cTmpisZEmK
	 954PUiFUj4SVKG5hD94Ks4P4m8awzhyv4igITlJ0NKsCga4m6q4JAtEgpFEW+6wKirQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795908777;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lLn5EOjLbJt99zPqolCyBAtiD2LQHC4Wt09vNQwvWNk=;
	b=Q6RUKGKsv3gW1BG9W2U8zCdHDcK3SZfNvsUoIseWxUk+uwx5DB4Yd6UMeZBaSC33GyQ0
	 NJx324M2MGhdSfdoSyqbk1CFhqEFbGWOF1UYKgXn6/zF8uDLfSZ1i8eudQsRSV0+y/HIL
	 bHvBCwYV7Ne9d616q+xBiP8yIrAw7aX6hCEknxoCvAzolA/dDv9+m1g0ErNlJU85IbZil
	 yZZriRWGS4y9/e42zgzPSUYISqBA/4lgNY6/kymE0zZmg+iRRTgWQ1hzsIYPaji0JdgS0
	 lzErAEr0S6x960i67gFgha1ipeDSUAtVYFJprHxVuupFizAZKuDXh27TSN62+CqLzjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1CB21F00893;
	Sat, 28 Nov 2026 23:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795908777;
	bh=lLn5EOjLbJt99zPqolCyBAtiD2LQHC4Wt09vNQwvWNk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ToMwOU6aW7PwFCW0Pq/kf6bkr2yj6jSGYQf1AmFMhpgHDI74xXX5RLh4W6W2i/FK1
	 cdRP+zDj2WkUwEZx9Cw9u2egwC/VVufEDbDRtLcax98weRdwfCfnzMP/JThvNIRUZs
	 BrjB6u/3RJoXg+Sh1GustZpp5K6pOhNBHTEL864uz8p0L+T17kOLZmE42sq/NmB7b6
	 lE1YWPUYClxV+7HfgTlNZDQoVYZFTQ5KDLkAj/aRXV/8ujoaYvTIC3hMRWcIlnSatj
	 +NYLx2YJ29xUQDbRav/jQ/NOYbf0I0Z9WxZW4CYVBk5p/lPFR37KbZ9F70oWstsjjf
	 lEjDGHTzJUM1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0FF134E2B4;
	Sat, 28 Nov 2026 23:32:56 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Subject: [PATCH v2 0/4] arm64: dts: allwinner: Add KickPi K5C
Date: Sat, 28 Nov 2026 17:32:54 -0600
Message-Id: <20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAKZkC2sC/22NwQ6CMBAFf4Xs2Zq2QkFO/ofhAO0Cq0JNi0RD+
 u+2eDV5l0km8zbw6Ag91NkGDlfyZOcI8pCBHtt5QEYmMkgulRCSs3uhmVnYKtipKlEVbZULnUP
 0nw57eu+ta/Nj/+puqJcUSMZIfrHus5+tInn/unGcmbOqhOlV2Wl+GaaWHkdtJ2hCCF+YfwkQt
 AAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795908775; l=1978;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=7o2q8CAVmn4F8suBzsZnm2bnMMpXk6mhTAZ59CtJUI4=;
 b=sycHswf7f76sKaSZl1bWBJxwSYy5qhQVra7UevcqfhFI4s2TF3+9HDSp6dTxnpD2O5gXkBrvs
 +3sbj0PQGcrDHqEI7kxA0ALuvazYAlHNvYH1wUsum2mDkkUhs5l7ZD6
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
 .../boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts  | 228 +++++++++++++++++++++
 5 files changed, 242 insertions(+)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261120-k5c-dt-v1-387e65a841c4

Best regards,
--  
Rajan Yadav <rajanyadav0307@gmail.com>


