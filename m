Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361486;
	b=lA4Sh2F1NEGVuwrr+Pj9+M6huzwl+c5afIb8udxnKUCiWh15hMQhBO6cGauBCyTOj+GN
	 BGpFNmM+qlkNwRdQQU7ab8wQ4gBiEFbgw0ZdL0nbmW+3Kt5t7PbidoKB+LloK6nPcbuAQ
	 j1ZG6jT2Hf19/TJqRMDzOOAUFpr3bkw2v1abN9zmtYzLtSQNlAi5NJDJADuL6FEckyiyu
	 3bBFQX4gLqt4JhJu3pYKANXjvVr6GVT4mE//K2NCMxYpM1wwUxJS9zbR05q2u0XyqCFdG
	 ivTzJo0siU1kib/jeSQDb0v733BzTBLc0P1n/yl9ICdP43fKYPhxxnMw0uWQltk99pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=edj/3i3j6PUkr/azOiaK9o/JNMfczfntrhyW01Ys0vI=;
	b=uE8uF/trTc3kEUDX7p61IcXphlEyjdDuVd571yh4/lGqWej3ogeP/cH+jM0zJ27bTg3U
	 dOwX+ULoQSk0VO0aNLaH2q0u0nJs/DDK03kYGAmXl2fjR+81Null7Qi+aO7wbG9+yJ3w0
	 iZYxP7T+rQajDc25M80aEXt2HGOpbbRJV5G8i0ZuVngCsy81mnstGbLdWc1JckOlYhFNv
	 LwYVHAjYYK2hrbu0R4ZQxjyCYoAoAU2b3j7vBK54+OrQ06j5Q9/b85QSIC3FwNpGhffTS
	 rqUzu4Jye0RbeYJRTHExsY2CJ4idK6g4tZo+s/dLUYoAbNEqZR47wKsXnXpA3d5LSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIaoQWxb;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D62606A322
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D62606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIaoQWxb
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8652e4a214bso917307a34.0
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 11:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361485; x=1797966285; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edj/3i3j6PUkr/azOiaK9o/JNMfczfntrhyW01Ys0vI=;
        b=wIaoQWxbMcTy1F7K26s7ACjBvfH71+JQBlpKlR3Ksd6BGEGghSi6DzkiWxSBpM9+Hn
         TiZNODByNvyWDuZltHbOPHGQDovX4eio694mccso3xybGDOo1io45EmSdyRCIc+H+mBJ
         vmV3DBFywuHFMldeSL1FRSf753aUf6i74Cemen9f+7uFLtMsPb1xbpmHBrdIDHoNWqeg
         VNfNNWjZ5TUmzwt3qUhk7U5Y1JsTRDMtfquE0EPqzUOP6SmhkP2hP4QPtDpGYHWdCR+Z
         ifnEz3xg20f64vN3M4+bSr3hM35ZlM5XvdpEBJC103Jh+snJW7pgrygGyspizyGmTLT+
         YP2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361485; x=1797966285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edj/3i3j6PUkr/azOiaK9o/JNMfczfntrhyW01Ys0vI=;
        b=q59UYKxL5XAhyMlXxo3X/h0qvfOP+2y64q025BWQV2ar1WSDPxAxRR0KkCzno9XNs3
         mOMrjcpaucoqcL3z7jEP55Y9jkcXiX23CHwSYnqmDs91Gk5a1wGOpWR4V/mYx8WTpYOk
         h1CEMc9E5F7+m+LWqY0GgS9h3g2mWO5O36RNpcpf+lLn3hOq+W7geGoDZ8SelmDwhcmN
         HTDvCRGmpRb623Mlt8WCiDMyuCw8/02wOGdx+jW1Of9OIMf9KZd7K86zW2RefslcWeaf
         0wv7UdNBRh8LlSJM/2WMqN/G4yIKRtHqclQkLUKvkIDvUwm/HKOuwC27+1OS6Kiw6GB2
         7IHA==
X-Forwarded-Encrypted: i=1; AL+hErFIJSnvqnzFlcx01sRrb2o0f5M4C8+PBvIE/8QQXXuZDSZlCZ5IrO49mftkRAJOY4n28jfqTKS8iuUG6w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGJeyoJPm5Su4oTu8p/q3lXzwvQ/zQF3nc6p3xgSIord4FvgNE3
	fG1c6WJOstrkQrwYfdLJ+NQnXJKNPbl0z+3woPVMty0hz1rJUzRNwvCC
X-Gm-Gg: AZFdTZdk+ikpCZ2WQIWliRGhdPH3QRV6XcUi6XnYY+ojkqDWbmsHvt1Yeb9cxaHJIoN
	RFMzQ/cz9PKcRQnfxNUgZPrZahElmTSLnjyiIx+moFNDqYQaZZKvCJzqJRg2T7S8AgVRS0KTSd9
	xpfa5N6UHn+CylIUBNvhyO95zzAvAaUm5zBILQlfdQuJSziUN+NhXGUkwt8d6Ldnazx5Fd17S7m
	0Itc2iYvN55JFIrOEkQAqISOSCRt/v2xnNxJNM2vl6DjFLldhQGSpkWKU1MvAryv7X5RdIuLpBN
	kae6L5MXhbBx+GT8m6U5iMbF/YbazH7TSiQtuemPOxLk1rGpicWRzgDPB+RypCmY1vB4QbGkNPf
	RwZ3NOeBbt6VAGHSV0Rl6+Jo1zP7Wnq6WIrbpgihVfjARvkjj0blDRf8hRqnBKebodFljlVnl4r
	7Mf4XfjPhM7IJhZ5mRiluLT6fn1gkGqhj5oMPaaLcfHd+aef2qL/Gkn/EaYFubeG/9JSU/Qqo6a
	rdyNIQIuSooRAB6ScHSPNdrb7sdOs3hffUf88/G/+Az+YauDsQme4YqqgOM2ZAWwe+/V5KdsQb3
	dpWqQo5Wg/renPDRRoMnHCtMgctd5E9Ae5UjTaSL+idSI0jr4N613o1uXyS1vTr5fv7iLUhnBuL
	Yihsz9f7+xLyB5JDKqilXBO72pQ0K1sUTwdKXHIxXchDzXEbMA1Z6Palf3jn2VvkmXe9ibPMVJl
	BRdxdu/RERiwf0066OP4drs6zp/TNPMPepr7Eraq6+LDzGhiLBmKQlWLOGXEUbkiPvs/iCBC/c/
	fMQh03z1sssIohgu+zEqfkStQ==
X-Received: by 2002:a05:6830:2695:b0:862:eaac:1738 with SMTP id 46e09a7af769-8654befb16cmr2160218a34.10.1797361485233;
        Tue, 15 Dec 2026 11:04:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:35 -0700
Subject: [PATCH net-next v6 7/7] net: stmmac: dwmac-sun8i: support ethtool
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
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-7-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Allow packet captures to see complete frames that the sun8i MAC
forwards with wire errors. Mark these frames, including runts, as
errored with an unverified checksum so stmmac can deliver them when
rx-all is enabled. Incomplete frames and DMA errors still require a
drop.

Set runt forwarding from the rx-all setting at initialization. On a
running interface, update only the runt bit under RTNL, which also
serializes RX queue reconfiguration. Phylink changes RX pause in
RX_CTL0 and no longer writes RX_CTL1. Keep error forwarding enabled
in both modes so checksum failures still reach the stack.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 26 +++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index deb83bc0fff6..8c55e5e8765d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -193,6 +193,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD		BIT(1)
+#define EMAC_RX_RUNT_FRM	BIT(2)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
@@ -656,7 +657,24 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 	writel(v, ioaddr + EMAC_BASIC_CTL1);
 
 	/* Forward checksum failures to software before starting RX. */
-	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
+	v = EMAC_RX_ERR_FRM;
+	if (dev->features & NETIF_F_RXALL)
+		v |= EMAC_RX_RUNT_FRM;
+	writel(v, ioaddr + EMAC_RX_CTL1);
+}
+
+static void sun8i_dwmac_set_rx_all(struct mac_device_info *hw, bool enable)
+{
+	void __iomem *ioaddr = hw->pcsr;
+	u32 v;
+
+	/* RTNL serializes this with RX queue reconfiguration. */
+	v = readl(ioaddr + EMAC_RX_CTL1);
+	if (enable)
+		v |= EMAC_RX_RUNT_FRM;
+	else
+		v &= ~EMAC_RX_RUNT_FRM;
+	writel(v, ioaddr + EMAC_RX_CTL1);
 }
 
 static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
@@ -1080,6 +1098,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,
@@ -1153,7 +1172,10 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 	if (unlikely(runt || (status & wire_errors))) {
 		if (runt && !(status & RDES0_LENGTH_ERROR))
 			x->rx_length++;
-		return discard_frame;
+		/* Keep a complete Ethernet header after stripping the FCS. */
+		if (len < ETH_HLEN + ETH_FCS_LEN)
+			return discard_frame;
+		return rx_error_frame;
 	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */

-- 
2.53.0

