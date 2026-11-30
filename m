Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002242;
	b=aEaduphU38k4OAweV4PUG8JyCMmcRTytbfu7yC96OwQOT4hDJaYhGbrcNWIdqqCaC7z2
	 wz7ZzcoJ9JXMTGYfATXfqzPo6/x0hakfUZtE/j28yKnFEwx1kXExEdyq9peBJZ8CE2BJr
	 f9Ukl+4cYzV3TMvTFJkiNJVkBVB+r3sCZ+7dO5WtaVqjo/emagipg35AJSWxA/btn9/yu
	 zvbIiDwAW+bZfvY0IThkgZgBvED9g85O6fZ4g31noHFvbwKFpliHz5iWB+ycAp/IphZkR
	 MpXUDtPWMIwZSa+NnFhO4kjjvC+I8Qndu90DSyoEe9epeoA6+6UVoE+j6BbacTw+Wxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002242;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qveaagKP6Z3mU79pmlvfps5k/DhQpm0pV+KzHl0T5z4=;
	b=4tyne4eayGE9zaV4eaVVmL286cF93fP3hehDyY3QtGEzCTZClQbYOG3VxP32jL0pfuen
	 kh4nikswgeV07LW/TKzdKFMbYTQ9EWccGFPF8GL6Je0SG0HDmSKTmFHWhe6JzJ26YxEdc
	 yNc2W9jww52dCBLEmhY8h9k9tRtxAZ1+llaxqc5t4WyF4qkuIMd7EyYwy3SgXEAIBCRmz
	 audedoYEooOrxXwnxuyBDK7TlvXmXXkk3pf8TsirXrI9F/ar/4Y/ZaT2PBV8KXFOcH+JV
	 F5Vbx5DOwxy1uC/ivP3BOJvIbMN+lFA2v8hOz27m/5milmD/rVV43YLihJtWawNwlpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="yt/5mdiE";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC55D606A32C
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 01:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC55D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=yt/5mdiE
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id E857844BB3;
	Mon, 30 Nov 2026 12:30:32 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796002233;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qveaagKP6Z3mU79pmlvfps5k/DhQpm0pV+KzHl0T5z4=;
	b=yt/5mdiEqksQildyT4n86GtQE1hmetLiJXUeZwTgBQdGjEMCr7RtivLzOsIvc7jtgnKFpp
	NREeHu/oRDzcUGibZyQj6WmiF9FZRg7yPqh80llwNUt0Rv7lFVISWP3OtDsZX3s9zYwTdv
	KHofHXxQ4GNNn4F7Qd2UGj9hnhL6F2uOyvc0wE2eRuQxAy4z4k3hLb0YD09ElMo4NX2C1l
	SDWKfyVWXIn+b41eFUl98j3SAFoX8OGBBHaJvdCEex7XmKNGyoeAyxO7hOF/RAK5K8wzoN
	4rOQ3j1J1Vw1gkJ1fbS7jaTHnIT/v5tfcE/auxM9su+xjDwFmMUlgqPqx5a7Xw==
X-GPT-Reason: legitimate; the message is a technical software patch
	description related to kernel networking (stmmac) and hardware
	drivers, which is highly consistent with a personal or professional
	technical mailbox; the From domain (d-silva.org) matches the sender
	identity and the content is a specific, non-promotional technical
	update; no phishing indicators, urgency tactics, or suspicious URLs
	were identified in the message body.
From: Alastair D'Silva <alastair@d-silva.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 4/7] net: stmmac: dwmac-sun55i: Invert RGMII RX clock on A733 GMAC210
Date: Mon, 30 Nov 2026 12:29:59 +1100
Message-ID: <20261130013002.3513695-5-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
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

A733 GMAC210 requires RX clock inversion (SYSCON_ERXIE, BIT(4) in glue
offset 0x00) for standard RGMII timing. Without ERXIE set, RX requires
~3.8-4.1 ns of total delay (almost half a 125 MHz clock period) instead
of standard 2 ns RGMII-ID timing.

With ERXIE enabled, RX timing is satisfied without PHY or MAC RX delay
chains. Downgrade PHY_INTERFACE_MODE_RGMII_ID to
PHY_INTERFACE_MODE_RGMII_TXID (and RGMII_RXID to RGMII) so the PHY only
applies TX delay and boards do not need rx-internal-delay-ps overrides.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
index 7a3ce92be821..e311d5fccfbb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
@@ -31,7 +31,8 @@
 #define SYSCON_ETXDC_MASK		GENMASK(12, 10)
 #define SYSCON_ERXDC_MASK		GENMASK(9, 5)
 /* EMAC PHY Interface Type */
-#define SYSCON_EPIT			BIT(2) /* 1: RGMII, 0: MII */
+#define SYSCON_ERXIE		BIT(4) /* 1: invert RX clock */
+#define SYSCON_EPIT		BIT(2) /* 1: RGMII, 0: MII */
 #define SYSCON_ETCS_MASK		GENMASK(1, 0)
 #define SYSCON_ETCS_MII		0x0
 #define SYSCON_ETCS_EXT_GMII	0x1
@@ -47,6 +48,7 @@ struct sun55i_gmac_data {
 	u32 txdly_step_ps;
 	u32 rxdly_step_ps;
 	u32 offset;
+	bool rx_clk_inv;
 };
 
 struct sun55i_gmac {
@@ -163,6 +165,13 @@ static int sun55i_gmac200_setup(struct device *dev,
 			reg |= SYSCON_ETCS_EXT_GMII;
 		else
 			reg |= SYSCON_ETCS_INT_GMII;
+		if (gmac->data->rx_clk_inv) {
+			reg |= SYSCON_ERXIE;
+			if (plat->phy_interface == PHY_INTERFACE_MODE_RGMII_ID)
+				plat->phy_interface = PHY_INTERFACE_MODE_RGMII_TXID;
+			else if (plat->phy_interface == PHY_INTERFACE_MODE_RGMII_RXID)
+				plat->phy_interface = PHY_INTERFACE_MODE_RGMII;
+		}
 		break;
 	case PHY_INTERFACE_MODE_RMII:
 		reg |= SYSCON_RMII_EN;
@@ -253,6 +262,7 @@ static const struct sun55i_gmac_data sun60i_a733_gmac210_data = {
 	.etxdc_ext_mask = GENMASK(17, 16),
 	.txdly_step_ps = 180,
 	.rxdly_step_ps = 180,
+	.rx_clk_inv = true,
 };
 
 static const struct of_device_id sun55i_gmac200_match[] = {
-- 
2.53.0

