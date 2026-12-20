Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735558;
	b=YtapdNnBjzwXIiD/Ks/+A2ER7OMcndJW2+4UNT9Yw25Az0zmLhwcB4lzhJi5BM5uqdR3
	 yauvlMhqgWk8UbxrFGmGcnaPZF35kzwxh/6pha75i2eXKmAFJqxl6nuJFybTeWQEuCKfp
	 2//ygLIWqYC/u1fPT6S9ZfP+cbvEy1Ax+6TFAwyeWBxIza8uk/fTLcMoTMjgtSn5QTWfh
	 hbAettVYU2n/Q7EZcSBUsA1Oc955aTbFELTbscI4cMYY88bfyhw9RBm1Y4Wz/5wJGQbqH
	 o7jj/N7G6eEwnupyZbB2cwxLvExMzMTviWzKA11QLeNTjE/g2xlftrODlnaMR2Z/nTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+IhuyAM00QDryX8Xl8uoCla0M127yZmhU+VxNl6gnMI=;
	b=4vp0hdQWMHRm4FQsqto0BA40ClZUUxOOxzGKBtcdMrKhKwjMfJ3BUd/trnNdSpUiMULw
	 L4K/sS3UIsf9XbWi70dRw+Bnip2hBrTZTv4wc0ZUsI0UGAE7/quBiQz2xTNOao036Y31A
	 iqYuyAOhsZ1N742OldWxUTSAMTRUVkLJ2Hir8iM5+cjR22gs4riP9pKt6em2QCTudRn+M
	 UNxRc1G0iT//5Nu4TMULtaP12am1mwpz4XlOPA+dOt2ArHbypgFxzMpx3tWFfjmgtqvq0
	 WsEcnHzatbUtGCoj7vL7TUqfq5yeGIk+ZQAX2P8NFvomThs4YXGqTnMlr+Tz7TZt1hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSgybWcp;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE3F606A335
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE3F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSgybWcp
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86621a2b4b8so1074217a34.1
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 18:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735557; x=1798340357; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+IhuyAM00QDryX8Xl8uoCla0M127yZmhU+VxNl6gnMI=;
        b=qSgybWcpNalCP5tDXEYDksT2V4KBh/lFIbsjHYOgIuFDOEvBtvewYLDLrb0sZ5k77o
         lHHaXRYEjPrg7DBrbX4N4Fjgs1nwu/jcfh7qB9n2dvBdfte2LH7jKA+iuKjRlckJwviS
         2jWOddG4Angz3vOoc50H+WM/4jmsNSdXkuQAvWOv0K4sWdEiM8UpmeLJb6RS+5obgjfw
         nFo79aLkNGqGOsbz6/7dLorpLQer0/2lDm2LlGWxACJgt9kx9skmrCpHpMstp6D/QHCZ
         YD3TvGWP2dSdVb39WmjgtTyp0cqalXHqev404t0J2JtVocmkBrIgu+JgIOFbgD6q4IRI
         bxGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735557; x=1798340357;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+IhuyAM00QDryX8Xl8uoCla0M127yZmhU+VxNl6gnMI=;
        b=PMlkgHtfijxLjpziwVitQBUJEFpRt8zZcLf/dfTq6MARTaogVeQFG0UemKEA4DWkZx
         ugOo7MJ68Q/2r/Ulq8P1O4XynMICTxTy1L1kwI2Be4BmGjR7vE+Nf71syvDc1+14DkD1
         xsyy9E7siQJIMCi9H3iuuWZkepldLvuMCE850k5wePhl7igCPTATSE4yeCaOl1ZcvWWE
         Rq6h8BGT2Pq39ZEykYODZwFn+uVqNHbOcQ+MibRmvEh2n/Xf4Di5hiUvlfYQ/7RJryE/
         +4HHXIissveO1WCgC14hp4RNLGgYdOCs0aSQoVux3zvvtoHn3poa8c+AIfLx7KX0b9MR
         GMPA==
X-Forwarded-Encrypted: i=1; AL+hErEILZOtkaFx5eyNJxGGC/A+Yq1cuzPsrjLcTJN5DXNIvMj4LfJeHjSD1fbwb/75eMQNcyBkqTL1D6YSRw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHacEPv5ZRZmpOWMQYZ3e2DgC/7UGURHpfdEOGLIpqD+OWzlWRQ
	ZXd4DpeL1MqGPv7CdbkYQW/j3rEvO+gGBW7b5+r6FQkL7ByQ8Zm+IQPC
X-Gm-Gg: AZFdTZd10IBJFuh1eyh1xLyAAmED3LB0jrzBHmLOe4vXz+B5+9adX1R8IoPC8ey75V+
	YsS3XIKhiwI2o0RdLJRRKvy3NzgMe9A3LyXMzuwzEUfHUM+KsQJhRuNcicdES70x1bCsC5yle8C
	LAw5mRfmetgYN9KvJT98/VlpsCpzvG4ZqY8AadubgcUbM3YzeOhHutdPArG4wbaGyrdyRv4J7NE
	mynDly/2/50HbfndULb0ZZWZgjm3cwjdfVGqLMB3dvM0fGZJzBEBpnEMDDQCIyGb/JysnfpnV1H
	dAXvmOKuNjIBxGA+I0q5ptVwf6i51OLnpSIQZz+tAlRI7jYYun0wDOXqPqNgwkAicgMqUmxAvVs
	lpmycJDdSFT8e4TNeqKRDmtwlaDIgpC8+H1yLv7fM/nh95K1iMo52qWZeGIjrgQNp9nT3+Ru2W9
	4AI26UqkHx0GpgloqJSqNRMcPFNZJjK7ceszHUdB40vnHW8+zJ3fATDaGQJ6DiKT3YfMVceflXP
	jN5CyKo3HBUHgPvW6jHfXBFKcrAvIva7jsIDfi0fIHxxhY9xCXcrw9p6IgF2SthIR4bf2QUZ0S8
	EgL3hYkcHplNV3UOMc7anWj7dcxyJGpTluidSgY3qTQAQCF00vom2isE7MWlLCj2r31uhnEN9Lx
	4neOV/yH0/U41qeCwmjknTvXhZ0L7zZui8xN8/L2n+qRLfNlQ1vxCXsTAfDpCvNliUOCsirCB0X
	1laFvmFA1o7tfszU+eT1Ya4fJ25GwiaBp8n15B6iKUTVVcQrsSeMRMt1ihcOiWDM0S/asfi0I30
	wBY
X-Received: by 2002:a05:6830:6764:b0:866:5e6a:95bc with SMTP id 46e09a7af769-8665e6a9824mr103986a34.22.1797735556827;
        Sat, 19 Dec 2026 18:59:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:59:02 -0700
Subject: [PATCH net-next v7 7/7] net: stmmac: dwmac-sun8i: support ethtool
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
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-7-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, 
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
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 29 ++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index f01cbf56a537..ad6ffdc5b293 100644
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
@@ -1152,8 +1170,12 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 		x->rx_desc++;
 		return discard_frame;
 	}
-	if (unlikely(runt || (status & wire_errors)))
-		return discard_frame;
+	if (unlikely(runt || (status & wire_errors))) {
+		/* Keep a complete Ethernet header after stripping the FCS. */
+		if (len < ETH_HLEN + ETH_FCS_LEN)
+			return discard_frame;
+		return rx_error_frame;
+	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */
 	if (!(status & RDES0_FRAME_TYPE) || (status & (csum_mask | RDES0_DRIBBLING)))
@@ -1169,6 +1191,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.rx_status = sun8i_dwmac_rx_status,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,

-- 
2.53.0

