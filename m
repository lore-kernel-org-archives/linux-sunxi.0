Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192769;
	b=Rm7vm7c70fosGZT4hon8hh+gjsCf9KQFGXjuoDu86uuACfNdpCgMzk6pW475UcSiV4XB
	 V71EVNoITU+Qd/kre2zc5fEaUrYUw3JjMlbbZB900hTi9pC0ot9miboZvIrBSGdC0PNxC
	 RwpADCw0OLVCdjkePWhLcaH1OQA+SVcJPES7o7HE29FC0733AqcZnAtIMGOsXFn1QkZr1
	 dB/XXGEA+sywZeh3htGGXLKUuIxyvWKvfYcYSdoiv/w1ayTMk1UOb+sbxfHXvqUVq/Hay
	 7stiXCe0w9GCzYUtHCQL7MGo+DXSvF8DSnqBI7NXz4T+YTcLd+su/ahmfAl7c9wBgUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=EM3RO13ifqj9KDUKO2ZuMnlvDfbukM8pknZ1f87zo6c=;
	b=0FNEZpqt99VuVA93+iaGMETRhDBaE73+7CzN6Glw65hRx0rjRjEYaC3olSdgIgZyymrf
	 XdMWNuveaiHoDn6B+avFd8Rd2+t6o5w/9es44uTfGj4UjVJLjwETCKNaqgza/v08bwlM3
	 mIVG0qs4GI4vK28Pfwyi+fhrwole2BMm2uJPiyTcmu7hvpg3NrmQ5yGamg+7nVyC6GtLV
	 Q/YGgD0JTDwXaRdJCe6OyUJogizFcMDL+WKlYUsrdOdMo2gOsE4GXh6+9FUue4Qm2fcJ3
	 t2gK8gWT1ADwXxRDhVekIkFXIFcZxGcuEIZ1QDnhEqwP8XJSd4HCuYR6ms+B5Z5e8CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IelBQB29;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1056D606A331
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 06:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1056D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IelBQB29
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-486f013db83so4054049fac.0
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 22:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192768; x=1796797568; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EM3RO13ifqj9KDUKO2ZuMnlvDfbukM8pknZ1f87zo6c=;
        b=IelBQB29jLCVWMVb6CuZmt8DplH5Z/2mtgp//N1Bq4al/Bbvn8iNBy2sDQ5aQ40WlE
         IBJ6TSZeXXg0/ninao+Ak/MvAEg9SZiYHkFWGZgMghwMPaLslLbRhHA8auilb4wKnvqW
         nsGlDh2a8rZiSvnC2a8G9AcRZ3buoKlKz4DrNhGo6vwBvdMBmnouqlakTlqsKaP/Wasw
         JgKsufG3tSJbwT9/oS9KxB2rSEOJ2vSdVPQ4rn1rs+7d6ODzVfmKQWhqSiVygNh3Dmpm
         pVXsdIrVJ8blOisrx9Y0q661hkugvUNZr0+kF1odHQT3Giv0b3RfS8Gq/UOegHaIwBse
         EQ+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192768; x=1796797568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EM3RO13ifqj9KDUKO2ZuMnlvDfbukM8pknZ1f87zo6c=;
        b=WGEn/0v6q4CT/58OslS6XmOcq+RxgPEhu6aGhy5mGMaceh1j74uNmF162bB9vZlMOw
         wPKF12H+RCoFjoyLS5dIKg8OFI4MC6Y0E50r711cD78Pe7GQocRn5yYmIFTWrKZ7m47K
         0g0OwkZyuUAAhvttxYV43TK7dCcMCSEPgD04nt1Sr+F1yvMXUc+Vm+us+6MVFB7ScFAW
         WDnVW1WJz2MHkGLYIepu/kbW13M6juNuHxeuoj+FcL4AGMNqUA4FoRy7CeokrLDbhY42
         1JtRhw2B97dDt4w5exQG3FmtNH1cVBvtR1PpPyhCfjQabFYJIYphd/KZyTSpgckkFkak
         i6IA==
X-Forwarded-Encrypted: i=1; AL+hErEQuZbG35murR2pOzlIJXMprGafIDOeAq1ihIqTkitcXuGtLKbWvSALEgKHhtH5eaDFNdKFNsAWdNYpeQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/884zhf8Kv1/zmbZRpxuz1SLW53CDlpyRqZEEeIB/NaaMtozLY
	FCiLFyzqc/x2EZ7VeLriZa4Lw7JsXvHhmCb5D0y2e/biemQ+2IsNSf1t
X-Gm-Gg: AZFdTZckMlh1ToEhFBARmCB8uWwfp6Gs7Psd5YSVM5B4+bHKmZttSmQb/kmXwvXzf43
	JGWffMYEfoIIpGEw9inKnRCz042K3o/KoMWSemY0PokEjKgbsAVyl4Q2BNBigNIuU1NIuULrl/b
	e5AeZcs8IE+xX2SpUXU/4JMSL5+e31BuqN1jGODu7U5crO2nL/GyxdQh+BhZRtnfhAfH4TZmgQ+
	hBDndc1yLqCJLqGrLf7MYfs4VN6L8++yJPHJHja9Ly0B6E46GzxbrQUE4fP2NpORrI86fMEwarQ
	GgG4ta2zKCUhQjp0y3oXEXfgQ8+T8x8Nis+J3xia4etYvI/h+vbXe15NUD8Q83IluYNgVGU//ad
	FDR4Ar7Tz+CKQfJRNrNtAcGl13byjPQMgLrPBkJ68fgicGKMAVbxMs9X3iKh3FEXIfcNU6yvauu
	ZbAqLlnTvsx8BvgVo0rs0IkXKSVD2MEmHl4nEukSq5srknlqb+N1Pq7nHOEQzyZAcBP/puqWm3B
	r6PSBnubMtc+nezFsDT3bDipKAjo4QlIp9zjfb7vW7jpZYT0j5vddvifTNujAWzPXXmQvb7k0YT
	yn3CEfbGCmbJrRb6z8oRieULOjsZ4wwPWeHImcBsswohWUnxun2jwizAOTtXi1TsGAaXJYysc1l
	eC3cQ+XEpYt3aLdJjkDMvc6foCp2AIyUeSqisVOECMmxeJ9HmhSGGzst80d4jL4o3fn6qhHiG6R
	Y4w52sem9oB5j6LwTVn8eHVYn6G2UU7U/8glfzdh7sOZkyFmEHqyHF3X0nMCPAN3xQofVAe8Bjz
	EQ=
X-Received: by 2002:a05:6870:611f:b0:4d3:8682:77da with SMTP id 586e51a60fabf-4d38682785emr11745925fac.26.1796192768023;
        Tue, 01 Dec 2026 22:26:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d766sm33499846fac.2.2026.12.01.22.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:26:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 23:25:45 -0700
Subject: [PATCH net-next v3 4/4] net: stmmac: dwmac-sun8i: support ethtool
 rx-all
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
Message-Id: <20261201-submit-sun8i-rxall-v1-v3-4-01aa6280e6ae@gmail.com>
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

Allow packet captures to see complete frames that the sun8i MAC
forwards with wire errors. Mark these frames, including runts, as
errored with an unverified checksum so stmmac can deliver them when
rx-all is enabled. Incomplete frames and DMA errors still require a
drop.

Set runt forwarding from the rx-all setting at initialization and
update that bit when the setting changes on a running interface.
RX_CTL1 also controls DMA, but RTNL serializes the ethtool update with
open, close and reset. System suspend freezes userspace before stopping
DMA, and the sun8i interrupt handler does not change the RX threshold.
The setter can therefore update the register directly. Keep error
forwarding enabled in both modes for RX checksum handling.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 8377dc798537..c1c5ab38022a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -198,6 +198,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD		BIT(1)
+#define EMAC_RX_RUNT_FRM	BIT(2)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
@@ -655,7 +656,21 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 	writel(v, ioaddr + EMAC_BASIC_CTL1);
 
 	/* Forward checksum failures to software before starting RX. */
-	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
+	v = EMAC_RX_ERR_FRM;
+	if (dev->features & NETIF_F_RXALL)
+		v |= EMAC_RX_RUNT_FRM;
+	writel(v, ioaddr + EMAC_RX_CTL1);
+}
+
+static void sun8i_dwmac_set_rx_all(struct stmmac_priv *priv, bool enable)
+{
+	u32 v = readl(priv->ioaddr + EMAC_RX_CTL1);
+
+	if (enable)
+		v |= EMAC_RX_RUNT_FRM;
+	else
+		v &= ~EMAC_RX_RUNT_FRM;
+	writel(v, priv->ioaddr + EMAC_RX_CTL1);
 }
 
 static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
@@ -1072,6 +1087,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,
@@ -1145,7 +1161,7 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 	if (unlikely(runt || (status & wire_errors))) {
 		if (runt && !(status & RDES0_LENGTH_ERROR))
 			x->rx_length++;
-		return discard_frame;
+		return rx_error_frame | csum_none;
 	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */

-- 
2.53.0

