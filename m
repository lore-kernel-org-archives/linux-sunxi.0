Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141951;
	b=jBq0M5AugIgGWnMvxIIQ5lCnUFHGXpzESUgrpj75AKVpHSQXPj+rYY0w4WljiVVmDrm2
	 NP1TUP8F+FdwnKKh3HYWXQVrdLaQ1lj3dYDqsiBnBlnEQ/pRTHP7NmkYebV5BUupaN5Z2
	 aUDe99CD0zwU7TKucpKl0Mb1P1rDLs7XnbOUI3+lAHoauJOIdvt8fs9yrZqDq/W94wqnz
	 yINt06u3lZfxJbMvGpYKR0vjlWL0umi9HU3Y/h7WbessJBd9GJjKbiIlNLl3qReqlEW3B
	 dvYT0PHxigd5tGAJ4RDfbabTqp6y7zPrWcbDd640sHmCW0cVK0zfbYPq8xorTztTqlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
	b=Fh+vDUAG/s6cxTdw4cTw3OOI6TVWmLFKJSO4DW/zQzdODrNPYbmVas6Z3E9loD6HvNgT
	 j2AjuG0oE30gKnzXUa+Wfjf3SGLMzad7pgELtypbgcanggzcYZ/sGOinRx1eDh6u5uK1F
	 ZwcABVwY0GTiLHvCLdnv9i4/cX+UHbq4E2AXOETKvmQtl6IXrlylHvodKP3++R2zul1Ac
	 iVF3kpbN4DWoWMKuF4VUQHRe0IylrGc6EXORc+QNFua5TFwq3Y923AvWTiTba1ksWdrwV
	 VRhZlb5r2nL4nzca/kqBSNQ68PvXwE8Gg8aVfwEMhaHXybwwymwBckGXatfIGeYX6mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="X/BgQeR7";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2078860A3835
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 16:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2078860A3835
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X/BgQeR7
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so126413645e9.0
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 08:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141949; x=1796746749; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
        b=X/BgQeR7UZyf/UVa/FZyfUw5BBKMEiWja4IMljPZSDr7JCl98I3OepBPOTvCHM/26b
         zl58Nyic2tCvwFHwzC2osKeJXXaKu+0ZTx5LcLJ1Nlpdd0E16vE8KMPwvrkTiIAMzM51
         ejpRcP5q307CQmkjkzG2BgHFg5XcbvltKh58Yfx18qvKnMIotFdl+b5/4yJapz+5h0T6
         iZ04OLteaoGSJvHYAZ+5iQvsKDos7CrEuMJktkl5MMuwuj1pBL10Wkatmfd3c/ryI2e5
         7dwsCaYeV7VS6AdGtnZVYifyNsRbl+XiOenhD8Hd3DWunDApL9r9Or1pWZ5nWTbHagNK
         n8bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141949; x=1796746749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
        b=ebYCXTXQVQeaFP8DPowSW/aclzHtc7xcUoC1KDkT5HWZMcPEwXTvN8Sr9idI1WvxMc
         bLdgG0wMgjwZMItSOpwM5W9mALQVzYyuBn3hS9VD4g5OfOOuB073OU78Arv4BIArmxEr
         J5mbre602rNUR3rse6DIl3UIk/1RbuPUjlPseXVBO8pVIrnCRyLXv0wy7E6IfVclDq2o
         gNII8Qbr9/n5DadvWnyl8TolPknff652SZisnv7r9WUyZPccP6V5082YfLM5xx6reo1H
         kcnq8vDRZ5qolyYWnq3eU8g1vkDr0ivTEd6lwCl8Hr3xVGaPGELVfwDYvSp2oMSBRPra
         SMWA==
X-Forwarded-Encrypted: i=1; AL+hErFooXIqQFvWpNi+JZEb4xp4NwbYrh5fuI1aZD3xX6VK92/KODjxkRIEps0C+ad0L7Q93EzrzfqHMed+Bg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/rvA6Yp2IhxH2ZrtT9/d/2ZdLb6yFg5ijJje5rC2bYFzdPD7RT
	TMJ3QocEQK+CE3FG/XClcckI66sLhjmJb3K+f9l9DetuoBlg/qL45a0PWHU0Ha6pQEE=
X-Gm-Gg: AZFdTZdiTcC/EQDFJ/WK68XozWC3cqT807EuKF+TdT4uTV6gWQLibMXfkNdmssgzqMy
	LmM0KlJqJuv6LgfGG0yMjn9ph8GjyO101/2w3A3ojFfEL7vXbfGjEn4bsAbkGoPH+jjYkwvC/Fe
	9v4a1KELBX9jNXhOMzspPQFUt0H1YBraNkQTaXTVi6GHzm7h+MFOsvk3r/tH6IO1ovASR8a/5td
	ewy0Ys6pMGY28cp8XwvMLs9peCFqLFvoMgnfrCp0v4T0ZwDqaTeCPYye71k3zhmLIkYEmPW3b9Z
	DtJq5H0Kd59xeZY4Jl+ajC6rwTpm2wZfPVgXWb1pNu9Tmxktx+TQUBZfct+PAiZxSHtKUlRRFwL
	kjoyKuRTPSIrdNCriDJEwbgZTqNL1RNDb7z0MGM/TI0grfxPsFGKKww5YSILPSpsQewwpV8D+vf
	YxHehgl/7w3LoZ6tqveUvMbPM2HDpRRMa5pVrVY9rm9Xba3T6A2Ktr3udMI6dcgmxCmqNdfgO/I
	Ik3UHVGenf/fVvxmtYW5a9eAlVEI/HH0Yx/g5SAnDqsMIZSW9FQ6iDZsOzApB0wK/E+QETG1kx0
	4w/Re1GV3NvbmP19pGiPlS45Z28NUObA7LM8C+rjQiYhEoy0QoJ9j1G/m35IM1RIPzr7M5NaQmU
	DpS96b9xalf6cFc0h7u8DExSOYQ==
X-Received: by 2002:a05:600c:e549:10b0:4bb:a60a:fc8 with SMTP id 5b1f17b1804b1-4bba60a11d2mr277150995e9.35.1796141949614;
        Tue, 01 Dec 2026 08:19:09 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:09 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:49 +0000
Subject: [PATCH v2 03/10] mtd: maps: int0800: Use named initializers for
 acpi_device_id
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
Message-Id: <20261201-acpi-mtd-v2-3-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=893;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=SnrFT6fD2Xg3tKM06mppQmWbU2PiGfhEY9tVgnX0H0k=;
 b=0ECBswAzyVv4//1wthOwX0bD38qhIrqyhCP+l74QoX8DG94eUI+2jMwJ6Ysm7e8I9wK7XsmoM
 0OTLV82oGqaAcU0eQUuV+Q1UEs717IqATkONvAs1YH+qRzWnmb4F4p8
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Use a designated initializer for the acpi_device_id fields which makes the
code more readable and consistent with how lists are initialized in the
rest of the kernel code base. Also drop explicitly setting fields to 0
where it is redundant.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/int0800.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/maps/int0800.c b/drivers/mtd/maps/int0800.c
index 1f5a7c4936dd..feb721908989 100644
--- a/drivers/mtd/maps/int0800.c
+++ b/drivers/mtd/maps/int0800.c
@@ -88,7 +88,7 @@ static void int0800_remove(struct platform_device *pdev)
 }
 
 static const struct acpi_device_id int0800_ids[] = {
-	{ "INT0800", 0 },
+	{ .id = "INT0800" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, int0800_ids);

-- 
2.53.0

