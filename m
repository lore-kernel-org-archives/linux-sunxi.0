Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670846;
	b=F9mkROVeAF3TnlDyTDfrsX1BWpftHccxLwB/Nl6iAW4fwSwlf9jYPdoyl0DJVfKfHqUp
	 O07VnAVdYK8hEMxZAOHXWbmNwQ5jb+Gu2WXhVypRzuDCj5LWRfiKuQY8s45JxEq8unWrE
	 hgWeGh1QcrWC+P9uLQk+FRDY9zapiTt/fX4xAMjt9Cjg4abCMPtLzm+EUgsCZ8ASoDAfn
	 qjJ2xjv14wVNHSjnieO1akSyi7uPzbe6yJgd5x4bFy04u7KmGDydb2as0SQzPnVDfwfSK
	 xa6yYkwMuxui/cMZmygzGpnMLtV+0mvEpEEpo85L/fVRh5cF1MXZZKkp7yg0jasN0bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7MBr7Hql91Tje6RrElNF5lvHqNs5qpgZXK4nmxPuJsA=;
	b=wbwSrHRHFzvt/1d2gsR0TUq6NLzuMFsi0UpO+CyVg4w1qmeqIsxBdb1Hn7xLdzu+eEBT
	 ZLx2FMPLnWekRMFGB1ophqx1cveAvuMJbk4Jftdy/8msKVtsantqnPuuoH/0y9jDg9CYA
	 /dv2xR6Y6lmiATWMc5eVDGgScCH1wYQcL4X72LcdF8SSjKdbX0N5b6qr0grGmeKz7k9hk
	 BTtb3y2pC88Z5tOQ2grObi1I6JfXug3IKWzw44B3S/MmyrybGiylE7aOKx52SkKHjU7A3
	 MH9Nk04y053rXLz0Y+im/It1FHWpijtBScNAmpHGbc6pYkIorvGj9twsAB+4NRURSaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBzjE0vI;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93873606A68C
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 19:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93873606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBzjE0vI
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-85ac281604dso2096158a34.0
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 11:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670845; x=1797275645; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MBr7Hql91Tje6RrElNF5lvHqNs5qpgZXK4nmxPuJsA=;
        b=JBzjE0vImdY3OaFtvcFABTUBCHTQbiPAOzk7owB5Dt3VDUGJKPLkJ90a8i7+YZ7yDv
         CmsQn0Vsn0gvITPeegBFREdRa9GhNaAxebpWSOsr+5IkBIwU2sWj3FtVQqy0TvV5PDXU
         8MXU1oesBhR59wuzFcIL9DPtK9+ehUptgAf5e4fk0G0l0Ep6zoPjMxs7CJoQs26Dgbz/
         Gmr+nhCXjAzAnC7Op2I5g2kWyn47zvfppc4PPi01AyP0pkzSIomJ7UXqjO4niiUTNkP/
         icy6nknOOth6Cr0vdKC9aCGEvW2NVQZGmqEDlcCJxMHwZlnOG/k1bS3gOZNltjqQJ7lG
         wF0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670845; x=1797275645;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7MBr7Hql91Tje6RrElNF5lvHqNs5qpgZXK4nmxPuJsA=;
        b=aaldvjFvSfTDRZ7+rjga3BWNMg2Yr9dwTg1eafMHRRJymETLS2H240O4louRqlpe/q
         QG72NYx7Bcl6rT6fdNmRR6YGZ7PAG0/icExz4Lh8X6CIoCmtLxCzVAaNrnHYxxiBkgGy
         FWkbTLHSjfZPDkMPW5kfJwfFBxVBUFi2YDPvjD21s/th6MstAocs78y3yeHHXG4JFC4i
         q3RNfYai6fW32fqqPNdUots2JX2YLycU4cj3sI9WhMN6uAoseYcTvYrlwlMFMpQDK5fU
         VgAWFUtfUloZcHk767asjoKRk7XgyBFW95yGuRWmYTulnfbvQOlckJ02PfyKc9A0S35P
         jsFQ==
X-Forwarded-Encrypted: i=1; AL+hErGVrkd9E028vuYjRja1UQ5EgKjVVHWvK7x/YWy8BnLIHtiLZmHT9kSbH1Xbw1OW6CKpmVTIIExmASQqHg==@lists.linux.dev
X-Gm-Message-State: APuU4Z88fsXql/tTCD2o+UjvcZpXA+4261Ay4xjnPuIh7Inr5ZkaxSGM
	hZlUhAjY0UJAWAPwWIWaliruA6Wov+dQJu9AgFeEGHClPhuCyyURPolA
X-Gm-Gg: AZFdTZcQmOptwGWhWJfJU2mbGhPzp7nbXSX5EalghX5EC10csERAJKKCveYkIHsxvda
	ePoz0KkaKp2lHfNkGFgxVBudCDbE9D75avrgG1yZgIFIX+yk+ZS9RDk6kbWQgFZyvEVAPhbdsDb
	CNQc1l3JYZzAFwF+BNoGERlo2NKg9TDRlS6PVtgrUSfd+ZP9rlXi+xPK+ABBrvdzV1t3wwZOz9q
	APo+wgjQJjq02ZFWoi4JqCdY/GYBtmj50A+suwyf6kfTHjFebXnogI/kPT7OJ+eI1015oN6szmx
	Jd5VUQUT2zTRFHWwGtksKwFHV+RfopVJ1DSodZdjlOzlrOdEdH1pB8ToiT5IMnkpk0XG9xHfxxS
	rafnZhihU3XWmhvL57wjA9XlYMxQNe41MKw4CA2kgj9+x9vXqIYcJ2mrkf6NXJV2B3eUzkhSh+S
	+4dhYeb5i4bfqEkn4rNSULY0LZORmTOGyyYV784iPvZqotucncXfUo7P9wjpUTdpFIbvfZLYdpu
	Nb3dD9utYslCvmqzhQLLufOA8IUSPg7Lt1rhp0RxztC/U+n/IqzmQJbIQju8veX4cDRqf1MKev9
	2t6oa/zBVwjIL1SiRSrh56fFRPAQp18agJWEyWtvfFtKUr8MRXdvCbPwCzCxXcByrWiis5MEGkd
	IQR7uGnepyszj4bOllbPKXTIhr3MztbtpWgG80H9hqSSXQsNOO/rFY/0bGmkk0kmsDTn2p9COhl
	bBVR4FoTgFufP0Jq0v2Hi661v1VEC3jKEoAHXXqDdQSVDSvJJ90hRS5Zc=
X-Received: by 2002:a05:6808:2396:b0:4b9:e88f:89dd with SMTP id 5614622812f47-57f207d6c9bmr9928219b6e.43.1796670845496;
        Mon, 07 Dec 2026 11:14:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:14:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 12:12:30 -0700
Subject: [PATCH net-next v5 6/6] net: stmmac: dwmac-sun8i: support ethtool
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
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-6-218cf8d99913@gmail.com>
References: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
In-Reply-To: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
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
update just that bit under the RX_CTL1 lock when the setting changes
on a running interface. Keep error forwarding enabled in both modes so
checksum failures still reach the stack.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 5fac7284eb14..5ce312bc0ca8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -193,6 +193,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD		BIT(1)
+#define EMAC_RX_RUNT_FRM	BIT(2)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
@@ -652,7 +653,16 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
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
+	sun8i_dwmac_update_rx_ctl1(hw, EMAC_RX_RUNT_FRM,
+				   enable ? EMAC_RX_RUNT_FRM : 0);
 }
 
 static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
@@ -1084,6 +1094,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,
@@ -1156,7 +1167,10 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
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

