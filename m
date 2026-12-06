Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537619;
	b=UYzZtqLl9DuCp3Et3sElO/3T8+OMlhL9xy2MOBCPe8Ke27d9bN12hWqpgSR+Wc4WmBIJ
	 7jZKO/n2PGIEJul8tNCDE3D0pXP7EjUuwglJGaoWqPIG9t4dXEZzVRgmH1VElBbphWXWB
	 s9XGb5imZJ/H3hXQYyLaWshCbGr86BGnYaaSXLEYr043BpRLBtcZ3uEOksI0LJpD+vLDG
	 h0vAWlP1sN/kl2cW5DsaAgZQhGZACIOXh5HP77pg3v09ByJmyl1mjlb99HK+xQogc0E6P
	 +slUNdAi98dmCzayjW5w8bPxXI7NkJZPdmF7qB9pyZm9W+44Rd6qXWgpf89Mzfbo6Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=inJX4evzyff8F4p8378L0t6UKd4RISdTVxfZXQ2qAN0=;
	b=NxiaercdthB3vgmvWn6yWiVl4QQir3aRX3IdYxHdkyxf5ipvvGutA8oGelYBMiIx4xnS
	 cWgrHBQgZBDPBTKMreLjB8LQhQxrn7hLFdPOZUIiQSTQzDblqoY9b02HiiURXlAiYK8WY
	 xnolEChOyBrJ9UbWrFTtuKSxrAiJjWuURs0OQqPAWzQOCY+RAfhBKdAxIhl4ISDxLcWPp
	 Ga9zkdaS+54HN29OUlz70w+SHEC9/foqkkdLvA9RcLJlizJBC8KsCetenayDmqMwYzNNl
	 6P4bOqZSesnPjoL3czUbq6DsSJ2WRYP9LiFx4SnJKs/1Hp9nTDlLunKryPF6fONnoIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwAqJCUg;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4575F606A321
	for <linux-sunxi@lists.linux.dev>; Sun,  6 Dec 2026 06:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4575F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwAqJCUg
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4f14642adb4so1513838b6e.1
        for <linux-sunxi@lists.linux.dev>; Sat, 05 Dec 2026 22:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796537618; x=1797142418; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=inJX4evzyff8F4p8378L0t6UKd4RISdTVxfZXQ2qAN0=;
        b=HwAqJCUgEpWdjfwRrU82jqbX3UUZxHSsgeQRPeOzGrbkGVsclNx5sGGZ5SdNM2HGCy
         eQNju1mxojBCJWW0OTKmzJX1fZyK/zc6OzZqVWHxs82U5i3yI3TS6Llr0I5zhRixQiUh
         REHNcq+UqhM/2GgtsHwLluSj6H58XxH6NZ6dMaGekT6wcZJNei8Xpu6/zOf+BZbCeTxK
         HEVyXmTduSra9CpVhOYvhTZD37vx0GU9sj1RnRgjxE7Iee5TYvij84t6rTO3kFa3+d0Y
         Ecipwr+MVwSNjLT7jkEX+TiU4JChjNXLbBAeHqzSdQHg8T1rhiBabPjrcvcEeAbgthr/
         psoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796537618; x=1797142418;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=inJX4evzyff8F4p8378L0t6UKd4RISdTVxfZXQ2qAN0=;
        b=pSeBgo7k4CLITsGNSz0aKldwKeSa6EWmMoRitljijNfg1vyi3EnxOdXFEhmvDaKqLU
         IP5DxRVRkQzeIKpvRUyFl2qQSycg5TZQKraIsXEL/jHWEe47+lZY/366gekHpkvf0fv2
         Akj9g8Bnfi2lbWaG2eKmuiLiJns1RQKPnEMVnQ7Os3Zd2Zxet3XuZfLgPJ2dgL1B0+Ni
         23znpm0bfW/myPhV0Bd7wha9RQo+ASDlbD/IFT9sZTv4PjmSRCghtdWNd4PSIvYAno5F
         sfujY/Gc0U65Hp7xHOGXkjAU+WC/YDeUrGN8B7ROhvM9viQucVJ66tDHM9JllRUjIo60
         cndQ==
X-Forwarded-Encrypted: i=1; AL+hErEainOTSjrWEWbYkFtl53GrNm+U32dQFiSrMfvxHFa8IZ6kjeNJhrErTn9KtDfSD6O3Z6GwjobGd6niwQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8heACJB2kLVZHmDAWPpdoa6ApK87+clNBcqySYFWaRNjFecjAs
	0aEkv9PKtGbh4HLNSCs9WuRvpHIrDsSNNwIROKGrsoe+m026tqw15zjo
X-Gm-Gg: AZFdTZevS9z6LYnbSizFyyV5brlEwkuNZdpzinrBc5dvStxRygv7/DIcUQdWxETpjtX
	bTISxJ83wK5mj60uxgFPuiveNEqgKlEOC+q6i+8g7j+r0OkaqqaHgYbPCpSzUvcZMozF4sKPpti
	iEyhM21c+AS0XkOQbM4uIpsuKtURwP9u8oQVAQDJ0BZHtLJe0b0WS6XzyMTlGKXzExCBDG05BLp
	Y8wb5LVUfN+GQ7zkGfwxEyNJmBAFL2LbeA6lqMAervW5uFyTL6WyL/Q5nCzM3t2ZtRI7vgdZqqr
	BjrMrCBsFEIRjIFmW2qlNcdV7ylA6Dz39noMro+Md1C98iPd489Nm6v9mSXyA/SchWW3R/ACr8F
	4CG7tHJ1CynLhnI6nPMnX385ZPXyLj1UJr/EWwezX9e72zY84m1jX+pJyZEK/WCWzMwHrM/S6Rl
	JUu9dX2cGcdrlcImRwZIY2yeBJRjMqtof895Qmuj5vAeR+Ge0CU9bHJXwOOsBSC/1506xOVw708
	ODnEELJZx194Sad7efRaFvoQH4KUhFUAoVYzjsu53MWUpFQNjlGqZY/vcqRxO2pdaPJ50jk8qbZ
	eIsPbVTBZXN8299ey9B/EBJZDplbjauKKe9l02hFh2ELI3OaV9W1lh+lxMscL5xtN24x0pBDR0s
	BO+dy2LK0ZhsQfeXqMDw68TQjvKDLq8U7kGbd56Hf95CLyFab/EGSdFzi7wytgrsqZ+A2y719Id
	JIY/vULbK9Pzxewjoh0Fx3LROBwY+jJsp6ZCYPLBzwrVgo0ysl6m5J5zs=
X-Received: by 2002:a05:6808:23c8:b0:53a:88c6:96c8 with SMTP id 5614622812f47-57f2080bda6mr7332082b6e.55.1796537618022;
        Sat, 05 Dec 2026 22:13:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm4693941b6e.10.2026.12.05.22.13.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:13:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 05 Dec 2026 23:13:00 -0700
Subject: [PATCH net] net: phy: xpowers: prevent TX trim wraparound on AC200
 and AC300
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
Message-Id: <20261205-submit-acx00-ephy-tx-trim-v1-v1-1-ff8d0f6499cb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CIBAAv9Ls2Y0LtZr4FeMBcJU1ARvABtP07
 4IeZzKZFTIn4QznYYXEi2R5xQZqN4DzJj4Y5dYYNOmj0jRhftsgBY2rRMiz/2CpWJIEXBQqonH
 U6sR0mKAt5sR3qb/9BSIXuP5lmzzZlT7umTWZ0SYTne+qhftgJMK2fQGgrtsRoAAAAA==
X-Change-ID: 20261205-submit-acx00-ephy-tx-trim-v1-10033217e045
To: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: Viktor Lazarev <vaksick@gmail.com>, linux-sunxi@lists.linux.dev
X-Mailer: b4 0.17-dev

On an Orange Pi Zero 2W with an AC300 fused at 0x6, the 100BASE-TX
link to an ASIX AX88179 repeatedly drops when the vendor driver
programs 0x9. The link stays up with the factory code.

Mainline copied the vendor driver's +3 offset and four-bit mask for
both packages. The TX trim field uses four-bit two's complement, so
adding 3 to factory codes 5, 6 and 7 and keeping the low four bits
selects -8, -7 and -6. In sweeps of all 16 settings, these gave the
three weakest outputs: 28-33% below the AC200 test board's own factory
level and 35-43% below the AC300 board's.

None of 1,705 H616 SID readings contained a negative factory trim.
The 1,694 AC300 readings covered codes 0 to 7; 865 were 5 through 7.
The 11 AC200 readings covered codes 0 to 3.

Use the factory trim without an offset on AC300. Keep the AC200 offset:
on the same single-ended scope setup, the 100BASE-TX outer idle-level
span was 118.80 mV on AC200 (fuse 1, programmed 4), 3.2% above the
115.15 mV measured on AC300 at its factory code of 6. Without the
offset, the AC200 span was 109.59 mV, 4.8% below the AC300 span.

Decode the factory trim as signed and check it before accepting the
adjusted value. If either is outside 0 through +7, warn at probe and
program +7. This also catches an AC200 fuse of 0xd: it encodes -3
even though adding the offset gives zero. None of the 1,705 H616 SID
readings would trigger the warning.

Fixes: 6cc2fbceb49b ("net: phy: add X-Powers AC200/AC300 EPHY driver")
Reported-by: Viktor Lazarev <vaksick@gmail.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/phy/xpowers/ac200.c | 24 ++++++++++--------------
 drivers/net/phy/xpowers/ac300.c | 13 +++++--------
 drivers/net/phy/xpowers/acx00.c | 28 ++++++++++++++++++++++------
 drivers/net/phy/xpowers/acx00.h |  6 ++++--
 4 files changed, 41 insertions(+), 30 deletions(-)

diff --git a/drivers/net/phy/xpowers/ac200.c b/drivers/net/phy/xpowers/ac200.c
index 3718878e3994..9b724a2a4f17 100644
--- a/drivers/net/phy/xpowers/ac200.c
+++ b/drivers/net/phy/xpowers/ac200.c
@@ -209,15 +209,14 @@ static int ac200_ephy_ctl_power_on(struct acx00_ephy_control *control,
 struct acx00_ephy_control *
 ac200_ephy_ctl_create(struct phy_device *phydev,
 		      struct device_node *package_node,
-		      bool has_calibration, u8 calibration)
+		      bool has_configuration, unsigned int fuse)
 {
 	struct device *dev = &phydev->mdio.dev;
-	unsigned int internal_calibration;
 	struct device_node *ac200_node;
 	struct ac200_ephy_ctl *priv;
 	struct i2c_client *client;
 	unsigned long clk_rate;
-	u8 bps_effuse_code;
+	s8 bps_effuse_code;
 	struct clk *clk;
 	int ret;
 
@@ -259,21 +258,12 @@ ac200_ephy_ctl_create(struct phy_device *phydev,
 		goto out_put_client;
 	}
 
-	if (!has_calibration) {
-		ret = regmap_read(priv->regmap, AC200_EFUSE_EPHY_REG,
-				  &internal_calibration);
+	if (!has_configuration) {
+		ret = regmap_read(priv->regmap, AC200_EFUSE_EPHY_REG, &fuse);
 		if (ret)
 			goto out_error;
-		calibration = internal_calibration;
 	}
 
-	/* The vendor driver supplies no transfer function beyond this offset. */
-	bps_effuse_code = (calibration + AC200_EPHY_BPS_EFFUSE_OFFSET) &
-			   FIELD_MAX(AC200_EPHY_BPS_EFFUSE_MASK);
-	priv->ephy_ctl =
-		FIELD_PREP(AC200_EPHY_BPS_EFFUSE_MASK, bps_effuse_code);
-	/* EPHY_MODE and BIST_CLK_EN stay clear for normal operation. */
-
 	clk = clk_get(&client->dev, NULL);
 	if (IS_ERR(clk)) {
 		ret = PTR_ERR(clk);
@@ -297,6 +287,12 @@ ac200_ephy_ctl_create(struct phy_device *phydev,
 		goto out_put_client;
 	}
 
+	bps_effuse_code = acx00_ephy_tx_trim(phydev, fuse,
+					     AC200_EPHY_BPS_EFFUSE_OFFSET);
+	priv->ephy_ctl |= FIELD_PREP(AC200_EPHY_BPS_EFFUSE_MASK,
+				     bps_effuse_code);
+	/* EPHY_MODE and BIST_CLK_EN stay clear for normal operation. */
+
 	priv->control.power_on = ac200_ephy_ctl_power_on;
 	priv->control.power_off = ac200_ephy_ctl_power_off;
 	priv->control.set_interface = ac200_ephy_ctl_set_interface;
diff --git a/drivers/net/phy/xpowers/ac300.c b/drivers/net/phy/xpowers/ac300.c
index 37e40c16cece..68534e6f4d19 100644
--- a/drivers/net/phy/xpowers/ac300.c
+++ b/drivers/net/phy/xpowers/ac300.c
@@ -15,7 +15,6 @@
 #include "../phylib.h"
 #include "acx00.h"
 
-#define AC300_EPHY_BGS_EFFUSE_OFFSET	3
 #define AC300_EPHY_CLK_RATE_24_MHZ	24000000
 #define AC300_EPHY_CLK_RATE_25_MHZ	25000000
 #define AC300_EPHY_CLK_RATE_27_MHZ	27000000
@@ -317,12 +316,12 @@ static void ac300_ephy_clk_put(void *data)
 
 struct acx00_ephy_control *
 ac300_ephy_ctl_create(struct phy_device *phydev,
-		      struct device_node *package_node, u8 calibration)
+		      struct device_node *package_node, unsigned int fuse)
 {
 	struct device *dev = &phydev->mdio.dev;
 	struct ac300_ephy_ctl *priv;
 	unsigned long clk_rate;
-	u8 bgs_effuse_code;
+	s8 bgs_effuse_code;
 	int ret;
 
 	priv = devm_kzalloc_obj(dev, *priv);
@@ -370,11 +369,9 @@ ac300_ephy_ctl_create(struct phy_device *phydev,
 	}
 	priv->sys_control |= AC300_SYS_CONTROL_ENABLE_BITS;
 
-	/* The vendor driver supplies no transfer function beyond this offset. */
-	bgs_effuse_code = (calibration + AC300_EPHY_BGS_EFFUSE_OFFSET) &
-			   FIELD_MAX(AC300_EPHY_BGS_EFFUSE_MASK);
-	priv->ephy_config =
-		FIELD_PREP(AC300_EPHY_BGS_EFFUSE_MASK, bgs_effuse_code);
+	bgs_effuse_code = acx00_ephy_tx_trim(phydev, fuse, 0);
+	priv->ephy_config = FIELD_PREP(AC300_EPHY_BGS_EFFUSE_MASK,
+				       bgs_effuse_code);
 	/* EPHY_MODE and BIST_CLK_EN stay clear for normal operation. */
 
 	priv->control.power_on = ac300_ephy_ctl_power_on;
diff --git a/drivers/net/phy/xpowers/acx00.c b/drivers/net/phy/xpowers/acx00.c
index cee6c7ff0278..5fbf38471013 100644
--- a/drivers/net/phy/xpowers/acx00.c
+++ b/drivers/net/phy/xpowers/acx00.c
@@ -24,6 +24,8 @@
 #define ACX00_EPHY_CONFIG_VARIANT_AC300		BIT(8)
 #define ACX00_EPHY_CONFIG_CALIBRATION_LOW	BIT(9)
 
+#define ACX00_EPHY_TX_TRIM_MAX			7
+
 #define ACX00_PAGE_SELECT_REG			0x1f
 #define ACX00_PAGE_SELECT_MASK			GENMASK(12, 8)
 #define ACX00_PAGE_0				0
@@ -93,6 +95,24 @@ struct acx00_ephy_priv {
 	bool xmii_rx_clock_inverted;
 };
 
+s8 acx00_ephy_tx_trim(struct phy_device *phydev, unsigned int fuse, u8 offset)
+{
+	s8 factory = FIELD_GET_SIGNED(ACX00_EPHY_CONFIG_CALIBRATION_MASK, fuse);
+
+	/*
+	 * The four-bit two's complement trim wraps from maximum TX amplitude
+	 * at +7 to minimum at -8. The offset can also hide a negative fuse
+	 * value, so check the factory trim as well as the sum.
+	 */
+	if (factory >= 0 && factory + offset <= ACX00_EPHY_TX_TRIM_MAX)
+		return factory + offset;
+
+	phydev_warn(phydev, "TX trim fuse %#lx (%d), adjusted %d; using +%d\n",
+		    fuse & ACX00_EPHY_CONFIG_CALIBRATION_MASK, factory,
+		    factory + offset, ACX00_EPHY_TX_TRIM_MAX);
+	return ACX00_EPHY_TX_TRIM_MAX;
+}
+
 static int acx00_ephy_read_page(struct phy_device *phydev)
 {
 	int ret;
@@ -200,7 +220,6 @@ static int acx00_ephy_init_package(struct phy_device *phydev,
 	bool selectable;
 	bool fixed_ac300;
 	bool has_configuration;
-	u8 calibration;
 	u32 base_addr;
 	u16 configuration = 0;
 	int ret;
@@ -269,9 +288,6 @@ static int acx00_ephy_init_package(struct phy_device *phydev,
 		}
 	}
 
-	calibration = FIELD_GET(ACX00_EPHY_CONFIG_CALIBRATION_MASK,
-				configuration);
-
 	priv->use_low_calibration_tuning =
 		priv->is_ac300 &&
 		!!(configuration & ACX00_EPHY_CONFIG_CALIBRATION_LOW);
@@ -282,12 +298,12 @@ static int acx00_ephy_init_package(struct phy_device *phydev,
 	if (priv->is_ac300)
 		priv->control =
 			ac300_ephy_ctl_create(phydev, package_node,
-					      calibration);
+					      configuration);
 	else
 		priv->control =
 			ac200_ephy_ctl_create(phydev, package_node,
 					      has_configuration,
-					      calibration);
+					      configuration);
 	ret = PTR_ERR_OR_ZERO(priv->control);
 
 out_put_node:
diff --git a/drivers/net/phy/xpowers/acx00.h b/drivers/net/phy/xpowers/acx00.h
index 7df6084c7a77..321949b2be3e 100644
--- a/drivers/net/phy/xpowers/acx00.h
+++ b/drivers/net/phy/xpowers/acx00.h
@@ -17,12 +17,14 @@ struct acx00_ephy_control {
 			     phy_interface_t interface);
 };
 
+s8 acx00_ephy_tx_trim(struct phy_device *phydev, unsigned int fuse, u8 offset);
+
 struct acx00_ephy_control *
 ac200_ephy_ctl_create(struct phy_device *phydev,
 		      struct device_node *package_node,
-		      bool has_calibration, u8 calibration);
+		      bool has_configuration, unsigned int fuse);
 struct acx00_ephy_control *
 ac300_ephy_ctl_create(struct phy_device *phydev,
-		      struct device_node *package_node, u8 calibration);
+		      struct device_node *package_node, unsigned int fuse);
 
 #endif

---
base-commit: af61bd1c3715acf0e7f60d77fb06d5f126abdb76
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git main
change-id: 20261205-submit-acx00-ephy-tx-trim-v1-10033217e045

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

