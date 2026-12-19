Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712358;
	b=PmHE7ZMLGwI0ulwAeN3pTEmDAup064XikeXTObyIvqaa57JErjdtsSMapn+DH/W/tUrF
	 nAr8nyjxWCU8xHjtp+DSWyRhgWqRp8h4J3pdbvRU9pyGK7kT5PyX4hgjdqKmdd3Z2YfuM
	 rVW75u14WH5F8jGWaIOStYPFGt5DD+PVrp2l5jBPTwG6pcmG/hVkRg5DPE9Wt6OeZzIK4
	 CZ3LemaEFuNRLNeL6+sBkc+kcjr+f9EvM0Kep2s4T8ANHuJfwHfoFnkGmR83oRH1PfC6T
	 g0wuiQ2Qf8sI9/WiO7u09HP8PKtAaq/3lg2UixKORxV7RJYVLHg7wpVDdF0j6ZEWFVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L7Egy2HP4qPv4UtxGtVsi35Sbg5YCDoX54BFiIFUi4I=;
	b=RXhLS2/ih4DBo2/HOf0jf2DGSn4PjUavRkkC48RQvKvnHDkGyaImhmHaAl9xyCOxRjPW
	 48Grfh/PmFiI802mEwxsUkloJ8rdqYFz4T+GN1N3jJ9gu+fEq7muZ+7puT0OAE+2Mmz64
	 DqBaiDjWUKMt2pDg9G8K508igQhRrTirzoKzLb/mqRAXymu4krTO61mMSOdDyLnoKal9D
	 ymsHNxO+hCt7AVqQ8IyiswdseHYbDquwYuPSVD/Rrc2LZRkw+CDBIvN/n0VQ6wZSDeSuL
	 ihVEGFg8AKpDUhFuJPB2Gvh80My33lFoOqRnm86pKZAlVOgdBVSvGmByVaqYGVQ0neA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0jhRB96;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E19B606A685
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 20:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E19B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0jhRB96
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso25064085e9.0
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 12:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712357; x=1798317157; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7Egy2HP4qPv4UtxGtVsi35Sbg5YCDoX54BFiIFUi4I=;
        b=j0jhRB96pigFau7NoMAjIoVRyBwvkpJkwbkRbft5JGTwD0GOwA51eiE9q+frVY75I0
         9Yc6IdH7j7fIVGjgvVqkF/W9PMZsY9BE7HY/+h5PX8GaQ6BdVauYrCodcMipCgaMR1kg
         GU9rG1AZhbUqyTc+WDvd8bp2DwvMQGiQIjMhqsilTeZ5Yc6dGVBfqxEk8mgbFBkwnT8o
         G7MTidzn46grrWSfa+XP0gs8AF8gky4fXDa7cqxSbY59Q7MhoDWjUPex5G4fg3bPQQSF
         QBPqLgZpkcivWrdhkVpLHZv+id73B8xCWBgV+TCDGV4cQdPNzqB/v8GJQmZo+Wdw3IKx
         tQeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712357; x=1798317157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L7Egy2HP4qPv4UtxGtVsi35Sbg5YCDoX54BFiIFUi4I=;
        b=t7TiI0yHjaMa8rherkQKgZ4VebdUMEdYMHeRKTvlqztPoNqWDBIPKlsg5INIfkW0Uu
         JPG0kJeT1lxqH8+M75AtYfZlZHSEcmP1MAzY61y0ELxWQ0nSHi5H6v1qJpqOQjYDrzxb
         706bYVP/wYO62swvAmxWgQMmvmGCdH9LSVVVIoRcSyZqceifAmWEnI01nJj9Pd+sFDF4
         sUJahSyk/AG5tv5GKDV7Z5GNZ4cPx3euAqxyRIZI7Lun3/69UJrfyPT3AeESAC363Yl6
         //VRU4qPie5eOfbLBxV5zTMllOPKXt19EqFRc0oM0S1laypYHT2rbWQiu3CUAby5vTrA
         zVrw==
X-Forwarded-Encrypted: i=1; AL+hErHMMOVeb1bimiedo3V9LiZYMcyzXnbUi5CTwW6VjNkQLbLGyWGYu/DgUs/o5zPmZYWKBFgNLp2Kk8wx5w==@lists.linux.dev
X-Gm-Message-State: AB4q+uE4wTCMry2Z78pEinw8s1dFlKpqijvHoLNhkeHNJrTgyGImEFeq
	X67K1EFDcss02041a5br3lYP2mT6v9LkgEvqyylMtvk0tlFZOr3J/kGS
X-Gm-Gg: AZFdTZd9+vaw4SbfslPRXnKXSg8xS+dwPm6Mj1mpqmL3nYoPBQr65smh/TDMDSGpyjE
	npikH9JmtLHlW4hJbtoM656+Vht8FWyRiNhDImmgvKsrF/XE9Bgw9gd1yGZWSW5X+FREqRDsB+T
	/mXse/Rj5np/rxPeAi1/Qo1iotHZTdWbIRQZtfniW9yGBKtgrh60jQIgOLuor0k9PlkocxgiSXz
	4zqamEv8T+D5Ho6jYcLua6C0OUUv1kECWs3UJbi/vDJycbcAXPXgar0as5DDMX3fESHoEFTQRop
	RfxARDIfFzoFRghMEmEd7CwOdv5SXHvNyU5rX4qW74Zdo4fxAuaQzotuSeHm2L3jdpkQl9Kqgiz
	PegsNCNRw1GV+OIi0ch4brdfY1iCYK1+rzMOuOgYEuVHoRtxhpgQ06arhclFOSb3zqqt74l7PbD
	nm5G39l+Q22g+iAK8bAlDiDHyA5oqWsMTjz82zYEHsKIO2nzyxa1A6WTld1TnptJwSn9scYoLYc
	6Y+gWGinFAEZyFEXsgu3Mgh55Q1dPOogGbFkQc01N5Fb/TV8EYM2PFFz1Uyx7T8PCfGTVKhxXw7
	cYvirRfw5RUAYh+jcX2FDXJjoCF8mXDmp7jwaP8JtZQh8pnqtBE3quCzWXOis/TR3ZwuqVoQulA
	IDwl4E6YWGAYZml3XbRmkZOhleJ26OEr8nmlBjvTwboc=
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr35274105e9.27.1797712356634;
        Sat, 19 Dec 2026 12:32:36 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:35 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/6] clk: sunxi-ng: a100: Allow audio codec clocks to set parent rate
Date: Sat, 19 Dec 2026 21:32:05 +0100
Message-ID: <20261219203215.343285-3-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

The audio codec needs 24.576 MHz on its DAC and ADC module clocks for the
48 kHz family of sample rates and 22.5792 MHz for the 44.1 kHz family.

Set CLK_SET_RATE_PARENT on both clocks, as already done for the I2S module
clocks of this SoC.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 drivers/clk/sunxi-ng/ccu-sun50i-a100.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-a100.c b/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
index 1f81c7ac41af4..1883b2508d65b 100644
--- a/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
+++ b/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
@@ -616,14 +616,14 @@ static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_dac_clk, "audio-codec-dac",
 				 0, 4,		/* M */
 				 24, 2,		/* mux */
 				 BIT(31),	/* gate */
-				 0);
+				 CLK_SET_RATE_PARENT);
 
 static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_adc_clk, "audio-codec-adc",
 				 audio_parents, 0xa54,
 				 0, 4,		/* M */
 				 24, 2,		/* mux */
 				 BIT(31),	/* gate */
-				 0);
+				 CLK_SET_RATE_PARENT);
 
 static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_4x_clk, "audio-codec-4x",
 				 audio_parents, 0xa58,
-- 
2.56.1

