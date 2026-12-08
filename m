Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696379;
	b=ctOR2clUiqIzlk3HEmD6YJ0vQRbC2rVqD1dqQ/HGO1ke3tUg2DlERwKvwLqMd1xKVh9Z
	 twKdDa8O5dg9Skhw8r8Rzjho3qqOGPmpwr9hWlsW4KthzbDzJQqgWMOXlHfiijXIz797U
	 mPPV/gyDIAPfByxMvryL0gPq4mlb1FTWxzjdv9YqB1nt3KJ2OfFCHbO2JobZunb89MpGT
	 I5j8ueKbCgNI24/aTlQxGF1DzocJqN5pe2AGJWPvsNQxxODUZW4VJVAcx/G9TXCjnf3Zn
	 xrVXw3IaxqX3ZVrCoxqnjhDMLfy+Gnh7lowS6VeVX0lfVjUouWdGHZRO1ibSJLY5k2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696379;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D4yGG364elfKTy+9qsNC72MOTfyUWMwlMKIWsVuwOcY=;
	b=TW+GbxWNxh53YmIaO3KlQG12gng7HMOTQPAz6rX3cZnGlXTyISsa95Q9sXN+eW5FpZpF
	 WMiBS7MYlVOBtzg9rT+mzSUiGtkrO49fqZPPALDNWyw6IuvwHSO314ewc07hPlyo3x2aA
	 BcoO4DXFNdWuafzXvgHx+zD6j6Z7cHPb8NGrrs4puTKUITHBgpB/tvtqnQgM/z45akL+V
	 lEFN4P43Ynhox4BSXllur6Jd6QUTIBS+JJbscX868lZLYCRiPbcu/6hXh2Bd8Xtbv1/jT
	 3iBTF1LtzEcDLhHFIncMygnCZFu+V/JMnAhA4nZWFYp7tfzTWtuIV1rj/YnpJdlA8qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSlacIXp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15800606A33C;
	Tue,  8 Dec 2026 02:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSlacIXp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796696379;
	b=nAiHy0F5MbdBOhs3EAeGJ2LEMY3JfmM2YMlE1LRaSpTdxDrEGYn8JPmthThKJxuhdQaj
	 yH72/ZLJ5LYmQMF8sKlZmomhSpakn3L7O5G96Kda9KMwZFt8X9rL92W+iAa5d8msp9/E6
	 HPdGQa8F83csDSymEqWf21aFMpi9nz7J2ZJYQIqclzHwSJrkMUrIJNIUobsMWBwJO86Yi
	 6BuSOKYJrAl9fcJt2wiNJSEH+sOELLyLiGUDkZaH4P6ULDmoWmPmmFdhf31STH0TpcME9
	 q4bcJDhFkP2+SKPRNJwsAUVenvZp3BEg5oBa44tUd2Eic9xBl2U4FVjudm+q4wPdvQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796696379;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D4yGG364elfKTy+9qsNC72MOTfyUWMwlMKIWsVuwOcY=;
	b=SxOzlVLUzq5YUQw6f7+lis7BmawDIfaw9RMUZVjXyRDi/2eEIfSuSeJuvL3pmXDMcj97
	 yYdyVshy3mVy4HY19Wpk0JfgBI+6UYHnOQJGzhCyFEPwAec/h9ldLa3TV4F3soyvXsnpE
	 /D1FilIRAz02nthfEKDTPiddAt0mewQRo4MaAc9i80w254YVJM34tZXrDTGRrUhjZFu//
	 mYJynGVICGu5GfyxYIVuWu+zZ18jyEsrwm7kV4orxDQ6QwEzpch7LLA/544Io8Qk3gARf
	 YBfThUGGnaJd9gzd+GNB2prLlIJJi36RA07Jr7laKv4nTi0Jkh76YMHPu3tKIegaqtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EEB401F00A07;
	Tue,  8 Dec 2026 02:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696378;
	bh=D4yGG364elfKTy+9qsNC72MOTfyUWMwlMKIWsVuwOcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OSlacIXpaNtSxGSa72g7zM37qe0SSp7tn81h8IKWvXuJDc4l9upVSdURxYJwyiS1S
	 VYL4fXEHJKjzQcNY9NqW6nIGo2rn4YN4k+GQAZn4RP1fbuTSX+gZJ4mB5xjl0L0cFn
	 2IQ8m3Afq89MrDSII3IPIZrVbJPui8N7NOuIT5wkL+9BAJ21F9+1qEulaBx+wbg7ni
	 vupxHgtbD8hWD1yks30EQDTWIifz+xil0MxSi42sLRMRGndyh6bWDtMlv/NaWVLRJt
	 48Mw+VnO/HnJWrPUekm76Dspi4G39biekPbnqkddRRxEIo6S81XD7dJg972y4Q3KYL
	 GEKT4PC1rahsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7AB71510BF;
	Tue,  8 Dec 2026 02:19:37 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 20:19:38 -0600
Subject: [PATCH v3 3/4] arm64: dts: allwinner: a100: Add I2C3 pins on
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
Message-Id: <20261207-k5c-dt-v1-v3-3-e133fc771748@gmail.com>
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
In-Reply-To: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796696376; l=1346;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=9BXrjqfrfff9F1Px569KaCSMgIZrH64PZ7wwpIZcxgQ=;
 b=4OpwWYJ350pL56nLTyy6u242k+6Zdg7DmmchV7fDAqtmSJ3x1SJN5aqmOJ8JHVVJIW9fTm01x
 1+7z5y3xVpDBlsjxUrBK4gMKxzWkBxpoxQz8GsS9+RbLbNTKgPDBJzB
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


