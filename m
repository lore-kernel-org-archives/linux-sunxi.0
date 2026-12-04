Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381041;
	b=V7lNhJYBC0s3SnX8ZFHnW9rIWLcwzoDxjM2ThRZg3nu/gWdsB0T7Y+lpW4BAUTUksVBK
	 cHEylLG70UkYsUieqvkhmgRivruLoXk+LUs49OJOrpoNgpThAo/cIskD1xNl2GAdFJdml
	 ImVvyZITDv9x8xLXwcH9MD1DQmIOXGWQMNxz1XhL4HpJOlYtcE4drj7Lp4ruff4BwNu9T
	 dzzcK11gFeEBMOY3KIzy64axHvjJ8banS/mCm6U8xjrydaBFYn+2To5mtj/Hp5lBVx0dn
	 TdZ6jUTxvhfoI13mrKpZwez9QQF8rfD89xLo3xkV5PLOroGptO+TMAwakSs8EtLBnBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fwu2MOiG9gLc2jw4AzyD4Xb2/eYe2sZcjzrFZOXVefs=;
	b=Yl8L0yWWvjDoth+CheFkoACAYoOn34ham3I6dEnxyOTrlnxwP5yzb1AQMzJQsdDngCsI
	 b4zlGNFpQUzukDaVNxFXvkooVOQgsG8LHDR29GQJnjjCqiZwYCEYa1Q2diCdREgBjox1y
	 xTHulW4fL07kRk37VA/V+8GJQdpyboGoMfBiFfMEU9HZ9dKRj8mppaLqiOmKQUeaf9Yk2
	 urvvbyYIG5wwii82LXb7W0bNiHKpeTs20oz1Cgdq9kT4qBGHxZtWTz05e5hw70odO8LDW
	 uxPOVKr6Y4XHOP3yv5g72L809IJc1UhhRhk/PQke2eqx5oC2ECD/CtY0dHP8sCcYoQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNYEGVsX;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5E3606A33C
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A5E3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNYEGVsX
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so458008a12.1
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381040; x=1796985840; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fwu2MOiG9gLc2jw4AzyD4Xb2/eYe2sZcjzrFZOXVefs=;
        b=yNYEGVsXC3e91Kxo8vHIQKorjD4nouSzwcjGCHxVZPnPEj9achB+w5zu+wDEdpyGzy
         u7dnPAstgMNx5csBmxOfXirlZTNp8EnRweA0ojXJ0xBdIcO717iux+b2NwLVXeWlqCE6
         2ACnv7pzTn0yccQfjgtTky1Jqwq6BjJNTDCzDv3OgtGyDcR8W5cJ3Vf1vOKd0lMZqPZH
         wRvV+wFgNtLA0frUSzsGnJlSyqgi0punw4IaV3X84EoABLBaqrPt6ewj+RJG/jFLaGah
         mdCiOee+SscTuX8FK8XG/7zseTi6a4c0sIqfW7hLLUxYzKJkDyvd5qCCuLbX7DTa/lNh
         OzCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381040; x=1796985840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fwu2MOiG9gLc2jw4AzyD4Xb2/eYe2sZcjzrFZOXVefs=;
        b=utLtRcGcylGTqbCULLIlwDzoifc5QrOE4482mv7maXTeanQ5Dn8SC8/I9mtFDkuOeX
         MXwNDGsYJl0Rdm1D7VI83MgvyMsY4fz0gPGNC9U94Pp1cgTTda0cn37PRpdTq9G+Rn/a
         0zK0vTs5Hoqg4uO6qa1ZEFMTYH0Ra1/bcJCIGrKziNbE9IyVl+xUR92ueW+LGpA1Ae+M
         2xt+V+CgQ8YUvj/GU90is2RBAWil8qU0sJye42lPCwtpZMEZ24v1FzCVLO3bwuSmFdQE
         1ztIgzyjgRBmHyZX8NAXo0ZYGg//vDto9YJQSZ0lZMayfXCQFY0vPCA/8EGbkE9s9zkY
         oYIA==
X-Forwarded-Encrypted: i=1; AL+hErH2yLerW6sKLYnA1Hv0RPe0SBZkeJTrQ+A62LDni2u/U1m4zU/UTtOEQEM8Cb0SW/k2SlgKuGnEsst2KA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+fH5hk6khtIjSq/E6k55VMshbFBi3nz8p8Rx+zaI3Es+wpcuEe
	S+PHdlTBIVMbBn5gHJzoFGC3QsMHmhI/r9ZbNKgFk/R5TzstmSw3hdpk
X-Gm-Gg: AZFdTZfGKdJ7hc2xEBDwX617FZ0MTI2dNIIiOB8LOR89eBK6O8Ak3UtpLxoH9kGLqc3
	Xfq+LRZMg9slVOZR+6+x/tx9Xca4Aupdr0m+trLSo17IxMxH4y9CGb0GjYvnz9HwwIA3cg+cwj8
	XEedmUkdTbfB8J3HRj7j/DHzW0gbw83bTK5DwsYtd5nuzGGUPn9gEHgdrocuZ/UJVEgzW+/s0hx
	PCg40j/Fxq40+9azbwCqngLQIJMedOBC+yu7NkTGb1yFSuCjYxxYp5r5P3vjI/Sg9SI/j6bcuyO
	Gbn6RPOYzzWYbN2TzdkuHOtJB4/4fPy3HIEkTv/PlVhEXWxhVedvdtP1VgFdFt45+muJpUKiW8Y
	E1BR6Af+n148icIXCI+N4/N//wT6EV8UTJ4vgdOe8fYj3xZV3Tzw7VReWkghb6mzTDe80ydSj0f
	sZCuKFPKZcxjmHIP6NfUfSBlX2QOaPy7TjRiKPFeoQpbvOm4EGhiW1PaPVy3yeSkC8rjv6j8RqW
	SvJCH+1aB3oNi4EuufwMIt5lD/3SA+WnSiL8s1vUd7kWeKGJHBOPPa7X+UCqj54Dba5UZTj
X-Received: by 2002:a05:6a21:3301:b0:400:9acd:e3eb with SMTP id adf61e73a8af0-41561642613mr1814951637.37.1796381040201;
        Fri, 04 Dec 2026 02:44:00 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:59 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Vasily Khoruzhick <anarsoul@gmail.com>,
	Yangtao Li <tiny.windzz@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	=?UTF-8?q?Juan=20Manuel=20L=C3=B3pez=20Carrillo?= <juanmanuellopezcarrillo@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v7 3/5] thermal/drivers/sun8i: get calibration data from two nvmem cells
Date: Fri,  4 Dec 2026 18:43:04 +0800
Message-ID: <883618c8962e1457a9dbefe500ac9ceefc4cc67b.1796378254.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796378254.git.iuncuim@gmail.com>
References: <cover.1796378254.git.iuncuim@gmail.com>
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

The A523 processor has calibration data in two nvmem cells. To be able to
add support, the ability to add data from two cells into one array must be
added.

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/thermal/sun8i_thermal.c | 81 +++++++++++++++++++++------------
 1 file changed, 53 insertions(+), 28 deletions(-)

diff --git a/drivers/thermal/sun8i_thermal.c b/drivers/thermal/sun8i_thermal.c
index b11aab0ff..72ede1bb2 100644
--- a/drivers/thermal/sun8i_thermal.c
+++ b/drivers/thermal/sun8i_thermal.c
@@ -300,43 +300,68 @@ static int sun50i_h6_ths_calibrate(struct ths_device *tmdev,
 
 static int sun8i_ths_calibrate(struct ths_device *tmdev)
 {
-	struct nvmem_cell *calcell;
+	struct nvmem_cell *calcell = NULL;
 	struct device *dev = tmdev->dev;
-	u16 *caldata;
-	size_t callen;
+	struct device_node *np = dev_of_node(dev);
+	struct property *prop;
+	const char *cellname;
+	u8 *caldata = NULL;
+	size_t callen = 0;
 	int ret = 0;
 
-	calcell = nvmem_cell_get(dev, "calibration");
-	if (IS_ERR(calcell)) {
-		if (PTR_ERR(calcell) == -EPROBE_DEFER)
-			return -EPROBE_DEFER;
-		/*
-		 * Even if the external calibration data stored in sid is
-		 * not accessible, the THS hardware can still work, although
-		 * the data won't be so accurate.
-		 *
-		 * The default value of calibration register is 0x800 for
-		 * every sensor, and the calibration value is usually 0x7xx
-		 * or 0x8xx, so they won't be away from the default value
-		 * for a lot.
-		 *
-		 * So here we do not return error if the calibration data is
-		 * not available, except the probe needs deferring.
-		 */
-		goto out;
+	of_property_for_each_string(np, "nvmem-cell-names", prop, cellname) {
+		size_t len;
+		u8 *caldatapart;
+
+		calcell = of_nvmem_cell_get(np, cellname);
+		if (IS_ERR(calcell)) {
+			if (PTR_ERR(calcell) == -EPROBE_DEFER)
+				return -EPROBE_DEFER;
+			/*
+			 * Even if the external calibration data stored in sid is
+			 * not accessible, the THS hardware can still work, although
+			 * the data won't be so accurate.
+			 *
+			 * The default value of calibration register is 0x800 for
+			 * every sensor, and the calibration value is usually 0x7xx
+			 * or 0x8xx, so they won't be away from the default value
+			 * for a lot.
+			 *
+			 * So here we do not return error if the calibration data is
+			 * not available, except the probe needs deferring.
+			 */
+			goto out;
+		}
+
+		caldatapart = nvmem_cell_read(calcell, &len);
+		nvmem_cell_put(calcell);
+		calcell = NULL;
+		if (IS_ERR(caldatapart)) {
+			ret = PTR_ERR(caldatapart);
+			goto out;
+		}
+
+		caldata = devm_krealloc(dev, caldata, callen + len, GFP_KERNEL);
+		if (!caldata) {
+			kfree(caldatapart);
+			ret = -ENOMEM;
+			goto out;
+		}
+
+		memcpy(caldata + callen, caldatapart, len);
+		callen += len;
+		kfree(caldatapart);
 	}
 
-	caldata = nvmem_cell_read(calcell, &callen);
-	if (IS_ERR(caldata)) {
-		ret = PTR_ERR(caldata);
+	if (!caldata)
 		goto out;
-	}
 
-	tmdev->chip->calibrate(tmdev, caldata, callen);
+	tmdev->chip->calibrate(tmdev, (u16 *)caldata, callen);
 
-	kfree(caldata);
+	devm_kfree(dev, caldata);
+	caldata = NULL;
 out:
-	if (!IS_ERR(calcell))
+	if (!IS_ERR_OR_NULL(calcell))
 		nvmem_cell_put(calcell);
 	return ret;
 }
-- 
2.56.1

