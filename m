Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798112126;
	b=0cZ31VHwJ6zSdIM83G6QP38RdxGfLGAAwTae/GiIjQJzUfll38SvCbvdHmPC5UrYpvun
	 +18GeOElVa/2Ra7QrqzpLr8Y2HaJ+kENzHkQZk5bTCQN2Ec378MgaRx21jpcco3GXGYUE
	 eF7Y+V6VSVzjbxPfIfbuY5fHzH3MIGc6puGuiJA1AL5wcuX209TbSv178hPimRcs8aIHP
	 oHw/HXZAyPYQJxdltnvipJ1fO9Ve4RPex/Tkk/bBeNAI5tjQwygGk3e501Z+k+nWmtfB5
	 IDcW0tKWdyjZqR/UJrNBvEUyaREpDPqGYOfz96eNs5Qa6dhO+pVD2Rhvuu1B+jaJKTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112126;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=op0saHtB19+3sgEC6weHO9Q43JK6rouUNr0WcAfWZwA=;
	b=gUH9xnrOnz624Jd/dqfsqe8PjtFRQcH1x9Avyp72DYZsyT86gC33kwJm78y0kFl5dif4
	 bkaMZGwuQ6UxofkF2VfgKl49ZTkRRzRADkvpbx7ZVtosgOaea4YN77S31oK5awfnkh/WU
	 Og61JFNBXMHlAdmKTUeGrCvjVnChFXGGE/0mM5jFIBuE5wteA97vKiwSplQ8g8YPHJRS7
	 CFQA3e1asCDXacPDQzk3bTsqlQ8Xb4LImC67I1UegR0lXqECQUTfRmd6iCMzVhoG60AT7
	 32vyWlwkJ87QOE+nCc1XIlS/4bFtTTpR6L+Gx/mYwgvgn/7lVdLPjr9IMeQZeO8RBDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEoBhOUA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4FB606A32A;
	Thu, 24 Dec 2026 11:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEoBhOUA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798112125;
	b=0wMlZRrOE5kyMQXfxZhXMnsETIbrydKF+mO4yAjNaTE9GCx/+6pxL9z4zLV62HROQKcp
	 sxO/23YXP13mF6rv80HzPLsZJ/dRCjb8LpWkXLk4HhxvcIL2rt5cOgVg8+YMxd+1VZ6eu
	 gOgW/dbTmXEMsIfdqLstyyREfkPI5VRmlr9rsDmWdbwBk/PYw7dqZyTho2UpiYqGvkiKv
	 RYOrVWqivz6QaeZTiXMM+L2FXJGO4ndSQTksmcHToDOQPlVpNNElftz3T5IJ2QZpMyhkl
	 64CxrjhK0KfFPTA3lz0TzBNTMlBkPk5hJnuyn67FR7k7CxB69e9v9y+TAnWLwa0ZlMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798112125;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=op0saHtB19+3sgEC6weHO9Q43JK6rouUNr0WcAfWZwA=;
	b=qivUgeJPIzLu3kF7krAU+7feGgCleGZbtfpFn6hhY2SlG6muW3r+egLtkO4V0yBHpC7d
	 a0PqZlhgSPVxhYm6y7di8IIfgJus36QRZMMAUULOlL7/iQi5iwnbhKqvZ+ZwN6rkpMfEv
	 hNp55Nn6Tocgk3tv5VM9GV/NXlRSwlsnYXcawH+iYHr4DsJR1279WsFigyrb1NJPw/SFI
	 DRFG/HG9TSACWOK+tWk5W3mfr+va6AXdeCq9BvsWDkIhOVtnExizxT/WS/+Wi94W+8X0v
	 dURjNM/MgsHvH5tJW2bfTKtbeTYWsjKVAsFdgFEx6pSQ4NZxBRoXw9BueyD6h/ydF6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FD271F000E4;
	Thu, 24 Dec 2026 11:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112125;
	bh=op0saHtB19+3sgEC6weHO9Q43JK6rouUNr0WcAfWZwA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iEoBhOUAxgviaDuJnEsX+fIF7p+8iBlNaoXOgpgyKkKujV7Ms2zpcBvbdsv79SRJo
	 gCFDfWp6Wy9Up4mcaS9t1KojC43MDFEi4JjzGzWxmmnhz3o9b2eULRabi9cmGzBS1e
	 LVNb1qCzLxdpgtPR6UpNtn4KUhUrXMutCwcynmU6rWhywKcBDDt1KcngT+uNZraMhK
	 MXn7k0ICxkhPpAP3PI3fLD51k5BvQ5daLQuwgPmR77WHo8j3yk9QYUbtw/huN7Xc3F
	 c8meV2rYSx9EB/tpBtjoiCEVmj2J4lg/ZLGaUQTSiXAfPO0DxmYACyAbiHydJiEO3Z
	 LMnJ43je9GLVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B19B157504;
	Thu, 24 Dec 2026 11:35:24 +0000 (UTC)
From: Bobek Brzeczyszczykiewicz via B4 Relay <devnull+admin.roadbobek.com@kernel.org>
Date: Thu, 24 Dec 2026 22:36:34 +1100
Subject: [PATCH v4 3/3] phy: sun4i-usb: Fix phy2->clk2 reference imbalance
 in sun4i_usb_phy_init()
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
Message-Id: <20261224-usb-sunxi-reset-fix-v4-3-efb9ae349374@roadbobek.com>
References: <20261224-usb-sunxi-reset-fix-v4-0-efb9ae349374@roadbobek.com>
In-Reply-To: <20261224-usb-sunxi-reset-fix-v4-0-efb9ae349374@roadbobek.com>
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Felipe Balbi <balbi@ti.com>, 
 Hans de Goede <hansg@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Andre Przywara <andre.przywara@arm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, 
 Bobek Brzeczyszczykiewicz <admin@roadbobek.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112191; l=1226;
 i=admin@roadbobek.com; s=20261117; h=from:subject:message-id;
 bh=GLxa3Fjus1j6ZfHOPQlZuxkiaGTAMM5sFRXCFjcZrKs=;
 b=fNGLiqwaOXFOfWIYi92CkXwrB68kwN0Ck30uLqhVHK1e4hyyQWWlLeH6k9tbmOntKcGTbr9wF
 PHXHIneMVOWCCLpvrrvW2oc1O0yFnSuFbce6U0JlVitfZKd+6hx6Ufn
X-Developer-Key: i=admin@roadbobek.com; a=ed25519;
 pk=TcWSTwITMylwCZLYbw80sv2LQx1zButqiT90TFVvhas=
X-Endpoint-Received: by B4 Relay for admin@roadbobek.com/20261117 with
 auth_id=1548
X-Original-From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
Reply-To: admin@roadbobek.com
Content-Transfer-Encoding: 7bit

From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>

In sun4i_usb_phy_init(), the needs_phy2_siddq path enables phy2->clk2
to access the REG_HCI_PHY_CTL PMU register for PHY2, but then disables
phy->clk2 instead of phy2->clk2.

This leaks a prepare/enable reference on phy2->clk2 while prematurely
disabling phy->clk2, causing a clock disable/unprepare underflow when
sun4i_usb_phy_exit() later runs.

Disable and unprepare phy2->clk2 instead of phy->clk2.

Fixes: b45c6d80325b ("phy: sun4i-usb: Introduce port2 SIDDQ quirk")
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index 0e9593b8de59..be84c799237b 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -318,7 +318,7 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 			writel(val, phy2->pmu + REG_HCI_PHY_CTL);
 		}
 
-		clk_disable_unprepare(phy->clk2);
+		clk_disable_unprepare(phy2->clk2);
 	}
 
 	if (phy->pmu && data->cfg->hci_phy_ctl_clear) {

-- 
2.53.0


