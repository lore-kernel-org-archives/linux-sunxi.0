Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588094;
	b=HDQa8F0nUyo7e62WrVEmu9ERqW+OuGB4pytJgDAyQxwkDjHQrBbl7NUChS6fdkgaAes/
	 stVNi6wjkUEq/cMb7t4I2zo8wU5S0qjqb83FHeh0gZaSvaLR502DWi6q7m2KW8g7OIXRj
	 l1cn6DUS87k05vS2lHjW4fcFqtaW4hoCDCP8ocl+Omgp7JKLZpHDM4bhqxBRKrxKSNZdd
	 R2tUBrsrDKsTNoJZG21pvV6Umgr80kc+osDzLcC919s63y9pTSUe2QhJ7oEzUGkdyOTJr
	 KQSPJzd1tL6ZaIe7dIpmdmsAf+P36PEZNvOenQpUZ6mZDhL0FaYs0CXqcWKCNCYtMFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CEvarbWG9Y+DMvhxVA1yKfMa8eiBpcy1SSNbe6/w/18=;
	b=o1EMI5mmxavwD6C4ZhlhfQRUoTpOjus4gcl5Zn6i1LU6Ib1zyjOa4lYM41qq00UrsMoW
	 zPfgrZDZ/NS28Y1+B6MB/bSYtWeHa3n/Oz24UlYVOZtMF3U1EWYHTMGvuDtExq02Fh1Ye
	 SZVqt4gAW4y1yob5nXaV29U+6fOIUvPD9s8mOpe6kYP0tdWozuR0EwDz71GhJCTZ5NLkx
	 3nEiUbIHL9kF5Bf44+1srRPWltwhIWjmucO+fZHrjzoKoYqRLpE7zZ/oWgqvTiwjXNbMg
	 1tYeUVLJKAVT5K6WRDfmpIkMSkEr+jHFMMs4OJY5MFUqigHFfhCBSpxExXCPv9x9q/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Czq8/5K6";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06605606A322
	for <linux-sunxi@lists.linux.dev>; Sun,  6 Dec 2026 20:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06605606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Czq8/5K6
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385c497bf94so778404eec.1
        for <linux-sunxi@lists.linux.dev>; Sun, 06 Dec 2026 12:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796588093; x=1797192893; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CEvarbWG9Y+DMvhxVA1yKfMa8eiBpcy1SSNbe6/w/18=;
        b=Czq8/5K6HK/M92mTZVO3AIWvzBwlT4rUJBZBY7k3+JFFo2kOQdLeV2P8lKF8eO5ImM
         942C62llQX7Hiyit22VmUCOD2ZlF+/36i9s4yd4xUyjoqAXpNFiZ/Fmq0plKq062mFE1
         wtiyRzy85CGych6ujKaxeZa+08OMOgn4fQHcxpU1RISxY8lBuiFuN5TQHMHHJm+9BRSY
         fJ0TGEA7Cz7PzSpNkmIrtYllE3/zIe/0IltvWSVC6woMhwub/9gX6pI0qI96pn2u3jWy
         J3LwEi/oCWZCfWu4LdumbZQT1+j3UUNiQmlkiscx00tdOP+jLYuTXvXFRwvFZlHhqeuw
         mM1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588093; x=1797192893;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CEvarbWG9Y+DMvhxVA1yKfMa8eiBpcy1SSNbe6/w/18=;
        b=pbcCVO3HlxuW3lPmPZz+Pv7qQh0XKPuY2jquqA7O4omC65b3Ft1fsgv2b3Fqk+vV4s
         mN94tkYS+PjYI7tIl+oFF40jY3/NjYkG4QG7h87m7KDmfLDgUGJlp8SGE06EeI/qOGRm
         Zej/Yh2yP24SiSdvvVJeMo5YsDgZiNeURn4ymnc6dX459YWu/0eaBtpBeK2isqn/TBEG
         Bk2ZxP4HtgV/0Boyg/xg152DgJJAzmf7XOEqAC7FkUJVI8NL/Fg6z5LwAnClEv4+OIL+
         PJRfDO6K5681JgvQr59c5lDpH5X1erluMuPeMRTky6POl+ykQBwhYsNIitFLP1KWAYph
         WRgQ==
X-Forwarded-Encrypted: i=1; AL+hErFI2iIR0jlR7uNV+y59gm/DIXo3+kLQu+0lXHnAtYnWItEdWMfpU9IW04eXRnvnHURnMHAuvqzfR3McjQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGbTFwyNFEDKR/bUDpb07dpJJj/FfVE3O4e90ZnG6JfWLuGKO/s
	Dqml6Jw+vQYz/ItxDN7QuQw7wy5u00SpyoKkK0ALrVWj8ZHkCYbJOIVmrchmvsqPBwg=
X-Gm-Gg: AZFdTZc/rQyxMvNkJgpqwY/OdXYnvO3+LH2jGBL/G0plc9S4h5yewc1PJlPwq19w4bV
	IoYIb4yap1TBCBvVjZ9k9qotNNOYN5UdlQk4qva7Ggxx9FJAvEcr+q3+v4OirVEcxUC1KwwBjzd
	rVB62aQwFWh+GeNTyASHqUKldNV369zCBDL1jKZCfa/+GZY27O64w6eoYqOLdfS2O11RPvnwcCB
	tfvifFAAz+pNamPrmdn9goqmO/ECOsTLvJgrVjy/eRhjk2RDTgKtCYpe+9qow47h89ufTMm13Mq
	WExyd/al7LcgOe3WYziuuIrf5z8LtMZvZdNMB5DlGKyI8Fryky0SOls+B0MUGxqV5qacAzyAQgm
	uCpvOXhM0h7950RqsQeLsGXSwFGko2pKXf6yjRv2KnAOD6oRqIFsqM92dMVsN8xcqioorXd/KUR
	iXG2y+x1RZS4hudutFzi+5FrZRdP5b1T9QgDQoNoLyXRikhxM2zBbJAojMTFlC3bDGVgITC2KzM
	hvMerAnr2o11WfBMRJvykiKpg2x74Bc8U7UV4MLvUU0BKJUl/tB5TnsLEJYykznub7jlIZWOnn5
	Pqlf9aNbY5J4plwjULtaVbD4zQ+dPXZWWKtgHrIMxxznD7BtzD3hvAmfV1SCOAC9MjtG/qzEZAU
	uDnzDhTVIaXkDe97CQlTTsrA=
X-Received: by 2002:a05:693c:2e85:b0:381:a037:b060 with SMTP id 5a478bee46e88-38752169154mr8554498eec.9.1796588093025;
        Sun, 06 Dec 2026 12:14:53 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm39666964eec.21.2026.12.06.12.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:14:52 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	netdev@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH net] net: stmmac: service DMA channel status from the MAC IRQ in multi-MSI mode
Date: Sun,  6 Dec 2026 17:14:47 -0300
Message-ID: <20261206201447.29596-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In multi-MSI mode (DMA_BUS_MODE INTM mode 1) the normal RX/TX completion
events are signalled on the per-channel interrupts, but abnormal DMA
channel events can be signalled on the common MAC interrupt. This was
measured here for RBU; the other abnormal events (RPS, FBE, ...) are
expected to use the same line. stmmac_mac_interrupt() only handles the
common MAC events: it neither reads nor clears the DMA channel status, and
it always returns IRQ_HANDLED. Once such an event is raised, the
level-triggered MAC interrupt therefore stays asserted and the CPU taking
it is stuck in an endless interrupt storm.

Commit 1b9707e6f1a9 ("net: stmmac: enable RPS and RBU interrupts") made
this easy to hit, as RBU is raised whenever the RX ring runs dry. On the
Allwinner A733 (GMAC210, Radxa Cubie A7A) a bidirectional iperf3 test hangs
the board within about a minute: right before the hang the eth0:mac count
jumps from 0 to over 118000 in about 1.4 s while the channel 0 status
reads 0x44c5 (AIS and RBU set).

Service the DMA channel status from the MAC interrupt handler too, as the
shared interrupt handler does. With this change the same test runs for
600 s at 912/673 Mbit/s; eth0:mac fires 718 times, matching the
rx_buf_unav_irq counter, about one per second.

Fixes: 1b9707e6f1a9 ("net: stmmac: enable RPS and RBU interrupts")
Signed-off-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com>
Assisted-by: Claude:claude-opus-5-5 [Claude Code]
---
Tested only on the Allwinner A733 (dwmac-sun55i, GMAC210). The change
also affects the other users of STMMAC_FLAG_MULTI_MSI_EN (dwmac-intel,
dwmac-s32, dwmac-loongson, dwmac-motorcomm); testing on that hardware
would be welcome.

 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 9ded31150..cda02730f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6466,6 +6466,13 @@ static irqreturn_t stmmac_mac_interrupt(int irq, void *dev_id)
 	/* To handle Common interrupts */
 	stmmac_common_interrupt(priv);
 
+	/* With per-channel interrupts, abnormal DMA channel events such as
+	 * RBU can still be signalled on this line: service the DMA channel
+	 * status like the shared interrupt handler does, otherwise the level
+	 * interrupt is never cleared.
+	 */
+	stmmac_dma_interrupt(priv);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.54.1

