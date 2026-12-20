Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735551;
	b=mBTQUQoY9SSDYnLVkBOM8+tw9JDJTrR9n6NeFQZ6HGRNBDuXNeTYTTq97iyRjr9+9bm9
	 IamJuezZcKPV7SdTh2eJOUgHDmMUZfom9Fs06EJpQ6ObtD18mt+/LUKurOqCuxoCBeSMO
	 JBw3Rhn+D80E0nFm40iagiPjNEn3O+wYWPRexTwJi6e+/TosyQrkR5nDIRha1hinIDS8b
	 AZHrL8vTnDJ95gig6WGfN2jEJsKDPyhirRP9DYD3YG5pVvxi6aNrTaOg+Xur11E+mrwET
	 HzMbR/QZ4pmgNJZS0JfbEDywACcTl9G0q3v8JUKnNbvPSjo6I5GebzISXQbbldEpdbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qEVajiS/MJtdZgkXsWtHgd7I2wCELrDNuPyrzhS4aPI=;
	b=C0YSngSUA/azO3dOjW+bTZOP9OFaBgT+xwLB6epeK9gD24GxiKhdpjfo4zwl1rE/lJUG
	 BoIWcSP9o+OkJYdIX2rDLG3tvUuuGBf8tuTyK1rG9ePzVTN+mOiEtqvQhnxv7I+HZJcRw
	 UODZP6yErP0Nzko37WkFWMAw+R/XV+WpcFY4hoealqasOPKD9eVHAH3u3hHbVI+cgnYzx
	 tuop7vHClNH34vfFi2KhIXRHmvMdMPdDSzHPjTrls1kdnZNciD+EQrs/fo/A1zazZ8XQt
	 667GoVSSBRyEe4sHpCIRwi//N0mO6h6U2+JBfjwG9ysnQB9X9s28eyub6uwUC0a0Tew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUQd3S+I;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A9E606A32F
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A9E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUQd3S+I
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8664d69383eso524714a34.3
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 18:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735550; x=1798340350; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEVajiS/MJtdZgkXsWtHgd7I2wCELrDNuPyrzhS4aPI=;
        b=vUQd3S+IOxtd5Cz8qWeXY5c5zlOdLauwGQy57PZl2gVS+tHWNJHg+J9dCt6AktKo5N
         b0gA8n+rYfR+s0Yc/u49CieNFdzx06D5pnnsJyVhPjpMKKRabIiiNI5TSqF7/7QOie0F
         /LsL9VQuPh2GwXJsYYJU0jQB1Ym85r1PzN3HsyP6o+N+9i/JQvg5ULkIyU/hWlDT71Q2
         4aAtmB3r4vW07Gdtbf6aPjCQoJ94Zc3UJRHd/wdTYBd+dWNOSBAco/8re8fJr+J8etll
         +/0oXarzAW3UOPEv8OKZe7C046imlp4UPThyu15y8Bg/FJdJm7o+Uofx8KvU0YoJFF+P
         mt7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735550; x=1798340350;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEVajiS/MJtdZgkXsWtHgd7I2wCELrDNuPyrzhS4aPI=;
        b=u4i0RpqJ9kDb6qxiv2H1IahhRH/CVkYcNHk91p+OEK7/zLtBGq4fiuhLZh3T2YRGg8
         N+MyHhb1splWuJLkP44baojN2ZH3kVEyf7r/hn88iSicspqrZQ0n1/McLHi9eyDHDY4C
         Vsj0m87X4Q36ATpjEpC7lwBtR4cZrVbxjpco26/4naEFtgwW2cNogTUt93Jq9eKLgExa
         jIv7sMfE+sI/eeKWv82plG+x+c7pDo0XZwbajIQu5swqVy8Xt0Ertgj6jTS/Ecih/lzw
         +6g4SUVB+ZCHfdPyLI8uMkFCC/Z1FJ/OttO76MlaKzTU0O6iCl9apQYpdLhj6scYfgmD
         oCkA==
X-Forwarded-Encrypted: i=1; AL+hErEe1jdDnVMiwRcxv+vSo6eILzZ0LZXyYaHKJK0XpsDUKYw15/VSOp54tfT37UeK15CS5FazwqxFMGgocg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEGsGcmCQwJFbAp4CMTKxn8+1xHH6y3K03T15oZdQWiIuxTZF9s
	6uCf58mXJVgbu+XpRZlhNhtiJCmrNbyJqQANhsHTcex70NPDllGIo6LZ
X-Gm-Gg: AZFdTZe+dZ0ldm5V5I17x64Qs7/FpgLDU69QZGNUIpF9vwZXQ7w0y/694cJY0rdEKOO
	nScC96oZ0p2F/HQvTl02bN5NhRVeyB5dzihGB80ILEs3xuwTLIJmr8ZyMJpgmplbAachjof45KM
	VYdibkiysz0k/zMOTo78OoXFrngfkPNJkHp1dVlfyGOQIhKsvx9LFfwz9j6tKw5N3Na/008oSLG
	nFK+3PD3sgVLpZTu67JDPmhCdAmNcMbLegxOAZdxQ68vdXOVVRMURYc21WzI+iDCBUnfPltB6L7
	mMxR8oTLiGeViYRFvrXmB7jb9eu51JWSszr/itdF9pBFvKsuSQCQdAsWzU3QByj1iByoziGH4ii
	TJvkaWvSPvW/8AiUBHdfVG5Rch2fcdZvhFM8ZWMQESXIxrN3wxH584d1BNAw5zu2YgMN/X2KtO1
	yQrLTcoUYzQzcKvh0Nh7rQxlhO91cTV7RjaPS4wZkcVfQDGcDf6pS+EZxs/nZ0EuKkBLazTFBrl
	gAligWaD8EV45hncA8jNsaoj1CVWTkBZr/fWmyTSw+21nfRThaAmY/JgVQW0m46BVKS8jgTFQ6f
	goAR56lWXm8+tis57A5XwoxFV4i8Je5VhGckSXvQtjqNJkD1KvsacA9WcFe01kP5wPjOjv+iG2t
	m4BznX6dxuxw8/E4ESADbaKhIhJXZEIi30jN4qr5CGjC96mcTKNTTmIsmM9dLXveZaIcE0Uspbu
	oneic6pgSsOfj/Ihm2FhI4Ju2tOQfsKirjRciVD+8HwzcwNgwWM4GAARBSR41aIzcnSC91DXw1q
	Eo=
X-Received: by 2002:a05:6820:a283:10b0:726:ab41:4f95 with SMTP id 006d021491bc7-72ec8a492c1mr1758879eaf.53.1797735550238;
        Sat, 19 Dec 2026 18:59:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:58:57 -0700
Subject: [PATCH net-next v7 2/7] net: stmmac: dwmac-sun8i: deliver RX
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
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-2-7caa457267d8@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

The sun8i MAC drops packets with a bad IP or transport checksum before
packet sockets or the protocol stack can see them, even with RX checksum
offload disabled. Its error-forwarding bit controls Ethernet and IP
errors together.

On H616, IPv4 and IPv6 UDP frames with a valid checksum had RX status
bit 5 set and bits 7 and 0 clear. Sending the same frames with a bad UDP
checksum also set bit 0. This matches the checksum status encoding in
the Allwinner driver. With error forwarding enabled, the old decoder
discarded all 100 bad-checksum frames in each IP version.

Enable error forwarding and decode the sun8i RX status in both receive
paths. Give checksum failures and unchecked packets to the stack with
CHECKSUM_NONE. Continue to discard Ethernet errors, incomplete frames
and lengths that cannot fit in the receive buffer.

The H616 manual specifies that the MAC records source-address
mismatches even when source filtering is disabled. In promiscuous
EMAC_RX_FRM_FLT.RX_ALL mode, it admits destination-address misses and
records that result in the descriptor. These bits cannot be used as
additional drop conditions for a frame already passed to DMA,
including one with a checksum error. VLAN status is metadata too.

Count a runt once even if the MAC omits the length-error bit. A short
frame alone does not explain an error summary.

Have both stmmac_rx() and stmmac_rx_zc() use the optional MAC-specific
RX status decoder when present. Only sun8i supplies one; the other MACs
continue to use their descriptor-format decoder selected by the HW
interface and its quirks.

Set EMAC_RX_DO_CRC when enabling the receiver instead of setting it in
the rx_ipc() callback. As before, the checker stays on when RXCSUM is
disabled, so turning reporting back on can use the result already
recorded in queued descriptors.

Backports need commit ee0aace5f844 ("net: stmmac: Correctly handle Rx
checksum offload errors") so the skb path honors CHECKSUM_NONE. Trees
with the AF_XDP zero-copy receive path also need commit fcfc52fcf89a
("net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path").
Without the corresponding handoff fix, the stack can treat a forwarded
packet with a bad checksum as already verified.

Backports also need commit 834ec9530832 ("net: stmmac: drop split frames
on AF_XDP zero-copy RX") or equivalent handling. The sun8i decoder
returns discard_frame | rx_not_ls for a non-last descriptor. Both RX
paths must test the discard bit and drop the remaining descriptors
through the end of the frame. Count a split frame as one length error
and retain the other error indications on its last descriptor.

Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
Cc: <stable+noautosel@kernel.org> # Depends on checksum and split-frame handling
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 105 +++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c |  12 ++-
 3 files changed, 106 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index e1cd070914f0..91188b72d71f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -197,6 +197,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
 #define EMAC_RX_TH_64		(0x1 << 4)
@@ -657,6 +658,9 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 
 	v = (8 << EMAC_BURSTLEN_SHIFT); /* burst len */
 	writel(v, ioaddr + EMAC_BASIC_CTL1);
+
+	/* Forward checksum failures to software before starting RX. */
+	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
 }
 
 static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
@@ -667,7 +671,7 @@ static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
 	r = readl(ioaddr + EMAC_RX_CTL0);
 	if (enable) {
 		t |= EMAC_TX_TRANSMITTER_EN;
-		r |= EMAC_RX_RECEIVER_EN;
+		r |= EMAC_RX_RECEIVER_EN | EMAC_RX_DO_CRC;
 	} else {
 		t &= ~EMAC_TX_TRANSMITTER_EN;
 		r &= ~EMAC_RX_RECEIVER_EN;
@@ -711,16 +715,9 @@ static void sun8i_dwmac_get_umac_addr(struct mac_device_info *hw,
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
 
@@ -1077,11 +1074,97 @@ static void sun8i_dwmac_set_mac_loopback(void __iomem *ioaddr, bool enable)
 	writel(value, ioaddr + EMAC_BASIC_CTL0);
 }
 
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
+	bool fits;
+
+	if (unlikely(status & RDES0_OWN))
+		return dma_own;
+	if (unlikely(!(status & RDES0_LAST_DESCRIPTOR)))
+		return discard_frame | rx_not_ls;
+
+#ifdef STMMAC_VLAN_TAG_USED
+	if (status & RDES0_VLAN_TAG)
+		x->vlan_tag++;
+#endif
+	if (unlikely(status & RDES0_DRIBBLING))
+		x->dribbling_bit++;
+	if (unlikely(!(status & RDES0_FIRST_DESCRIPTOR))) {
+		/* A split frame counts as one length error. */
+		sun8i_dwmac_rx_error_stats(x, status | RDES0_LENGTH_ERROR);
+		return discard_frame;
+	}
+
+	/* One buffer per chain descriptor; the reported length includes FCS. */
+	fits = len <= FIELD_GET(RDES1_BUFFER1_SIZE_MASK, le32_to_cpu(p->des1));
+	if (unlikely(runt && fits && !(status & (dma_errors | RDES0_LENGTH_ERROR))))
+		x->rx_length++;
+
+	/*
+	 * A source-address miss is reported even with source filtering disabled.
+	 * EMAC_FRM_FLT_RXALL accepts destination misses and reports them too.
+	 * Neither filter-result bit requires a software drop.
+	 */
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
+	if (unlikely(!fits)) {
+		x->rx_desc++;
+		return discard_frame;
+	}
+	if (unlikely(runt || (status & wire_errors)))
+		return discard_frame;
+
+	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */
+	if (!(status & RDES0_FRAME_TYPE) || (status & (csum_mask | RDES0_DRIBBLING)))
+		return csum_none;
+
+	return good_frame;
+}
+
 static const struct stmmac_ops sun8i_dwmac_ops = {
 	.core_init = sun8i_dwmac_core_init,
 	.set_mac = sun8i_dwmac_set_mac,
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
-	.rx_ipc = sun8i_dwmac_rx_ipc_enable,
+	.rx_ipc = sun8i_dwmac_rx_ipc,
+	.rx_status = sun8i_dwmac_rx_status,
 	.set_filter = sun8i_dwmac_set_filter,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index ee139725dac2..f9a3494236a7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -323,6 +323,8 @@ struct stmmac_ops {
 	void (*set_mac)(void __iomem *ioaddr, bool enable);
 	/* Enable and verify that the IPC module is supported */
 	int (*rx_ipc)(struct mac_device_info *hw);
+	/* Override the descriptor format's RX status decoder if needed */
+	int (*rx_status)(struct stmmac_extra_stats *x, struct dma_desc *p);
 	/* Enable RX Queues */
 	void (*rx_queue_enable)(struct mac_device_info *hw, u8 mode, u32 queue);
 	/* RX Queues Priority */
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index fde12a5f0ad7..7efead8d9ec8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5712,6 +5712,14 @@ static struct stmmac_xdp_buff *xsk_buff_to_stmmac_ctx(struct xdp_buff *xdp)
 	return (struct stmmac_xdp_buff *)xdp;
 }
 
+static int stmmac_get_rx_status(struct stmmac_priv *priv, struct dma_desc *p)
+{
+	if (priv->hw->mac->rx_status)
+		return priv->hw->mac->rx_status(&priv->xstats, p);
+
+	return stmmac_rx_status(priv, &priv->xstats, p);
+}
+
 static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 {
 	struct stmmac_rxq_stats *rxq_stats = &priv->xstats.rxq_stats[queue];
@@ -5775,7 +5783,7 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
-		status = stmmac_rx_status(priv, &priv->xstats, p);
+		status = stmmac_get_rx_status(priv, p);
 		/* check if managed by the DMA otherwise go ahead */
 		if (unlikely(status & dma_own))
 			break;
@@ -5976,7 +5984,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
-		status = stmmac_rx_status(priv, &priv->xstats, p);
+		status = stmmac_get_rx_status(priv, p);
 		/* check if managed by the DMA otherwise go ahead */
 		if (unlikely(status & dma_own))
 			break;

-- 
2.53.0

