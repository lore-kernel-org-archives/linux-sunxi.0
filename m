Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795886893;
	b=Fe5VcYodYmDEhobrtKQ9ByINvBbCsQ4M+bnY81dFEWyhRg1aLeASIMyd4OzIETS4vIeF
	 1FDso9PDdQAJdFC0zF/ECb0NQGCPMlt+mnSgYR2TJaWvwKLcY/2yrwe99s/pVzMhjaloI
	 tvraRPGfmOPz4unSUOjvc7m2kqo8yyxSJC096D6SReBrv7gh2WP+ei2LB4ZRUFDRUbfl8
	 6945SiF4ECwV9gDlUsZY/THZrlQTLohiooRH157WY97Jws64RAFJV4plg22OS+xUX1Hfv
	 T3W63I1+SgrHQHLl5iaY4FRiJG9gTaxQ+DnHLdXRA28DPvoiDfb48GnkCw589OV7now==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795886893;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mvTIDJQ/3Q0lKf7roOlEc0yMxMUnQLZQ2cxdMB73PSw=;
	b=tzYYdZcWaBfOr9/U0x3PMrUkZcX4wLLlwPHAcwddkxGL0VSLtoJcXZ21HNJBP0FMF0cT
	 8IgK4NKuArgSYyRfK0oPBaSvuwq/s6O+7YJO96QQRxpTGoY8uNSci/idG2bZta8awXaPK
	 w4VSMYPl9qP8akgxB+dlgio3xgNMsereWrPqiL15QLEy1ehfEtl7+PiQERYno9C6UtTgy
	 3qkGzuPZXxd5PjfTkWX8Y0Q65ZTX03TwUv8vACMVcziccVvDtrzqpuj5UGXtXqipQg1EJ
	 3nEK5gVt1XLuPhPX3qxWdbrIhVkay+VLhzcQcGE4OJNVIag28ovpJ3Tnj5xYJ2RaWwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgyiTpjK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30569606A31C;
	Sat, 28 Nov 2026 17:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgyiTpjK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795886893;
	b=JX05bcSIkGAMYXzxhEyyllBEdvuqLRFLT9acKpmk/c+nCTdFDuHydhYe1aXCoikWStLi
	 VjlQDVODjMzGIfQQ7B8y9Y9jrIvq2Tley4Aia5VQV4XZdA3xCFFVcjNer2wYT707rApDb
	 Edia0Tf4KF/CXBBXuD8HFBehSdb822zkpUGIK6YUrslPuSDig8UHhVA9vL0qCOOsnDqv0
	 F/yoFJJ9b6QLjbS0Vleklb7hlTkMWZxOlOEWVD0xBfszp33aR7G93EwtxqXdYyJtQ2ISS
	 pLZkYzhRAg6rGA3AR1vZ95JhnysdrWDfT30wbnOTtsGhTvdRzm+x6Ar2NMuUi9ckIFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795886893;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mvTIDJQ/3Q0lKf7roOlEc0yMxMUnQLZQ2cxdMB73PSw=;
	b=IzEgP7XHiRyvvda5ccyzu5sdPmQ6yPzFPsIp7BO6K/8sL5NUoPJUDFgZ9vhXxOXL5Ymv
	 w6iz0pKc0wh3jxZ16+CfMppjPZs+ikz9sOOC9bZttGFWMX6U4MOzx/003U1z/EgTyx0md
	 Vbvxy6hBvRoppTQgahgyj8DU1R4xARV2mnukev2Q6L3HrDG2NNma3jc58DEoXN1qeJA7p
	 t1j7a9wfi9H1r4Rbtl/sFHOBH/BB7NpcGENF6pZ1uVuqBNFHrSIf4l9sxgF1C7L1w/wGg
	 DqnjNULZGwpWxKfgigOyAZi50H7/Fc2q6M03JIT/pcuWXphFjEjrQmo25cSmc+TvKBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BDCC91F00897;
	Sat, 28 Nov 2026 17:28:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795886893;
	bh=mvTIDJQ/3Q0lKf7roOlEc0yMxMUnQLZQ2cxdMB73PSw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OgyiTpjKsFgH3VLCY8FfwwCovW8MJ4JASRsg2FP983wH4RSy0/Ruu8CDOD4R4gvgt
	 T96R32JO62EC2lWgKIYelBOi3oHkZDdlsDEQeh69XDs+QLaMgM0PMxECSzSHEQel1F
	 j8Wbe+jCipXcl4LV3OVymhn/zY0bGKJNaINB2EpTlnR5gBNLKrcrEAZfAzvpchj28Q
	 VW7D6P6cS4zAiNCPCAEag3z1yT90l99fqiJJvMrHjBOn3KcSWHXVYHtGz+oOH860/U
	 S7YfN8+ngQX250dEKC9P+FmPb79EVx6ZG4RLKlVcpc2DW8FBrXkaR4ZeMUIl9wIXwt
	 J8z9+prgYfZVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B1784E13D;
	Sat, 28 Nov 2026 17:28:09 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 17:28:09 +0000
Subject: [PATCH net-next v2] net: stmmac: dwmac-sun8i: Drop received MAC
 control frames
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
Message-Id: <20261128-sun8i-emac-ctl-frames-v2-1-fdfb23123c38@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOwQ6CMBBEf4Xs2TVtMUg9+R+GQ1lXqKHFtIVgC
 P8uoFePk5k3MzNEDpYjXLIZAo822t6vQh0yoNb4htHeVw1KqEJKpTAOvrTIzhBS6vARjOOIsix
 I5CzyXGtY2Vfgh5323ht4Tuh5SlB9nTjUT6a01W7Z1sbUh/d+YZQ78Vsr/qyNEiWyFob0qaaSz
 tfGGdsdqXdQLcvyAfa5FK/WAAAA
X-Change-ID: 20261122-sun8i-emac-ctl-frames-186c03e03399
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795886889; l=1808;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=Tg24+za4ID7UyLamOD5zPKEccZ2A2sTrNusAybm3U38=;
 b=tu+zcFWid5Ar1Bt5QKT37pI6OpxjxQEPNq78+eB6b+0zN0Udo4lyx86fEHBBVQjRUWOIS1l6r
 nR7Msp+l84kAMxyuFfn2wy7QvSNPK3zgNgMQfviYmMJkapfRV6QRZJZ
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

sun8i_dwmac_set_filter() sets CTL_FRM_FILTER to "receive all control
frames", so every PAUSE frame reaches the stack and is counted in
rx_dropped. Leave it at 0, "drop", as the Allwinner BSP does; the MAC
still obeys PAUSE.

Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi Zero2 (H616), net-next, MAC loopback, PAUSE
(quanta 0xffff) sent to itself from a raw socket: the next frame waits
32.6 ms with and without this patch; rx_dropped per 20 PAUSE 20 -> 0.
ethtool -t Flow Control passes on both (the test sets promiscuous mode).
Claude (AI) helped find the cause and write the patch; I reviewed and
tested it.
---
Changes in v2:
- Target net-next (Maxime).
- Keep the EMAC_FRM_FLT_CTL define (Andrew).
- Add the flow control test results (Maxime).
- Link to v1: https://patch.msgid.link/20261126-sun8i-emac-ctl-frames-v1-1-e90ac94bc8c7@gmail.com
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 613199da57c1..aa1b62f84d07 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -728,7 +728,7 @@ static void sun8i_dwmac_set_filter(struct mac_device_info *hw,
 	struct netdev_hw_addr *ha;
 	int macaddrs = netdev_uc_count(dev) + netdev_mc_count(dev) + 1;
 
-	v = EMAC_FRM_FLT_CTL;
+	v = 0;
 
 	if (dev->flags & IFF_PROMISC) {
 		v = EMAC_FRM_FLT_RXALL;

---
base-commit: ccb81d5e317b0ae2cc66ca1c628c0ca907928f94
change-id: 20261122-sun8i-emac-ctl-frames-186c03e03399

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


