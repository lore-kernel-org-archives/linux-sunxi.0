Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796964494;
	b=4+945rLsai84L+u6pIy21EwD4ixZwo1iWT9/KiW7o/dHUeRdZYxo3q9a413bozkSdYnz
	 cbkTwTzJg04x7L0swHReXW4zYv22TJ9pR7fSSWHyMkVNbvSfvxOQEJcMQ/KRhe8zBgcP1
	 uSBrYYeU6VDUbYUzR0MqHhfpUiwTWvhiA0jgIK/saQSJhJXsen7Dj/4TZQgUqrQvZ/02X
	 ViUYckccw3Q9UtEdCFgs1jIha5ECBYsK5C44RgSRel7IF0zgDqKynnRewWCxYNNFTqz6J
	 7pWnO2ExvVMW+YUhB0TQxIS3fudOvUKhp+h/Rkd20AF1Tro+RVuClPslL+V9+Wg7rOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964494;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=jrIOPJjNDf3ge6ic6mIrZxbPRFKWyh/FV51/Y+AAH4s=;
	b=K8ZgevKo8+Phstl9d/ld0JxjIe7Ag/lDoiboamJk/7aMWgr32k/zCtIjLb0EAplhQVBn
	 rs9Dc5mwPJYbWlJQXQyZoQRMufmJObv9+C39nBvZ+DOj835tX8tED7niW2uJJuo54UZX0
	 Ks28rZlTYVNSTEGWp/D95KN2oOZwWYTyqx0d4E98Zj+PilcGdP5WW5jDxW9YUvpZM+zqK
	 jLkdsq3qvwWlUzJBx1C5q9jLxqLr65ppmuTasnJViZxMcXCHi61YvLJMx6aUBTlHrNnD5
	 dEzlgjnjpDsPWuZKuiP88rOiYyQr7/dyyDi9Zf78QkrF/Z2CgIEt0v1Vvu1ZWbB6x6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FroR8rjx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84474606A31A;
	Fri, 11 Dec 2026 04:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FroR8rjx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796964494;
	b=PywRbcUmiGcpmJNUYFt2p+QFb5TRA2J1iCarrUr8su3xRDHaNK1Yw3VvV4dSN9amyXE3
	 xYoXvrlxjOzsfYAtFf1A0fC6FDwvG6LIsSE8dHvxTBQ6x8hjgGHX/XaqDKbLJznu8aTnY
	 rtHFFHg5IDp0Z8Ycb+cvOP5QcyYd+8XrKR3QwiF5waK256kHFCXxUfnmhum+TcMvkvxTt
	 LDXPZ1FgCIDsQnev19vLXbvF6BhziweE+2uwVZ+gm+6s2VWAzVbq4ECi7NSEGgzBUxWcc
	 pF4XxJiolNXLxD6uNoI/JV+MFhVLYjVPe/PCr/6wV8paTKyYrjuf3wjCs2NKzZFMp/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796964494;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jrIOPJjNDf3ge6ic6mIrZxbPRFKWyh/FV51/Y+AAH4s=;
	b=IaPkLaSEaoTWGbw7Rlh2jhzcIJu3aL0S7uxeOX4eUV5ncwiknWS5GwSvOjB205SuyE8W
	 y2xXvHMCaQlu0b0AFVr9lQIF6+FdvsRWpIcj2BUeRkiIzEdRfQdfFmbWF0EcJolQ24sYJ
	 1HOcJPRmaGYXIziudL+T+6orzbAjoPV18uNN95RfAc5+mIC+cZmaKrp+IGr5aVpsrfP8b
	 BwCbIhq8LbHdMJfKHX3/YQ2T2Ap7dcq2fwkndUcgrGlOCKxWE/BVIusvOna3oF8R1ymt9
	 baH4EmTXvY0JaQ4jhh4GiFjXgw3HKRDHXoB9S0CMmD8vDw4Lf92s8EwaB147s+aE9FQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 859F81F0093B;
	Fri, 11 Dec 2026 04:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796964494;
	bh=jrIOPJjNDf3ge6ic6mIrZxbPRFKWyh/FV51/Y+AAH4s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FroR8rjx12DKqDIRQOu29/a507j+xozv1HViCzOjYhbjaGqhjyIaSQaKG5MtU3Hse
	 pTHy6+jkFDzjgTpcVqsWQ78NAWAXBQp68P5Xg+MxOh60Dt0Eg39sL+n7gn70nrYW16
	 ITja1WI5BwjB25+cTtaxyph+CR/VJ+BQ1spNJnNBn+H72KNHJiQug6H2Lg0yiCBd/D
	 bLobcmuK3/DgFunS8tENzjmrHZWLMYsr2ZarisG63nipmHKxCMB2ICZXjGGGLt/JUg
	 RJAjysvI6U560gRnT1yC3O2UDtZaISYPuUiuNDpriU+070mO0HjB0kCAxbd+XXmjgq
	 /lFotUiq8kaww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6596524E0;
	Fri, 11 Dec 2026 04:48:12 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v4 0/2] arm64: dts: allwinner: h616: Orange Pi Zero2 GPU
 DVFS
Date: Fri, 11 Dec 2026 04:48:11 +0000
Message-Id: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNTQ6CMBCG4auYrq2ZGaCgK+9hXNRpkRqhpkXiT
 7i7RTeExOWXzPPOW0QbnI1it3qLYAcXne/SyNcrwY3uzlY6k7YgIIWIIBuFSr5s8CRNLzWfcmb
 LWkMtkrkFW7vHt3c4/na8ny6W+ykyXTQu9j48vw8HnO7+tQeUIKEoQJlSQU24P7faXTfsWzG1B
 5prXGpKuqpMBRnUvC2Lpc7mmpY6SxrZkFI5ZcDVXI/j+AGAIBFyOAEAAA==
X-Change-ID: 20261110-h616-zero2-dt-acb4ccecaa0f
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Ryan Walklin <ryan@testtoast.com>, 
 Andre Przywara <andre.przywara@arm.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796964492; l=2858;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=pp6a/PG0CxdCncwWxLEZPX+rdfEEcPgoZ/JFFnAw+RU=;
 b=k0d7uhBJg60xBDxyKOHyrr1z1/2VufDDIoExsdJOLd8mXi3NyMgaR6HALALczA9zsTnT6tL88
 O21IlODVQhgDmEeI4CkWVfJTSZQXKadi936o/QoKmHLCNAhA/JAiIL4
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

Patches 1-4 and 7 of v3 were applied to sunxi/dt-for-7.5 [1]. This
v4 contains the two that were not:

- orangepi-zero2: Keep VDD-SYS at or above 900 mV
- orangepi-zero2: Enable GPU DVFS

GPU_CLK1 note on v3 3/7: with 1/2 the GPU rail of this board stays at
or above 900 mV, and the OPP table allows 420 MHz from 850 mV, so the
400 MHz temporary clock is inside the table here. The divider change
is not part of this series.

Tested on an Orange Pi Zero2 with both patches (900 mV floor): with
the VE at the vendor rate of 624 MHz, 36 Main10 and 72 other 4K decodes
at 82 C and above were bit-exact. One earlier run at 900 mV had 3 of 8
Main10 decodes bad, for a cause that was not found. Control runs with a
lower floor: at 810 mV and the VE at 600 MHz, 6 of 13 4K H.265 decodes
were bit-exact; at 890 mV and 624 MHz one hot (82 C) 4K Main10 decode
was corrupt. The floor is 900 mV, the DCDCC power-on default, rather
than 890 mV. "make CHECK_DTBS=y W=1" gives no new warnings for this
board.

[1] 7d86907c33fb, 05006ae70803, e39ccc7f7493, ce0fd2bf5732,
    e51eaff703b1

These patches were written with Claude (Anthropic); I reviewed and
tested them.

---
Changes in v4:
- Only the two patches not applied from v3, renumbered 1/2 and 2/2,
  rebased on sunxi/dt-for-7.5 2a36207d0e7b.
- 1/2: shorter message, drop the regulator-core sentence (Chen-Yu
  Tsai) and the incorrect vendor BSP sentence; why 900 mV and not
  890 mV, and the test numbers, are in this cover.
- 2/2: drop the driver detail from the message (Chen-Yu Tsai).
- Link to v3: https://patch.msgid.link/20261112-h616-zero2-dt-v3-0-1cd2664230c8@gmail.com

Changes in v3:
- Dropped "orangepi-zero2: Add i2c aliases": the extension connector
  is not covered by the board DT, an overlay that enables a header bus
  can add its alias (Jernej Skrabec).
- Link to v2: https://patch.msgid.link/20261111-h616-zero2-dt-v2-0-88d8030fc975@gmail.com

Changes in v2:
- h616: Add GPU OPP table: use <target target max> voltage triplets
  like the H6 GPU OPP table, so that boards whose GPU supply cannot
  reach an OPP's target voltage lose that OPP instead of running it
  undervolted (found by the Sashiko AI review). No change on the
  Orange Pi Zero2 (AXP305 DCDCC at 900 to 990 mV keeps all ten OPPs).
- Link to v1: https://patch.msgid.link/20261110-h616-zero2-dt-v1-0-05506d760f21@gmail.com

---
Arun Iyengar (2):
      arm64: dts: allwinner: orangepi-zero2: Keep VDD-SYS at or above 900 mV
      arm64: dts: allwinner: orangepi-zero2: Enable GPU DVFS

 arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
---
base-commit: 2a36207d0e7b2d347b502f606eb092298d296c33
change-id: 20261110-h616-zero2-dt-acb4ccecaa0f

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


