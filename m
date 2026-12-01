Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141965;
	b=eJR6qz0ekV2UM1Q1xdW/Yxw04uEm1QaHTxGBZA3/hvhTGVe30LMiqWH5rl9zRsOr5FIO
	 GGtTgmbPlZ/m59erSnKSLda/sd2xG3VHZpus45Ox/M6JAiUGrqQLxRDeQP8chOIL1EzZl
	 +aBmmSzrbFU21DrV8hAqq8j4FadNcq52VM3dT2nl83LLUOjKd1Zyzo09kfZyGzAsZP7gJ
	 d6aq40rc96imS3b3Cx1P4QTFtnaceVgP1H0rQRtpX0+Z1/WDqZrINYbdI8u4YumluO6/4
	 goNHtAl4uDwVKyT/CD9aXLGNhXOv2No075cUEWLunJhjEx82b368IOUwlbgJdEfZcvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
	b=BIcbBJE0nAEraYnN0fJKRH75t/zeVro/ADX3hpfP3hSJNAMVB2UY794RY3WX1/adWzlg
	 +3WNPkr9xtJ3Grd8C2kyBwhxMcHEIXPqvCSX+pR6zBw+LwyiYjA6PtmHniklgdVMEGq5s
	 Z5rQMCIGFHc6zvfsJ+2DfUGJQSmMEO/u7c4mKoPXmdMpR4cTC4J4aXiUrDtaxAjNQomf7
	 mCUK63GLNSJxgvpnSXGftk3b8R/7QX4dHrPDmfVXrXUjjvJFIQ/x7HeiWO+UFscdflSA+
	 HW7WmK3ZDk8xqTiJ8/0lx3GwmeFk7sWHNgo8N4HH500FlPeK46xeREXqJkq6Jbb2nmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kEhxlt74;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984FF606B962
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 16:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984FF606B962
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kEhxlt74
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso59936995e9.1
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 08:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141964; x=1796746764; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
        b=kEhxlt74m0lGH09+5JbaBtNkqXoZxGsj16EpZoN2ytykx2zmS+ygNDy5BDLS45IJNZ
         UKyczqPjkW9hIXL1T4cTUPT9m9jcx5hjQyoR2md/91/8S7B0jWj3Ng0smN5/C3kOXBdU
         1Gof4LH7IOKzUr7nRaPfkh+K7hPeX6eAHyikIfSKa8onN+NSxS15aG3czrgpdHrUUhnL
         RfyeX4H6mskMjunrt0oQQq9OJTFEHmwfGDXqmUkxIalQRjUgs0Vk1a/SSk+gE9+1KlBu
         VOjC40UaW847mJDdy2zo5CXlyhBJG0D+gyFQTxhuChG10biqMnHxU9q20WP0KN4X1EXJ
         5XRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141964; x=1796746764;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
        b=G7KZ+CB4B8GZwaGvzWKn+lzaiuzgQVUJ6sn6oa5fpfqF+VxjU03Aqcg9K0lmy7sVDJ
         KiLvJHEcVt1bhze4JoMrI4ughRbJS0Qg+OdTvrUQc3y2BRau7jWgMsr8KYYY5grHeiYR
         AhPrswMGS4ToTpkBqeb/UWzLI/Olq9VUOg8jceDXYZtW72QioZP3uwvdjh0q7sZWKaDx
         b9DcAGgACkTqGZb7mOWvrwVGd0ujvuYmhTUVb5dvwBkmrIW7Muk7nKCEYQSvS8yXwke5
         n/Loibx9t6WoffJQZ4F4UiPZyDVPxg4giknd2AWgBBheVDvYva7xiyAo5f5444jfSaL3
         k2OA==
X-Forwarded-Encrypted: i=1; AL+hErGQRsqDMaC8qE0ck+QGO6ynIzlTVfgfOJoLQGzgA0I9kE9uev86x2s6Q/JFHZlj5tR6qyyOfvgQizE4ng==@lists.linux.dev
X-Gm-Message-State: APuU4Z+0D5/nZvfEKYvD/hl9fI18qu6uUH9Xu1dyIi3gE4hNm/z/pzcq
	Ld5Gxv5lez4zNKcKsIitjvQLxdg5G7nTdG+8KEwoGuhbopCuPAaFcMeYh9cF+c0KzKAfzuzE9b8
	OyFmF0A96wA==
X-Gm-Gg: AZFdTZeDxghx0RQ7M9UNK5LPO8I9YwTdVBrva1L4mT4IcKzNJnDRBSHWppxLia2dW/J
	L+SoQnqqEd6LmEXnAXqW3f1bmSTsfpOMD8rX9gjqemhz8l/mjLNSFWaaWSPLhk3snCRCJG8B+mw
	wyf7EDb2/pqQfXjMpnhXgvBJ58bDPItoGnyt7PnoZNmFY7JpzFawC56tjIeMc0/vImCigE99MES
	Ok3ERnwUQlAkp31tyQma9J91SbCu/PVYfFWuIUNgyS110w8JVXWgZPAYo3Xc4ZTg+AWMfUUOLOS
	XrwFo9KTOa6ooFR/2jWi1xa2vnnX2BktTI+AFgwZrqEov45LgxSIUouSRTZOT1q4le/o0s8JJEk
	tuB9ONU4G3AN0Hnc6ecAs9Ep6tb5nsRSstfk0asTXSJYfFbnJHTzYRC6BmoetwoEyt73LEbZePw
	9EPoxSS/QL2dFGDeL3os8iSWLUxizUhS+gy2FQBki89LqTpsl7zEJfx5/b4SythfNf9lqQlJqzS
	UJwSKDbNBn/0QyDxn4Qx2VcOz70xj7wcvf1Pu8a8z7dExN/0qgBBJ01oO+2HZY7v35/b7cCMsuJ
	abCmR8+3qERCEm6YXFB95lOC8SJLyXzGZIomVOV87+/b5VNYCc1ETdroDi3+2bNY1rc74IF+cyu
	A17ny
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr716199015e9.9.1796141964006;
        Tue, 01 Dec 2026 08:19:24 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:23 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:54 +0000
Subject: [PATCH v2 08/10] mtd: maps: Unify list terminator for of_device_id
 lists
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
Message-Id: <20261201-acpi-mtd-v2-8-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=2078;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=S4PruIDgOCDO87SqFCkzO+DoK6KLGMDPT5AWOnOfdqc=;
 b=YXk4wEAU4TKN44xsQi4oWfKttOSO/SHiC54lStPgCJ5Y19ZL/aRgwDFirC+X8O7rNsfWwOa78
 1JVs/J0IqHtAnjSezCsU2TOuP/ANuKgy503/wQvVnuuy2zE1a49IJEo
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Unify the list terminator to have a single space between the brackets and
no trailing comma. This change doesn't introduce any diffs between
pre/post to the compiled binaries of the modified drivers and just aligns
these to the common style with other *_device_id arrays.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/lantiq-flash.c      | 2 +-
 drivers/mtd/maps/physmap-versatile.c | 4 ++--
 drivers/mtd/maps/sun_uflash.c        | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/maps/lantiq-flash.c b/drivers/mtd/maps/lantiq-flash.c
index 519126abb9a5..1ee15d50bd7f 100644
--- a/drivers/mtd/maps/lantiq-flash.c
+++ b/drivers/mtd/maps/lantiq-flash.c
@@ -177,7 +177,7 @@ static void ltq_mtd_remove(struct platform_device *pdev)
 
 static const struct of_device_id ltq_mtd_match[] = {
 	{ .compatible = "lantiq,nor" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ltq_mtd_match);
 
diff --git a/drivers/mtd/maps/physmap-versatile.c b/drivers/mtd/maps/physmap-versatile.c
index 2e779111bf79..9d308c4f21e5 100644
--- a/drivers/mtd/maps/physmap-versatile.c
+++ b/drivers/mtd/maps/physmap-versatile.c
@@ -58,7 +58,7 @@ static const struct of_device_id syscon_match[] = {
 		.compatible = "arm,realview-pbx-syscon",
 		.data = (void *)REALVIEW_FLASHPROT,
 	},
-	{},
+	{ }
 };
 
 /*
@@ -77,7 +77,7 @@ static const struct of_device_id syscon_match[] = {
 
 static const struct of_device_id ebi_match[] = {
 	{ .compatible = "arm,external-bus-interface"},
-	{ },
+	{ }
 };
 
 static int ap_flash_init(struct platform_device *pdev)
diff --git a/drivers/mtd/maps/sun_uflash.c b/drivers/mtd/maps/sun_uflash.c
index cac780cd23f9..2960cebdb0dd 100644
--- a/drivers/mtd/maps/sun_uflash.c
+++ b/drivers/mtd/maps/sun_uflash.c
@@ -138,7 +138,7 @@ static const struct of_device_id uflash_match[] = {
 	{
 		.name = UFLASH_OBPNAME,
 	},
-	{},
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, uflash_match);

-- 
2.53.0

