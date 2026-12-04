Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351878;
	b=prGd5LUAtb3InwZ2VA0fvYHKPG7dXRPBLk+KpuTEhUYwsv6RC8pseYcL2vmcuHkjsGUJ
	 768Uv5Ze2JBBY1DFBZ4JO8KjvZJP8GKgFf7PbKTSEoKT2ojUFYidwokCxxd32t/S611VI
	 a5pMSKu2Wqh/L7nIb0Zjo9l9ZjsV7BoG0wDfEhNN2MwpiE37mYRsSLcq7R9HQ+2O70GH+
	 vViuaGwauq0vFPZWt2GggFXF4n3Akw1Gr4PiLAjERESdVaQaWNKy1KpBESNa2kauJJxRP
	 XS2Wcg5pidMMnKKGQG0+adep2VHV84133IjikNYm6JyE4azslHeqo81unmchxcB3sAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AOvozxFL/WFenMW2y3gHZDHcGGTsFsjAKUKe1IeC2a4=;
	b=AfeTHvj2DFRGQ06a9Mgmb2csjRY3f2kDZFA57O0FB3sY4fRkBpQ+bU/LyK4QagqG+uMv
	 r2Y67Ffr0yBCX5JNBf4Pc4zuq1EfopjQd3YYo5AUxHNm5EHfuzDiC1LVQH03NajJI7L5s
	 DuvA4xujo3XD/DsVhHDYYr5GKlSnqPVJnEAHxGHXdPKhGkPlV8h3etQBqwF7POu15jP6c
	 L+kxRV+uvdCFFhI3NSE6VZTzWTVZJz7GDqiMpxVHJLmSfxQ5sTHq5B9zRC8NAD1nusP4I
	 lfSt/9WTyQiWXbK4B6FbOHYsCVci3rteWOevlLTJwwMZXykmI+oZfGnj0+pSe3neDbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeDMX3h7;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387A0606A33A
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 02:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387A0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeDMX3h7
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-85a5455bd3cso309699a34.3
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 18:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351877; x=1796956677; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AOvozxFL/WFenMW2y3gHZDHcGGTsFsjAKUKe1IeC2a4=;
        b=GeDMX3h7nN4sG3hqA+zt20pPI60HiBjc+3ixJsC2Ciq27RSVe2teaiULhYSw4ccaxd
         aCCXMmy72Rokz+AjZQtNy/w6GRiXFHLFtDo3NfwNMTY+6PTNyg5G9CVe21VmIh98Qj3+
         I9wvy5T1dNvtl6M4ZrAnn0+95N2gTgiVTV4rZH3o9BP4boZug0TyCFY3C+TFMOlgMYoY
         UNz+v8JZSHb7cInoO29jYGg5m0xR+Tg4VWqpAwaTgTFUCSjsLmkPfNJLqOLQEfdqkOLr
         ITTEwU3ceBwX6XX8sh14TSG+COp7U0sQSqSYh+kHHx8iH2VuQ6G1X3tzDn4pXTnlN4VW
         ZPXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351877; x=1796956677;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AOvozxFL/WFenMW2y3gHZDHcGGTsFsjAKUKe1IeC2a4=;
        b=1iUpexSaQw3uE+e8Fueuz0CS0oVsEbmGkfy3u6qeD1ZR38v8Y5WcVf9tnbvX8leiAI
         4UqTl2uaT0PCVMEJz2gUd7ZcvzsUE0DCg37CP3GoQcm/PPM0bkMjRwRPa0osLemwv3uG
         otdQFsXWc4R8DfqdTCsIanzcJQmHddjsSYz2Rx+RPPY/BvzCwK8I7OU9Th2MvS6SMD5R
         rum9Bpf+j8XBaMw9gts8YhEWDO34tLGu0ouMGN7zyDGonAUMRcZZRcG7oo6GmfDLrIZp
         +JwNHv2diEIvCptD0wIfVy5EpOJZBQwwecWTCisQRCfcD7RzzWI29LHKgIjcr6Yovmxt
         XCPw==
X-Forwarded-Encrypted: i=1; AL+hErEZQEog3/9wn2pp2qcjHuOcuwWHA0Y17bNtSMswqM6FBYSizvsLTimJrQZycxsYUITHNNHukTXT286OfA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+7ljP8Jh5hi/U+yX7ZbnHgpUwlT0z7i29Ym4Ox1WAreNM5x1JL
	puixSO+DEL02tdlUic0Gj/jqmesrZR1/9ZU3nWQemtdivF4tHeB2KTHkgSRiR7y0sbg=
X-Gm-Gg: AZFdTZc2wyimq1RV+D1Cjsj9balZnhNiowbBu4KD2zPVn4cxy9pa4mVmpzcvqAHtGVR
	u47cHSSDJFSByVoIVFqmBloZqAIw9Qi4E53+K8AmROSJnsyIWv8ck9oexxiCcYSvHIuXSXUGJoF
	dm90C6M4MKgt7X2gC669f1e89eMP6mVC1JWiuM9t+vGKrjBC1dfEBkXkpuj0/3pUY/GWW6ecWx3
	K4OINUrP6YlRx9rk3on17OB1rVY0DNnAXhfAukRe+AI6wcdw698dXJ9M9VtVakgeCyDJu+w2Ac0
	s31clZMjTM1M0ixQMYOr0Ei7QTCnEytZxTPeUxOJOrv0LBBgcPteyGLt2M7yFi6dlMwjksY0R1x
	URzf4C/IH23Brzx+bDLTKPC96kvYUaiSV7GqSwhXtXt8RCJWJE//TZzfbXEhsIZAO53OdZs3Ybo
	RRFcL7ij9JjwShEgvbsmyXIRy9wSGc0Vlcy7hCQLJuu7Ht+nmnt/50DwK69Sg7qmIIakiwNaxHV
	jyUxf/oaAeermfWqyhE0w3IVZV4Pb0yPJOnpCAa3p8GHg/g+ikO/QKNdpZMotH0/RBWRvJUE8rZ
	q5ZxYnqgBvOURhwzevQMaht0P10neIeMQLBK3d6S3Iv1voyxTH7qA6jnWkzwefLTZbzijpPIpYN
	ONcTQBHKDTmMpWJviOkbDD+jGyL3sLm6ktZ3qRaO2IZORmX1UaHOKaAntk99iDqqkfQU58eoELb
	+J4MBevOvhlyVEfN1q3ALdr/FvEy+nvto1jWEB47IR3Twwpq0rDOmP5KY=
X-Received: by 2002:a05:6830:4ac3:b0:862:c3f1:634c with SMTP id 46e09a7af769-863f89d17ebmr970220a34.25.1796351877041;
        Thu, 03 Dec 2026 18:37:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:37:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 03 Dec 2026 19:37:44 -0700
Subject: [PATCH net-next v4 1/5] net: stmmac: dwmac-sun8i: deliver RX
 checksum errors to the stack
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
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-1-af22aec6ae13@gmail.com>
References: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
In-Reply-To: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The sun8i MAC drops packets with a bad IP or transport checksum before
packet sockets or the protocol stack can see them, even with RX checksum
offload disabled. Its error-forwarding bit controls Ethernet and IP
errors together.

On H616, IPv4 and IPv6 UDP frames with a valid checksum had RX status
bit 5 set and bits 7 and 0 clear. Sending the same frames with a bad UDP
checksum also set bit 0. This matches the checksum status encoding in
the Allwinner driver.

Enable error forwarding and decode the sun8i RX status in both receive
paths. Give checksum failures and unchecked packets to the stack with
CHECKSUM_NONE. Continue to discard Ethernet errors, incomplete frames
and lengths that cannot fit in the receive buffer. Address filter and
VLAN indications are not checksum errors.

Keep the hardware checker running whenever the receiver is enabled.
Turning RX checksum reporting back on can then use the result already
recorded in queued descriptors without flushing the ring.

Backports need commit ee0aace5f844 ("net: stmmac: Correctly handle Rx
checksum offload errors") so the skb path honors CHECKSUM_NONE. Trees
with the AF_XDP zero-copy receive path also need commit fcfc52fcf89a
("net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path").

Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Standalone checksum-delivery revision notes:

Changes in v3:
- Explain how both RX paths select their decoder and why the default
  is installed after descriptor selection.
- Clarify that moving the checker enable preserves its behavior.
- Document the checksum-status requirements for stable backports.
- Link to v2: https://patch.msgid.link/20261122-submit-sun8i-rx-features-v1-v2-1-24a2564f6edf@gmail.com

Changes in v2:
- Submit the checksum-delivery fix alone for net, following Maxime's
  review. The RXALL feature will be submitted separately for net-next.
- Link to v1: https://patch.msgid.link/20261120-submit-sun8i-rx-features-v1-v1-0-5058fecba6b3@gmail.com
---
 drivers/net/ethernet/stmicro/stmmac/common.h      |  2 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 97 ++++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |  2 -
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c |  7 +-
 4 files changed, 93 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 17cc0dc7e79d..95d272e87524 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -627,6 +627,8 @@ struct mii_regs {
 struct mac_device_info {
 	const struct stmmac_ops *mac;
 	const struct stmmac_desc_ops *desc;
+	/* Defaults to the descriptor format's decoder unless the MAC overrides it. */
+	int (*rx_status)(struct stmmac_extra_stats *x, struct dma_desc *p);
 	const struct stmmac_dma_ops *dma;
 	const struct stmmac_mode_ops *mode;
 	const struct stmmac_hwtimestamp *ptp;
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 613199da57c1..a7e4fca50141 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -198,6 +198,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
 #define EMAC_RX_TH_64		(0x1 << 4)
@@ -652,6 +653,9 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 
 	v = (8 << EMAC_BURSTLEN_SHIFT); /* burst len */
 	writel(v, ioaddr + EMAC_BASIC_CTL1);
+
+	/* Forward checksum failures to software before starting RX. */
+	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
 }
 
 static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
@@ -662,7 +666,7 @@ static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
 	r = readl(ioaddr + EMAC_RX_CTL0);
 	if (enable) {
 		t |= EMAC_TX_TRANSMITTER_EN;
-		r |= EMAC_RX_RECEIVER_EN;
+		r |= EMAC_RX_RECEIVER_EN | EMAC_RX_DO_CRC;
 	} else {
 		t &= ~EMAC_TX_TRANSMITTER_EN;
 		r &= ~EMAC_RX_RECEIVER_EN;
@@ -706,16 +710,9 @@ static void sun8i_dwmac_get_umac_addr(struct mac_device_info *hw,
 			    EMAC_MACADDR_LO(reg_n));
 }
 
-/* caution this function must return non 0 to work */
-static int sun8i_dwmac_rx_ipc_enable(struct mac_device_info *hw)
+static int sun8i_dwmac_rx_ipc(struct mac_device_info *hw)
 {
-	void __iomem *ioaddr = hw->pcsr;
-	u32 v;
-
-	v = readl(ioaddr + EMAC_RX_CTL0);
-	v |= EMAC_RX_DO_CRC;
-	writel(v, ioaddr + EMAC_RX_CTL0);
-
+	/* The receiver always records the checksum result, even with RXCSUM off. */
 	return 1;
 }
 
@@ -1073,7 +1070,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.core_init = sun8i_dwmac_core_init,
 	.set_mac = sun8i_dwmac_set_mac,
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
-	.rx_ipc = sun8i_dwmac_rx_ipc_enable,
+	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.set_filter = sun8i_dwmac_set_filter,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
@@ -1081,6 +1078,83 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.set_mac_loopback = sun8i_dwmac_set_mac_loopback,
 };
 
+static void sun8i_dwmac_rx_error_stats(struct stmmac_extra_stats *x, u32 status)
+{
+	if (status & RDES0_DESCRIPTOR_ERROR)
+		x->rx_desc++;
+	if (status & RDES0_OVERFLOW_ERROR)
+		x->overflow_error++;
+	if (status & RDES0_RECEIVE_WATCHDOG)
+		x->rx_watchdog++;
+	if (status & RDES0_SA_FILTER_FAIL)
+		x->sa_filter_fail++;
+	if ((status & RDES0_FRAME_TYPE) && (status & RDES0_IPC_CSUM_ERROR))
+		x->ipc_csum_error++;
+	if (status & RDES0_COLLISION)
+		x->rx_collision++;
+	if (status & RDES0_CRC_ERROR)
+		x->rx_crc_errors++;
+	if (status & RDES0_MII_ERROR)
+		x->rx_mii++;
+	if (status & RDES0_LENGTH_ERROR)
+		x->rx_length++;
+}
+
+static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *p)
+{
+	const u32 csum_mask = RDES0_IPC_CSUM_ERROR | RDES0_PAYLOAD_CSUM_ERR;
+	const u32 dma_errors = RDES0_DESCRIPTOR_ERROR | RDES0_OVERFLOW_ERROR;
+	const u32 wire_errors = RDES0_CRC_ERROR | RDES0_MII_ERROR |
+				RDES0_RECEIVE_WATCHDOG | RDES0_COLLISION |
+				RDES0_LENGTH_ERROR;
+	u32 status = le32_to_cpu(READ_ONCE(p->des0));
+	u32 len = FIELD_GET(RDES0_FRAME_LEN_MASK, status);
+	bool runt = len < ETH_ZLEN + ETH_FCS_LEN;
+
+	if (unlikely(status & RDES0_OWN))
+		return dma_own;
+	if (unlikely(!(status & RDES0_LAST_DESCRIPTOR)))
+		return discard_frame | rx_not_ls;
+	if (unlikely(!(status & RDES0_FIRST_DESCRIPTOR))) {
+		x->rx_length++;
+		return discard_frame;
+	}
+
+#ifdef STMMAC_VLAN_TAG_USED
+	if (status & RDES0_VLAN_TAG)
+		x->vlan_tag++;
+#endif
+	if (unlikely(status & RDES0_DRIBBLING))
+		x->dribbling_bit++;
+	if (unlikely(status & (RDES0_ERROR_SUMMARY | wire_errors | dma_errors))) {
+		sun8i_dwmac_rx_error_stats(x, status);
+		if (status & dma_errors)
+			return discard_frame;
+		/* An unexplained error summary is not a checksum verdict. */
+		if (!(status & wire_errors) &&
+		    (!(status & RDES0_FRAME_TYPE) || !(status & csum_mask)))
+			return discard_frame;
+	}
+
+	/* One buffer per chain descriptor; the reported length includes FCS. */
+	if (unlikely(len < ETH_HLEN + ETH_FCS_LEN ||
+		     len > FIELD_GET(RDES1_BUFFER1_SIZE_MASK, le32_to_cpu(p->des1)))) {
+		x->rx_desc++;
+		return discard_frame;
+	}
+	if (unlikely(runt || (status & wire_errors))) {
+		if (runt && !(status & RDES0_LENGTH_ERROR))
+			x->rx_length++;
+		return discard_frame;
+	}
+
+	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */
+	if (!(status & RDES0_FRAME_TYPE) || (status & (csum_mask | RDES0_DRIBBLING)))
+		return csum_none;
+
+	return good_frame;
+}
+
 static int sun8i_dwmac_setup(void *ppriv, struct mac_device_info *mac)
 {
 	struct stmmac_priv *priv = ppriv;
@@ -1088,6 +1162,7 @@ static int sun8i_dwmac_setup(void *ppriv, struct mac_device_info *mac)
 	mac->pcsr = priv->ioaddr;
 	mac->mac = &sun8i_dwmac_ops;
 	mac->dma = &sun8i_dwmac_dma_ops;
+	mac->rx_status = sun8i_dwmac_rx_status;
 
 	priv->dev->priv_flags |= IFF_UNICAST_FLT;
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 6895ae21f918..6849b58ba2f8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -127,8 +127,6 @@ struct stmmac_desc_ops {
 	stmmac_do_void_callback(__priv, desc, set_rx_owner, __args)
 #define stmmac_get_rx_frame_len(__priv, __args...) \
 	stmmac_do_callback(__priv, desc, get_rx_frame_len, __args)
-#define stmmac_rx_status(__priv, __args...) \
-	stmmac_do_callback(__priv, desc, rx_status, __args)
 #define stmmac_rx_extended_status(__priv, __args...) \
 	stmmac_do_callback(__priv, desc, rx_extended_status, __args)
 #define stmmac_enable_tx_timestamp(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 4ee4952a1427..99252fb83675 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5772,7 +5772,7 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
-		status = stmmac_rx_status(priv, &priv->xstats, p);
+		status = priv->hw->rx_status(&priv->xstats, p);
 		/* check if managed by the DMA otherwise go ahead */
 		if (unlikely(status & dma_own))
 			break;
@@ -5975,7 +5975,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
-		status = stmmac_rx_status(priv, &priv->xstats, p);
+		status = priv->hw->rx_status(&priv->xstats, p);
 		/* check if managed by the DMA otherwise go ahead */
 		if (unlikely(status & dma_own))
 			break;
@@ -7806,6 +7806,9 @@ static int stmmac_hw_init(struct stmmac_priv *priv)
 			return ret;
 	}
 
+	if (!priv->hw->rx_status)
+		priv->hw->rx_status = priv->hw->desc->rx_status;
+
 	/* Set alternate descriptor size (which tells the hardware that
 	 * descriptors are 8 32-bit words) when using extended descriptors
 	 * with ring mode. Only applicable for pre-v4.0 cores. Platform glue

-- 
2.53.0

