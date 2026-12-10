Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927219;
	b=k2Ig/TrAER997eaZDIm9iN6c8UyzjOwyyxOdC+DyAvDd5InDWZYHnWnwplzLXkzZDfZQ
	 we9jPyXcPeuMgEt031EIMRT04HbU/frW5WrNskbk0v8fRj/wiN1BkRHLecIHnu+7okHRM
	 /X3346kd/lqvMIWvu6ftxRdFTXMuxBmZgxsUFoLa8IgbINMpXb1jWV08hqNbej5GCBBgN
	 BR8p1YaKlpQTs3uQGDktJ7kdtkI7Pg1XyTYM9qbGS58We4SRpb3hehm9F+ZAGDX1cPcov
	 vJUu3DJWiiDqfcryfX76Zr7uaHDT2hdMA/mdC4i+RQVitWidU5awtU1AayJjoI3Dnlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AQezZ1vBLAGuZtwXMrp3th7VH1W4syJsi5F0WkoXayU=;
	b=iGKoyma4ECmeI48lZf85yy/6G1iphcA42K6qsLfdrWGx2yn7G+ikxr9CCMijsJjMOoEV
	 VfSobmdxWW5TDVV9qqZbJ9bR1dBM9/88TUoqVi2H2iqdJ72NGpMIby8OVGLWUQ75ByWnH
	 MotiQqfuhaSXITrb32aO/XGewYIuGmInV/ZT720W3cDOCW+PSWYyy9TAKrSnHyeVbMFkd
	 lS3w3hOY9EWDGV1wJ1UXjup4gOLYDLdV/dVqYn0W+FxKFk+eVRhB3NYwWeo9qFDUl1tF3
	 X9oR3F9Gr5zUP6CNklS0SUFgukVX1IEArWfBj8/raOZTUR0CZpffpNrjVPXhK+ignxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=As2S0yHq;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EE8606A329
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47EE8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=As2S0yHq
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491846221ffso36897f8f.3
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 10:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927217; x=1797532017; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQezZ1vBLAGuZtwXMrp3th7VH1W4syJsi5F0WkoXayU=;
        b=As2S0yHqpJIP73gqyy6dPIzFiKwiKkhq03+f3UYYqTOo36/Wl3+YNmsnMVVyhPINSq
         kXJB4x+jxdOOlfO+lgolKtfOcbzBlnNBsn+h0Ojcq+vdWbRlt0LW7goYfC8a5jc8b4YZ
         zMYRteXc9SvBqbsJiRElEpTyG4WPcTda8VvJsHORNGn32AIzuiL0pXrhe/hPL6gkab/b
         OqsS9A1k2w8YgIFx6dM1f5goHI4z2a9EKAHKsR5jJiXAgtzmey8fHd3v9MH5tJH4wR0Q
         qRuJqRW5WsY0N2cDEBHrvUGTsouk08+rRQg0YGh7svTKRAHd7QX0bwrUoia6xP9EOwC4
         I2KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927217; x=1797532017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQezZ1vBLAGuZtwXMrp3th7VH1W4syJsi5F0WkoXayU=;
        b=O1HgIhRxi1TPr15UZLG4Z7Ak8Ub9RXeJndIaKTEsQSYm6/dsPb5Ylf/4TcwC8LK/QO
         9G90wOnliOjqkJmmOq9YW2YpMqbhJTsppLeLt7rTSn9TEGf4bCTlEJG/nes2EhQ/pmNR
         Z3A9uOkI2/L7HOIUV/0cwUqBYp3UXU0VwJ2dHzqdmevkz0TyBSRXrHq86dwpafycxK8x
         mMkoMQs+OcTAPLQZuRXwrKorh2w5AeDTl5AI9HIGKojDaxH+sVRURiaBgwB3ZLFOTLIj
         KqZVXKt4xXWirQobJlf7CmomK824dI53CtxomZjpjbV4y08IPrO2hWYccbhsz1R1QOcM
         rNJg==
X-Forwarded-Encrypted: i=1; AL+hErHejOIGS5HiRgXHmoYpdf7eI+6lj3kVAW2anIOnlmTj5hAhgZzfSxngSPd54BkHq71jqOm/63CQ/HkSrg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHiSkr0HpL2Pu7Ptrijtx/m1YgaDGdmd4aV7Dofvnmg2PF2z90R
	F1mqrn2nfkH/ASmMjquFhuvv1vaE85HyeUqNjlvzJ72JJr9FeSJ9ig1d
X-Gm-Gg: AZFdTZcQjHGVqmz0R/Dl167CAZlba9xquY3WcaL/hQ0pY6GkRG+HOw2+7YUc/tGd7Dy
	LDyOnFWuYZ+BrHodw4kdp+fKgU7838xknaIIGDJxa2PtMKSUedSsdb/l7ZqlnaX+iIn/7ZzVcrq
	1B+hAmiaergn59qlIjqzedItMOvzP4daUjvM9BtPmf4LyRKdiidRRWL3R3ZORDBJqcqUqxbVjxi
	AIPJOIh9a7h+qsvSoKmqym5+DGMi9od/VBkTOTqLG7xLTtg1GsULts6Vx4D33PBiEdXw4WzH9NR
	voM7oOW/48BW4xAQK4jmVKj8toeuMYT0Rugk4so54RH5b0sXck9fcuuF4JaSTZWd1/GDpdgI2N7
	i9RdFX522FV5AkfmFdHmFOq3AwCwEJMZ0J86HOSZCogz6a03B4FxWLMzuAeG1L1HEr4TAI1mDsM
	ZRIzXxyL+5C2AgC1y6LKM/3V7pGruIgt4VjLir3a2cB06lg+NVAY718yeSWSRMAx9HMreg+d0r/
	acaAMLFVv2JHv/9Oo2uRldx7whMJRuHsV0EfGr9A2AKJ6rjETjS0ZLLqDV6/Xn22ZtibfvZKxyD
	loekMA3WXbcsP9wmj+kKT7W9cw2gKN+kvR8U6CWqjtWp3OId6Hu6CqVeu0Yj0/uONBDu/gWX1MA
	u
X-Received: by 2002:a5d:5d0d:0:b0:4a9:df02:6040 with SMTP id ffacd0b85a97d-4e33a14c8aemr209001f8f.3.1796927217379;
        Thu, 10 Dec 2026 10:26:57 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:56 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH RESEND v5 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Thu, 10 Dec 2026 18:26:19 +0000
Message-ID: <20261210182619.377618-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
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

The binding now lists one interrupt per implemented IRQ bank, and the
A523 has no PA IRQ bank. Drop its interrupt.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interrupt")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Acked-by: Chen-Yu Tsai <wens@kernel.org>
---
Chen-Yu asked for this to go through the pinctrl tree with 1/3 and 2/3.

 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ffeae..fc4d714a96ea 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.53.1

