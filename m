Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141946;
	b=MSYOVESgJpnV6SdFcKAiHbbM5T5+URenvRs5oExqPqqFvrik8OVmKgOL01X/VAnzHEj6
	 4g34aJPSRZGaseH93R6zzQ9EbBQGWDoMf5b8ECTTm6q/CdrZxatIx4F/kaBpXPXKYxFIW
	 YDlCOA0xeUk7znF/vfp1oWFzt6LjAvumBN3gXz2kxVAP+1w2sl4QXx23Wm8Csk8TPlG1c
	 sHzDZ7n7X4mCIzxKLc3gRljhpqlf+cDWNfnmNwCtVtMO4WitqMwLtnllnaF/CL9H3ZE2m
	 yQvc333ilqcCf7Gnk91L2YWxNPvgEUpmvBrEyUe9CgWm70mTysac/8ieDHfGlqvPqoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
	b=dOzpvoqKUawkVoUA1rqFVBCUD7EwCfcuV5aODIJCLsTF6yPlCZVak4O0W+uVlCcmwFjI
	 V+InOVWOmbvR0PF/vTb0MpWe4y8agA5ZyUkC7o7WIAsgLLCh/rHxBRD5aAzXHr6tajJik
	 14MTtb5H3p7YzJ4n1L3zIf8U3ePHAh9inP+GhgJvIfTo/gOG3Cdf1B+n7UbEnTSSYbVJz
	 A5rTjBHW6XC7Dw21/5tqIG88kV7V/XDQIpOBsbZpoRPxweQT7JaJ8NMb9ulPJAqF1sDni
	 fNkhZIC258rWGrc0+TVch4VdF+KgQyayDAH4Ujx5A2JadxumpIMWx7ahevinPp0alxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aar+9Zcg;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A0D606A335
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 16:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A0D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aar+9Zcg
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b467581b98so112085255e9.0
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 08:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141944; x=1796746744; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
        b=aar+9ZcgpwSX0MFIWOv620FR5aAA/Dswt4ekeIK+KLmSOS+oJv0pBK0JtTUiF7usEK
         xQe90st/QPN9IicW7VXKA6IeVQ8KoDEIPSK/+Ljn860MU15rBhv7hYKEXq5pC865PHFj
         P796VNG7xcIqpxd9tGtHX1QBDmVrERYBL7Lp0teh6oUbh75zrGtkn6Whox7Lu/+hM7oB
         pqNF72aPIm4d9dhYOT1aQT73/aQ8DP5y+E2nWsOhGkdYKoz1Oe6jZlJ9U3e9nXWSimn0
         w5YcgXoPrTGAA7qY7TnL7K0vLVPZoi0ta2Cz/b3siMfgUa2Lcic3tJvvC/qpcHmp/PEi
         nWpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141944; x=1796746744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
        b=hLo9Nfnz5GMtH0CUXBpkBwW1ecpxnP2uaf/Uc7R1grE7YY2qUYQl2mO4syVJ5SmlPP
         +G8uDw5aJroANMJz544lxa5AFUOQixZH89sN/v+Vp2uDPurE2YU4v3/SlwCDooAhpZ4P
         txpgVtcYaY5bOx4oQqXVvablkZ/W9vPbSIVy5XoGia9c1mMdJf6M8yaGRwQb7ZsBahs5
         RC7RIAe08dqpjIWc1pLVh80swtu2Y9nmNDJ+YjS+ujGcPP1HOKec6vDKXLGp0fnJ17T7
         C9Zhsk6b/ZcCUm2xemCA2JIaUQMZmU1EZWEVPAuc3Oqr3rqkgWJCxJTiVBqRRrgHLvww
         gqPA==
X-Forwarded-Encrypted: i=1; AL+hErFy6WWxjSn2ZD4afasazIwQBJqJRiDqZqS9AjNkuCEh5e/jwR2hZ2QB6fdFqidZU3rxWNIH/K8QSnrSBQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/CgGpRVb1SDFxBJyoO85P5zvArWgDOA6GqOur4EzxEchpk6XTd
	1DdCrFM43is+ZggXygDvu6UmNpZ1jpI4fUnhWo86UGinS0PNtw2f+0TDjYwohwlAtuE=
X-Gm-Gg: AZFdTZdeZKqM+qyADlSiRx+AuundC5diWnWbA4PO15aW2wbs96iFoEIo1uSozI1UJpl
	8zwO2dDuokriMekTRNcMXmDyqN8F8IyGo6+KA2TI+9cgtYJTZz6XDUyOFwafjBWy7Fgiq/i6UyV
	XaG9dtDxITRtRdw5H/qjji4sYbcDF/3XUK27BvUW2OSCBu7aRmCBA4jQCa/LhIju2zZg3fyvrNk
	zq1EL188ZgsSDj7WNqxZaSyrnLCTcuSqXrg+QdXyx/KlyD+HwxM5Gd+FVcY9P6arw/fahK4Bza2
	zj80Rut69GqkmJo6aP/M6m/Fjpx7AhcX20m2kWG3QptGjXH3Z3EzlIxA+jBpxqHCUFfNDqAYzPs
	KqJflRcymHOkVrmqXrJ0RSauWSbU028l+26dQ0uKMXBzpfNFF74cdr4PcCf5oy8VfEqCIBiPrFg
	gcxv5zCbjU+XR8DC3TiVUdkA5h4DdrAkTtJ7NRWZDZjr8HE561aMbsuTbRz6t91XLcfBiuiab29
	6t959qDPiCHW0pZUcRdjum8AHBDUntZH8O2gG+PEQ4SwGBikjdCGBdr+gEj0d+RUdPC9dGqrWYB
	0w3EXQw7+5qnXy78M5rxTpbruqDYqgCicpUYrB6vBKQ8mwuaw+bPhXV4mGZaECAMlUtEkTD05S7
	tfew6
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr723788415e9.24.1796141943794;
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:47 +0000
Subject: [PATCH v2 01/10] mtd: maps: pismo: Use named initializers for
 i2c_device_id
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-acpi-mtd-v2-1-e3323514e85b@thegoodpenguin.co.uk>
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
In-Reply-To: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Vladimir Zapolskiy <vz@mleia.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Joern Engel <joern@lazybastard.org>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
 Han Xu <han.xu@nxp.com>, Paul Cercueil <paul@crapouillou.net>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Liang Yang <liang.yang@amlogic.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=911;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=P/I4FyG5cDodw96HqiXIt4Vu15aZo6QqwmTjAPbMRjI=;
 b=ckbuKzD9lcf4Fddd4NZXN3hWLrNx2v0NEAugrIyKiStmYj/H938LpBpQQ0DQuG1zFpn1pNryW
 cfGSHfBrP8OCo6uo8YWBY498pN0xyDVudo/mnLTy6nQBHGDb+bjIDpC
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Use a designated initializer for the i2c_device_id fields which makes the
code more readable and consistent with how lists are initialized in the
rest of the kernel code base.

Unify the list terminator to have a single space between the brackets and
no trailing comma.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/pismo.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/maps/pismo.c b/drivers/mtd/maps/pismo.c
index b0310fddcaa3..babb6d367623 100644
--- a/drivers/mtd/maps/pismo.c
+++ b/drivers/mtd/maps/pismo.c
@@ -250,8 +250,8 @@ static int pismo_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id pismo_id[] = {
-	{ "pismo" },
-	{ },
+	{ .name = "pismo" },
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, pismo_id);
 

-- 
2.53.0

