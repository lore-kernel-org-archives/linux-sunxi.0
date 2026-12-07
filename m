Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625334;
	b=Rzs8rxKDzaOcwehUC8PZkLrEffy6J7RMnFEbENwKXIq3yKZOuOtFPB8PZR46e9O8jDgu
	 eZJLA2/NTrDSVBT6HKIL9TO/pwuGwJkQJd1eYQAKyg6GaHhkxZCcz6qTFxpbmLEir2Eg6
	 W1O55COqM/uPuN7dAOe3TV4QbXgOSO9N0FCLgZ9RVXdyknl2G2dxFG9buEMfPxOvbRtk7
	 7Lw5DkjJWJOrKdaEYQxmeEj1PGV4qH3MgT8Xy5ulO7d8pTwTvfzW97cmW1mpwLQ+A9Vtr
	 L8WOH9bi+1Q50107X/C9PIq6CdMfSegmHksTnVd8kmLaq3zGYxAnVFZGmMeUUJqi60A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JYnhkJsZ3YZihpqlNocxqXaX9BcSxcg28pisNrGW1ng=;
	b=vdqHM1/YICgMeEwcxE7I6JXmLmr2MltrSQX/j2BPsofZEG68sLCYcrF1+t+s5BpEPHCq
	 xu7C2+rfYWBNnN4ht+3wgm0YEtfJD0ONARznyp0teR5F1xR6PSRBIoTh1MoR0MRQsC/h5
	 nJsZHIfXSeq9D4fh5n1rKltlI6s/njN1xuzlEbSFecT6JbsrR6lf41AufM4hfgJJ1ycd3
	 TSD0ogZYIErZZBv7mSXj2J00MxMpDve958qJl1XfweqUQrxM7TtLEvTInQUhEX4bdph8g
	 QxlKVdXLE7znSbT5/Be90G3VvknLAAe5PWNQCUjC/w/k7DbbZC0oxnTesijJUoUR/jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvk39lxr;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86ECB606A68C
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 06:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86ECB606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvk39lxr
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4b8587b395aso1803755fac.3
        for <linux-sunxi@lists.linux.dev>; Sun, 06 Dec 2026 22:35:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625332; x=1797230132; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JYnhkJsZ3YZihpqlNocxqXaX9BcSxcg28pisNrGW1ng=;
        b=qvk39lxrXgLRFCrV734ApKEmclJmpQ4gdm2D/D6VjS9RrEcJfTWComfiPw3R3DE6fI
         eHY8YlpAFPOWkBqhDYa+21jZsdnEb5CHAjnYgiYFrOl5m4RMJa3BB5qKdlggmKwqydG0
         R8JdVXybfU9aOt4NegG1DmdsRvP1H/BkQbyTxwae0DU6DIyEYxX9mBpbfVn6V3UQVc3h
         A964eZHcq3AzX5AHhFO2nmrjorYtM469ieXhsHqk6+OlP2q42H0RvWq6mLbVS5x8F7pf
         GbSsjHjOTGp4KxLswkVqOhv4E+zjjre5hHvffd37U254zQAi88PacVBenQNFBkoEXfqN
         2SQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625332; x=1797230132;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JYnhkJsZ3YZihpqlNocxqXaX9BcSxcg28pisNrGW1ng=;
        b=lVcW9q3O9/WZuFxAoZyb3v8ujfJkxX6zEaGbpUdKAnccJTT2dH8Qd7DvsJQY7Oh4JO
         2mpmZvC+m/Xtff58IVm4f/jJtmS7Kr3rAjTqCbN3yW50359RJN5sAWnn2LOtvYRAq4Q7
         dO8g2BkDNdtm78Pap5kFYIBlPZf28Gk49wCuklsg35Sl1jPF5CZX6asRasTb0n8o8C/n
         A8aYkJY4Uwbv6ROQLoXHToSkv83Pho1pQk1k6wOFcz+Uq8Oi/TF7ZZTmUZ/42dErNTKd
         6oUMA5CUhjeJf19QrkrNemukcn1fZ3ct0H18fynCYKfeACAegGcwwLBjdm7HtyZyngOK
         BXJg==
X-Forwarded-Encrypted: i=1; AL+hErGpSAzVTAC2SpaElIWJ7gUfdEEGe3TJysgFQHcwAQpkxpV0ttmGfJcVdtZ+6DZ+i4eebwXrSHqqxFH9+g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9uUcLDaZPX/gMbuzw8JxiViO7jUd2j3XN9BVrSs1hQJqnZLmif
	3MWOvxzLb8n/Xi0/udXiK8pCa31RMHeSuOvDNuAZMhvQ9P7TVUOEgi4T
X-Gm-Gg: AZFdTZcAm3yFFhOfjgg92zYCVje0+msd0oIObVhfT90e71TrjFVIQK/oj7hqA1VjBUg
	DNaHKew8SsLkeEwqozgaZdpZ7PLaPC9MdxfuHH9eKBAxzdlCfSw+h0hKwdURdZNRcaqgi2n1Pf4
	HJaNLFUBpuXJ0uvdC6fRchaL6by+Acitgjc4PCicYM/2hrcfsJoV83REvik6EydAyRy48iADdgv
	PBj/VOmjH94PmvT5Wj4HmaGc67b+M+5SX4EgqrJ1AscFhTkmqGluHjEJcM2N2MVIyWuLBDdSGbG
	0WEgPo7NwZEqv2ruAjsfzf5HyXuN4LL/3xYEjx25d9xWcdM40f0Ksp4kaxmlBDMOSEmwEuVJm9j
	D3F84ye1mUAurKZc7UCvs3WWZ1cogc7M0P5Xx42IG1+DWT00io9dkjzllRO08W8I483f0XsaXjO
	q9pKvNA81NuKCtJbyE5E4tSH97ORwKNNRcZzsYJquG7BQGzNACiEjSr8JoXg+vo3STsaLFe6EEH
	3zSLb+hbHA5oQPECdpGJY3avDwgcE/NweNtwPPYRnTcQmeC8bARneOEW/RrIz4dOC1xpHF2Ti9P
	6KVT32VjjvU1Ykunl6azdJwSUrIDo0Tpx4iz+/s3vyM4EQXBd5AVWyNyA+zradTVdCs14vgimVM
	9M4hncyX3lbxPJnozs1W7617H7xAML4GDWiwkOJmoRBkVeYmC2q1n0sVIm892zXlPuRyoPkgMRc
	bOH42bfMf9LWkjUGNqJmX+g3jEAafY2EpJQUBUQrNEe+8FSKvJwp0wqIE=
X-Received: by 2002:a05:6808:2216:b0:572:6ee:8b65 with SMTP id 5614622812f47-57f203f8ea7mr8626732b6e.3.1796625332369;
        Sun, 06 Dec 2026 22:35:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a839csm7130837b6e.9.2026.12.06.22.35.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:35:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 23:35:21 -0700
Subject: [PATCH net v2] net: phy: xpowers: prevent TX trim wraparound on
 AC200 and AC300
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
Message-Id: <20261206-submit-acx00-ephy-tx-trim-v1-v2-1-d2c799a52f2b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OSw7CIBCGr2Jm7Shg62vlPUwXFAcZY6kBbNqY3
 l2oF3D5P/Ll+0CkwBThvPpAoIEj9z4HtV6BcdrfCfmWMyih9lKJGuO77TihNqMQSC83YRoxBe5
 wkCiF2O2UPJCoasiIVyDL44K/gqcEza/MkAeZVMDl1upI2AbtjStVPm47zb5MjmPqw7T4DXLh/
 KdSbNDa403YfXU6mfZyz8znxvQdNPM8fwH9uEz/+gAAAA==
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
Changes in v2:
- Use FIELD_GET() and sign_extend32() to decode the four-bit factory
  trim without a signed left shift.
- Link to v1: https://patch.msgid.link/20261205-submit-acx00-ephy-tx-trim-v1-v1-1-ff8d0f6499cb@gmail.com
---
 drivers/net/phy/xpowers/ac200.c | 24 ++++++++++--------------
 drivers/net/phy/xpowers/ac300.c | 13 +++++--------
 drivers/net/phy/xpowers/acx00.c | 30 ++++++++++++++++++++++++------
 drivers/net/phy/xpowers/acx00.h |  6 ++++--
 4 files changed, 43 insertions(+), 30 deletions(-)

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
index cee6c7ff0278..f08ee52b8fdb 100644
--- a/drivers/net/phy/xpowers/acx00.c
+++ b/drivers/net/phy/xpowers/acx00.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/bitops.h>
 #include <linux/device.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -24,6 +25,8 @@
 #define ACX00_EPHY_CONFIG_VARIANT_AC300		BIT(8)
 #define ACX00_EPHY_CONFIG_CALIBRATION_LOW	BIT(9)
 
+#define ACX00_EPHY_TX_TRIM_MAX			7
+
 #define ACX00_PAGE_SELECT_REG			0x1f
 #define ACX00_PAGE_SELECT_MASK			GENMASK(12, 8)
 #define ACX00_PAGE_0				0
@@ -93,6 +96,25 @@ struct acx00_ephy_priv {
 	bool xmii_rx_clock_inverted;
 };
 
+s8 acx00_ephy_tx_trim(struct phy_device *phydev, unsigned int fuse, u8 offset)
+{
+	s8 factory = sign_extend32(FIELD_GET(ACX00_EPHY_CONFIG_CALIBRATION_MASK,
+					     fuse), 3);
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
@@ -200,7 +222,6 @@ static int acx00_ephy_init_package(struct phy_device *phydev,
 	bool selectable;
 	bool fixed_ac300;
 	bool has_configuration;
-	u8 calibration;
 	u32 base_addr;
 	u16 configuration = 0;
 	int ret;
@@ -269,9 +290,6 @@ static int acx00_ephy_init_package(struct phy_device *phydev,
 		}
 	}
 
-	calibration = FIELD_GET(ACX00_EPHY_CONFIG_CALIBRATION_MASK,
-				configuration);
-
 	priv->use_low_calibration_tuning =
 		priv->is_ac300 &&
 		!!(configuration & ACX00_EPHY_CONFIG_CALIBRATION_LOW);
@@ -282,12 +300,12 @@ static int acx00_ephy_init_package(struct phy_device *phydev,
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
base-commit: 229a3df3965f65d673a40b89433518812091eee5
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git main
change-id: 20261205-submit-acx00-ephy-tx-trim-v1-10033217e045

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

