Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797198268;
	b=X9/kHcIABx7HYhAKMQCdFGahXdOQ8F8GK6sfWKebPcmUyQa/T5zykC2a9TVr/yTgYuKO
	 jbMCsPlBZ6eY0nJgF11+UaRk+3L70CbiQtpiv9nsqfh0XahqyHnKiDbSB4KKwnv5tqdzm
	 zwpPct2qWhy6/m+TBE4JfZRrWN84mRv3WisUGjBUZh19z5LGXNkY7IOaYUo/g2oGhO5VV
	 qVxbJnsMHwVz86kZHOuKYKnHSfE6TkwSWaN6+tF2ncfMKJLVm/khbwc2hVcAQdT89vc+8
	 uHsUzYf2HkbtIRYr13mDXFYQ8ZLCRRtxgXLKKsQnrAiEUssFoKX28aHIg05XrqlfqbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198268;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D4yGG364elfKTy+9qsNC72MOTfyUWMwlMKIWsVuwOcY=;
	b=qOgkxZPnP5Yxq5nGcyJSvYA9/BT7x0QD690dIhMPU6q/q4JOdx7pNTA81U7+OUvYhM8Y
	 2LjelxDQetGjRfNtxPaIfS9O5LDqjUclww0l7U8QxgXrecxPOkAYTizpgpg5HuDwzMcOG
	 N9VqknDhH/rexTmqV5J3mV6fQPaUpZZ3yXNKj+VL6WMP9qCpUe9Ps4esgUeWTKtq0oGkk
	 biZzD0iJMP8eTXhBXbIJz4sgE+8Jbs8aFd6vNrsd3CiwN3UOeY+WuleQf1bH/alBxCQS2
	 HOHUyCJal/Yn4SHUxwAhfnQtmbopfKxE5vGKWxk6YjzVSW6b6EmkxUH6ReiQAwpz2/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neQL6Qjj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FEF606A327;
	Sun, 13 Dec 2026 21:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neQL6Qjj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797198268;
	b=084IJuT6ByC4Ug5FLvrR6+BS+mZ7JBKb/I+f+vWHlDl/wZDeOglf2V26rbw3myTw/Zu7
	 KpFtVjl2pnZM3YkcNTsICJGIYOLaETVSUrKBkJ/J/UB9iDrDn8ELErcZpQePzKO2ehl9a
	 s7qXIIGUrG6PfYbzna4l0HtjqF9NOaxvx04aVUMXvL7vRtglrJViaeyTUn/zgN1xrQnoi
	 EYBqtgp/NO8m1wxZruESi4LjRI/VRiwwmIjdpQiy+FL6NXBumh/3mvhVbecltGftRWOIW
	 L9ecxFOYs/nQs5mASGFu7+4RYWoQlXgPeaqgXFTffFOWLFfC3OzFGSuBmfgOn5q1Z/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797198268;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D4yGG364elfKTy+9qsNC72MOTfyUWMwlMKIWsVuwOcY=;
	b=j0vcOsDQaEFLIkRpIX8Eo0AAwH8LoXgmZv7BByidHEuknvSOnnZ9yD7Z9d5dzCFCZMJD
	 k6FnOgnRDJm0PFZuS5EZiQw6NMmHBacGc+Z4XTPDqGeAD7tuI1x3LvIh0quwTv6/+IQZH
	 IKGVOOPNoE2I3gESGlWz1M7Uht5h0s25r8jOzcEDAdKveoMGljnH70i6I4Et6wc3O4YQc
	 /uAgcK9XndmJxNum7OZQ1aTaYycvQEODcVZD9sNCvHmqdaPU6IuaPyv+U8U9KuQfSeeBB
	 8vAqhsAJoFdGibynxT7A4p5lixh5sQF19UbHzcKSUfUdYfVTrlLD7gQR46TUHlJtzFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 055EB1F0156B;
	Sun, 13 Dec 2026 21:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198268;
	bh=D4yGG364elfKTy+9qsNC72MOTfyUWMwlMKIWsVuwOcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=neQL6QjjpYDKWm9HP21P7rfjycVRtoSWBv7oisErXxSpk9FLC3XbD4IU+O5nhhb48
	 o6k41obZLqSZRv9FypIMd/WFf2UQu3d+QOxvYsMabAKT+khW6+4Ctmo1DlD5GXN3oe
	 eUChbr0MFDtWz2Dhc7XzLPxNGm6P+/+Ka6RxApRFTEB2I5PSqZbMeqXXb0fFAIFeJX
	 0QwlZWYrBZ2nGdnpLYkZ1adiV3LtDiuWWnWqfdPU2UTitE1pZQMXkJUsXuGM0/MBDp
	 elKm6s42LISnT4KcfuMs67kkIUjn8jEVz5ij9dsAOp9n1PE0J0D/hXFhfbN2MANKdY
	 ga5cVGiJwx17Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8247253704;
	Sun, 13 Dec 2026 21:44:27 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 15:44:28 -0600
Subject: [PATCH v4 3/4] arm64: dts: allwinner: a100: Add I2C3 pins on
 PH12/PH13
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
Message-Id: <20261213-k5c-dt-v1-v4-3-9405dbdd8940@gmail.com>
References: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
In-Reply-To: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797198265; l=1346;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=9BXrjqfrfff9F1Px569KaCSMgIZrH64PZ7wwpIZcxgQ=;
 b=rxFs1iwT/t0YrcuwjZZfnbM95p/UrbV5xo1Nsy3KC16RoQBN0YE/v4FUQFwCuJdgFe6VzVdYT
 A/Tl08o5vzGCwgYp5iMCym4twoa8jFsv64Bp+YUAxh68FNq4uVWtH8L
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
Reply-To: rajanyadav0307@gmail.com
Content-Transfer-Encoding: 7bit

From: Rajan Yadav <rajanyadav0307@gmail.com>

Add pin setting for I2C3 on PH12 & PH13.
The KickPi K5C's RTC (Real Time Clock) is wired to PH12 & PH13.
"/omit-if-no-ref/" keeps the setting only in boards that use it.

Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v2:
- rebased on next-20261127; no code changes
- moved AI note below "---" line
- added Andre's Reviewed-by

Anthropic's Claude Code (Opus 5.5) added the 6 lines in v1.
For v2 it rebased the patch onto next-20261127;
ran dtbs_check, a W=1 build and checkpatch.
I reviewed the code line by line, ensuring correctness and purpose
of change.
---
 arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
index ba6020989ce9..8ce214db1e5f 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
@@ -210,6 +210,12 @@ pio: pinctrl@300b000 {
 			interrupt-controller;
 			#interrupt-cells = <3>;
 
+			/omit-if-no-ref/
+			i2c3_ph_pins: i2c3-ph-pins {
+				pins = "PH12", "PH13";
+				function = "i2c3";
+			};
+
 			mmc0_pins: mmc0-pins {
 				pins = "PF0", "PF1", "PF2", "PF3",
 				       "PF4", "PF5";

-- 
2.34.1


