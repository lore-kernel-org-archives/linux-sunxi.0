Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812878;
	b=buWBuHj+QtmhuR2+v8ssgBbWQzZ57FX/jincRrOZuBxNUqmZ0vhHMmRZx34hLi71mfM4
	 SfmhaGxAn1I9Q8peJcDMqC68hcRJkBET6fgsr8PggkEQT1oh4wfCgXzrcR93miDvOYPqn
	 kuqGACLCS8231yyeStvxuPLvAJ7qo8SJDC/Ka6LCfTBcY4Vl1tbNLDLKyNIJ6HfCSQ9WL
	 Caz+e3zHKSUUU68QJ32jHpJyU1rcZ42ZcCtluNhyL2rxjMYy87BesDO+iwf8Q0VQijqVB
	 qXrn/x6nHEx3vZZfxvQAZE81QQxe5sJ+X5Hz4HlG6Sph1Q3hHTd0jLr+u1VVlOQAsTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
	b=RU4VWbgZ/8hLu8fNfyUkLBaKy0NST8XJ6AvIskM/9yFjGhdPR0zIqwkiqLERpjGiv4PE
	 uZwoiqYoZWKy0E2xfJVd7qbX7uUHjEieAH7hDRRKpDvWgrTXFOJrKLm7JdBJw9At0lwdq
	 thvINM7rRMBWuYdIW8U96X8ybz9nbiu4pvdxNZpcgwK6glv5bY+ECv0rSA9olNE1wG2u3
	 viFcg/Af9O5C/kxW7oUlCDZpDa1emdU9fALHJgWXox0iVwnttLuR8xsdFEmU1isqYKSkg
	 NcCiP8Y8QUPmsea0kQDC5eUqYjrziGroEQXORmJc0NRaDWDvlswscRkkvVI+fnPbGJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00wflCQr;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ABD606A31D
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 10:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69ABD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00wflCQr
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5df1f13so637449c88.0
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 02:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812878; x=1797417678; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=00wflCQrv/KPviNjKgE9tMDch958sV1MZ99FVKTulniJFMmCVJEYRylrScPV0DHzM4
         r9jVJRk2DqbKqHAi6HDLfiu4p8DJPGcBEbTED6kzUIQmJYT7Lw7eJ7OVZkx4RCEbNNe9
         zfz8JIKXSBxVRJjIIDltL6EPRW6XZTpCfzH9Daiu/zGdvM0r4B09lwBvjHyGNjw3a7ve
         9XqoqXerxr2OJB4ul2BWie07IoNEVQcxQt5nrYMFBoY6MMcyT6RqnBb4WRqcJ2Qpb1lf
         rJx3aLk9f72vNuGKnO2LHEK+rO0wM8YiJZCjgTncTXRFhWmet6C1r1zsGIg9TasD26Bw
         xRHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812878; x=1797417678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=hEy2cbTz7RZEDV+Evb3CMhmLpRYIRyr4k6D9F61QI5ihtXvapwc3tbmNKFX6YS0fBS
         IP13/0l2s2RdDJMcgUJHJHJiobYYIExWIBI0W146OLtoiUqvuezPFo9BzQ7550r+Te6w
         EiSjUYI7TFYLheoWLWM5rOZ8HwwKy5jyuRwgodJyhjsQfv36JDL5RKkrP2O1uyPcvIap
         UgJFhV8ocadU/FaGLDe9rOIPdunOe+W8dQcPyakJh1yatWAEysVt+SQ4FudwGkK8haJz
         c32nCkL1oREQuG6SbFMHM/dcvzBYFNKatE9/p/erlSJaHnhCccdaEWmbEfdxkUJyNNgy
         ysGA==
X-Forwarded-Encrypted: i=1; AL+hErHz7+ZJN4TVFmF0slrbxgdPJYMiqUoxOxhKaPdCEoYERzFXrr0bE4VJg2/WKg3P4QaUA8j4mLAT7rY2BA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+9nhBNiatvjqC2YAbGRsLEjMQFWeZZhukVjuvkzMsmCdN+xzUF
	tJAklFItrcJ0n/xWwX04wEeoK6WNngvCeP5OFlb3E+NMGGzHKLLakfB8
X-Gm-Gg: AZFdTZelOGa/nG6zJ6b2RX2EgYuL5K+8m0eCRKwBkP31Bk7p0mHJaDu+CRfBMPoeaVm
	wngDYbLFg7HZUEabU4ysSPvY4PTJrGikbTPpWO4J7DHFcdPhgReNkCLqyhtj9i6l82iAFx5mVnN
	zbFn0JysPZekSuXoAHqxRi+iME3SPh3gOhRtClPSEiPgAst+/+TC5uUkv3Jyn8JUju4xhNrBjnk
	OQBW1yH4piaU3CHzpC6lu5c6zY291W/LC6rZS8awE5zMQCnF8WJKYS6DvpVyeWRyAmyd1nwaIja
	lUdbAZgSXE2SluLavwuNofDqly+bn3PnKP7eU3GFsLgx+s+bdjWg5+LsSzl8k6qmDctLTA+RgyX
	aWRx/7bEBv+aDl8TKdQjfS9pAYX9mDP7AVsHPWPa7dhTfH0tpo0U4zjxSGpmaid/ChaUfK2c12Y
	33dTCDqtpPmwL0tNOVZ512ieZH+MgKVnWdzgseQ2aSEtRfZ4P8+C4lGz8fF95gRslcIlUgw70vZ
	aoVGSWtiyYlQfqJpuITDAlGQ0Xnf3SIotag31aDfxDplYES9SMztc0CzXFjWB7+YngoHICUwuU4
	N5UDYb+2hUGF4dWfbQIb5aeGEYZQuiLxki1/7b9VSyMoyQ+Vr+q574hBAJu8wF54Im1CXzJLySb
	CJ+akLo1Lq8zS9oUvofzEPIlCVCtQ03Ewgd8VXPof3Smmdh0=
X-Received: by 2002:a05:7022:b194:10b0:1b5:4aba:b087 with SMTP id a92af1059eb24-1b5fe6ff4dbmr1801429c88.3.1796812877551;
        Wed, 09 Dec 2026 02:41:17 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:17 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v3 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
Date: Wed,  9 Dec 2026 07:40:24 -0300
Message-ID: <20261209104025.84201-3-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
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

sun4i_usb_phy_init() deasserts the PHY reset first and clears SIDDQ in
the PMU HCI_PHY_CTL register afterwards. The order comes from the H3
support and the reason for it isn't documented.

On a Cubie A7Z (A733), the Wi-Fi module on USB1 sometimes came up
at full speed on the OHCI companion and failed enumeration with -62.
This happened in 3 of 40 warm boots with a separate local PHY tuning
change applied.

With that tuning disabled, the current order failed once in 31 warm
boots. Clearing SIDDQ before releasing reset had no failures in 60
warm boots in the same interleaved run, or in 10 cold boots.
Why the order matters is not understood.

The vendor BSP clears SIDDQ while the PHY is still in reset, in its
common host path.

Add a config flag for the early clear and set it only for the A733,
whose config is otherwise the D1 one. The other SoCs keep the current
order: the manuals don't specify one and they weren't tested.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 35 +++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..c918085a9281 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -105,6 +105,7 @@ struct sun4i_usb_phy_cfg {
 	bool phy0_dual_route;
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
+	bool siddq_before_reset;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -253,6 +254,19 @@ static void sun4i_usb_phy_passby(struct sun4i_usb_phy *phy, int enable)
 	writel(reg_value, phy->pmu);
 }
 
+static void sun4i_usb_phy_clear_hci_phy_ctl(struct sun4i_usb_phy *phy)
+{
+	struct sun4i_usb_phy_data *data = to_sun4i_usb_phy_data(phy);
+	u32 val;
+
+	if (!phy->pmu || !data->cfg->hci_phy_ctl_clear)
+		return;
+
+	val = readl(phy->pmu + REG_HCI_PHY_CTL);
+	val &= ~data->cfg->hci_phy_ctl_clear;
+	writel(val, phy->pmu + REG_HCI_PHY_CTL);
+}
+
 static int sun4i_usb_phy_init(struct phy *_phy)
 {
 	struct sun4i_usb_phy *phy = phy_get_drvdata(_phy);
@@ -270,6 +284,10 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 		return ret;
 	}
 
+	/* Some SoCs want SIDDQ cleared while the PHY is still in reset. */
+	if (data->cfg->siddq_before_reset)
+		sun4i_usb_phy_clear_hci_phy_ctl(phy);
+
 	ret = reset_control_deassert(phy->reset);
 	if (ret) {
 		clk_disable_unprepare(phy->clk2);
@@ -321,11 +339,8 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 		clk_disable_unprepare(phy->clk2);
 	}
 
-	if (phy->pmu && data->cfg->hci_phy_ctl_clear) {
-		val = readl(phy->pmu + REG_HCI_PHY_CTL);
-		val &= ~data->cfg->hci_phy_ctl_clear;
-		writel(val, phy->pmu + REG_HCI_PHY_CTL);
-	}
+	if (!data->cfg->siddq_before_reset)
+		sun4i_usb_phy_clear_hci_phy_ctl(phy);
 
 	if (data->cfg->siddq_in_base) {
 		if (phy->index == 0) {
@@ -1013,6 +1028,15 @@ static const struct sun4i_usb_phy_cfg sun50i_h616_cfg = {
 	.siddq_in_base = true,
 };
 
+static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
+	.phyctl_offset = REG_PHYCTL_A33,
+	.dedicated_clocks = true,
+	.hci_phy_ctl_clear = PHY_CTL_SIDDQ,
+	.phy0_dual_route = true,
+	.siddq_in_base = true,
+	.siddq_before_reset = true,
+};
+
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
 	{ .compatible = "allwinner,sun4i-a10-usb-phy", .data = &sun4i_a10_cfg },
 	{ .compatible = "allwinner,sun5i-a13-usb-phy", .data = &sun5i_a13_cfg },
@@ -1029,6 +1053,7 @@ static const struct of_device_id sun4i_usb_phy_of_match[] = {
 	  .data = &sun50i_a64_cfg},
 	{ .compatible = "allwinner,sun50i-h6-usb-phy", .data = &sun50i_h6_cfg },
 	{ .compatible = "allwinner,sun50i-h616-usb-phy", .data = &sun50i_h616_cfg },
+	{ .compatible = "allwinner,sun60i-a733-usb-phy", .data = &sun60i_a733_cfg },
 	{ .compatible = "allwinner,suniv-f1c100s-usb-phy",
 	  .data = &suniv_f1c100s_cfg },
 	{ },
-- 
2.43.0

