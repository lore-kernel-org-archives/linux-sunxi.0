Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192767;
	b=kpnpQ5QDlvuJoEBZM2mLmpaBfNh1jiKN9Y8QXRPR8W6t1FA+7fA3w4ervmgRXDjXPghr
	 AGxpQYlI2sq0T2n8tCStjVkYKcrMzwBSbaujjZj+Ug+p0bDzpiRX+w3agMcrT7n27E2/S
	 XjQViul9lXpJGpandaJcYgY0uwJOUL46y+iGqT34wywKq7IMJL9x1UGstyVNDS45cTScN
	 5V7z43U8kw1Q5GYHjGsCE118AiAz4IIfoPe2HFfXPLahGYKj9ZSE6zMKw6+SBjjVfX5kw
	 KgVIuviJz8iCsQR2zfYvG0qZkQ9bIs0V7mqn2ldzkBUhHyYHidSceBx3KUfPhhI56RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
	b=qpWDrhfeE5SlcTwrMKIOgasGY06gtSg52G5zCQyeIfINdeaQ7WpZpNfTNDjMbMVd42Dm
	 QasXEsYpVvnAJawWWxziC/dJVEaUFahgj6FIaQp++eTVHTNEc0CdHB9WDBBLY4RSJZiVr
	 tgxlTQDxxBa9LQ8mQBTSV/39fS5cjn9K3U/k/AgnKUUP9A7ZH+et4gAMwdM+jvyDs56iz
	 isjdEPePvCzbeReP1Po16GF3wvrafEZ3dNlFChbIYWwNvgueRRAudBSRCxG9t2Kzq6FTL
	 SUigpFKyYh7vtwvGyrJZXLMob8lTgEZahPiukiTtUG9Jhp2KyzHQ6ZH/lmhSpTnHu/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=od62JkYP;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D7B606A33A
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 06:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D7B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=od62JkYP
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71ac798b8bbso7528692eaf.1
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 22:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192765; x=1796797565; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
        b=od62JkYPKk8aG8wAUL6IOyJVMJaESgQYfP2yUeDbjV46xryksGSgkzGBRRjpjj8o+a
         8jTQrxO+WSp2/J5capSTZ+np6+bmDNr4Zsc2NiTs/4qdVgngAp6ZxBkMM+Zsh7Y5yjkI
         usoVDkiqh2ucZJDlyq1Y9q7QyckeDDTv4EyO/uhymdMZjApVrmzDpyNpZ6Jmr45o8MXW
         iGk5lsmxpnC7Jh59w4P4ANtRy8/6ARhq/4b57m3iIQ/0uZSyLrUYEXK27G51Rng/M1oE
         /zu2Gqis6oScLemGAnNFiiKMysFeLrVYVTBYXB1GAtgzwaPr8phFFj4NPqVWIJrFTrMP
         Sv+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192765; x=1796797565;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
        b=Vl11OvYyZBLL79escV1ISrI6gBLit29yIWCq12JZfJ7/kiFwE9aleh8sO7NW/FNOOC
         cgSv0JM6nf9QuNrPYyXCbRllXxSYSFjw1Rpex3WwiyeC4Iqy8qnceoywbQ+HK6yx/iw9
         mQsJirlq7F0jDajSVtYudffJHKxhrXxFvp7oL3RBR4wYBi0kNCdwDR3DBtMlcLXfoFW4
         RtF3jdnBFxLFfOS2EKF36IJd3DNNu7jrXOSEyPehPDYBbj4QvXxfSx5ORFI1c1lLmkVa
         h4W9SbeMQovUWmYBVP1ecl0c6o8MQPVdrC37Rk33mFZlLpo1Apv3q6MReMaMz8xZo4kP
         FL5A==
X-Forwarded-Encrypted: i=1; AL+hErFizktHSBhDxlXdIdivEVj+5+X2aSllK6EyjMXF4DjDIMJgRjZdE6A2Dr1i2eL3rWLFIvNmbx9vIFLQgw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9u0CsWGIEWsoKPnhnqmQjLgY8wNlDN9LoPqr45AOKdAE7P7eUX
	PoZ6DifP2Wd/Os3bUc8ElmxmpXrIUHV9FLAMS6n3eW2lg+MR03ewJab3
X-Gm-Gg: AZFdTZcTPAn7WqvrZtF9COZrjQ5qlP7Pxm1Bjj5CsbrxQlsx3JGszjX44T8vsYxI0KH
	/j1QLPNS9rRXcfDiRsOdujc40Jd3MisrK3ZLC1WDzxgWKSWVZkmLwiaE3iBhdM3XVBRWFOhp2qx
	EZGabgwElicnhPIzYaSDX3X5H8JPB7HtA01cQxPceckUogmXmEEvD8zOuVS4o/F030pBHLKFDXk
	F9GRodUbnr/r1jrsB7gyOeGtC9X58B9m1AGHaAGLylml1MK/S8zpFDyPxmzOEHTqLEuhle7WylM
	pw3skYTAIdMamIAn//uoRimeXeeQ0HJ8QqYfDCZ83bayj8WJLHp7U9uaAnIho1zUM/3bfjVXKmh
	cOpiyZ5l0TBaAGVMMLjNIlx2MKTACiPBawIY1rp2g4pyNYAAEAT13Wn1WotO8xvru4+L2FXmpYH
	gskzzUIMrAWjZNZ8qVbuAiYkq4ciXk+AfPyyxE8DT1npwu4BBaBr/Vp0RWydTCHBchc7PQyA8P2
	tnPTY6UzzLA/SH+JM/Fgy5KAUFB5YpO0p4EyJpifR83D5/v8gzkGNVwqDjUDg/U2ElcdRPoa4Ew
	4BVCxixrChR92RIH1ADBQBcaCp2hf5Ywar8vwG4AOts81relbQJnqd6DyKiM6HFTMVolej6QffN
	k6MRqu1r0FU2K5/ng82pkP47OH0/yEZ0AzuEXDdiK42qvV+sA6RqiP7tC5HVgcEzK7poKMQHW+x
	AKXDDS6Kqf32+1GJuaApgw6oDYVC1yS7Cg/7/Q9K0vu0HVI+nvx6p28w==
X-Received: by 2002:a05:6820:1391:b0:71b:7e03:9d32 with SMTP id 006d021491bc7-71b7e03a160mr19502447eaf.90.1796192765317;
        Tue, 01 Dec 2026 22:26:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d766sm33499846fac.2.2026.12.01.22.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:26:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 23:25:43 -0700
Subject: [PATCH net-next v3 2/4] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
 with tabs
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
Message-Id: <20261201-submit-sun8i-rxall-v1-v3-2-01aa6280e6ae@gmail.com>
References: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
In-Reply-To: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Use tabs to align the receive mode bit with the receive error and
threshold definitions in the same register.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index a7e4fca50141..8377dc798537 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -197,7 +197,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 #define EMAC_FRM_FLT_MULTICAST          BIT(16)
 
 /* Used in RX_CTL1*/
-#define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_MD		BIT(1)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0

-- 
2.53.0

