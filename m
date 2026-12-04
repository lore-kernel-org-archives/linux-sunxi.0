Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381029;
	b=ra4QohJKIvbLBQHD5BoOtnT+H/qusQyA/dKEXgV8vbq+k6BDZMSmVSb00sTLXZHUoGvH
	 3meKf2+ZyWfo5CN5YKVEB+9PQDhO9t0D6R44N224BUm1q7Iv4W3gIeJYJiZAz2Gv0RiYH
	 vtyo0BNxdGQ4NjBRhh+bsCLvHmMjLDXHSjIMDzAqNKjta+55i+xPOazRpp/mCvSFDgxFV
	 jWIjhR6/tV4QNcAvwbkyEOHQb7h7uxvdE97ItvxDRuqKpiFALbIHuIr6x6LFjiEn95015
	 t0fYDkT7aj8HvYJ6STskwWzfwBMWeAUdA2jyi3twfa2z4Upf7/rv4tagn6c5AyFoWSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
	b=In4dRF0EZWQuT401NrlDJIaLXWyYwXqE35YJ7d1nGzmzc+L3h2jw3jav+lj8Q5Qi2K4o
	 i3IrUOSkYfAOc5ZpksqDfOxofaF9W5HNj6T+HxDMJttxumpkEM2hYiIvVJJl2+a5hkJh6
	 r636/6QQqPEMUGT8SZKUsX9SX9urea6oXJhhS1J/mhlKa1tvkRjkzNjfGWsk3DrMh8RCi
	 Uj2hJb/nvTBwfPjrnjTwIfckWOI/AkHZnFbXpTBEBRytjD1FAuFlpj6iZllGqhK6zsTGF
	 FlcZlyISnlUTj+nR2MSQnA9jKROzwSO2pWYwuyTes+80tAtMnx7Sy4hQ2Dq+j5ynh0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0JxQKNFE;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D808F606A333
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D808F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0JxQKNFE
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so409991a12.1
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381028; x=1796985828; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
        b=0JxQKNFEQE3teecjyIGQRXrBIpWFRnTrkRnwZ37ja9JlqC9TpBiQ+0jxiTtEvEcRL3
         w0shA7U/E5UQUHjnCjUXsHDTjkWxA324TF1F/LgDh9KB/o+VTg4OxOXNKtjpa2BVN9zK
         OzZh2mdt/xvJDSlVNosEwYv/UaKEN3EA2hnt3GRGv0zrK9kRCCaYJdy5hR3NoTnMfHNw
         oU6LaMWDuVtwUzBOxVBWhX4aWSnEzVOCTPRz6V2Iek6wk8aR7/DpaG9IHUvk8qt3DGgk
         KS65SG4Hf+TRmd/dnvAyeR5M5lxZJN2nA3wZEAs7FIJAwTBt/wBibIJaUqPyH9hU3l+0
         fy/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381028; x=1796985828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
        b=vFB08Ey0nFE4ftfvCHttT9TSdVNZdymXWnhyMmJXglHlljCTWSq3tdaaEyC02OCZKy
         J93ypSMebYxEXiPge4J0ya8qgQ9FMjtjD32ApFhJVKW31O4eoVRnjnJShix3ERT4dl4+
         0NZTGegcf9O3+2ueGijZfAn4JAs5j6CmybYbmrNkvi857dkBuc6+ZZlV9qz1UDFb9nia
         5gZed09gBLyJELwL3/FnVdGeAU65CVIQR35em/y3Wt8MCOsXYarZocswxoSHgN7d6Skg
         d8anHauxCdft2KZd2p8ZKSx/gJDnP8EICm1TPvZa05AAarceK3mnt8qssfTbGqnDuov5
         xQ3g==
X-Forwarded-Encrypted: i=1; AL+hErGswcbBkBPqZX/JGjGJlL/XJX53LRCPE5arvG3TAn4t5WMi1CdvbmGkkbpgqfoe6VshMojVo+vyi7Kheg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/GaJ6Zap5gadWEmQPhDIm9wR75jQc8uO3OfySnL8YZ+VPyJRCW
	ohjE/7FoCHF86RPFmg9Zh5+9HUlEAgcEJ7cO1KMsFo2tnKUwAX46oGkP
X-Gm-Gg: AZFdTZcRrly8QVB/y7R1RVDPgl5z7rX/jnzXKNlfMJtDPZgYLBrq7JoMoHKY0Gb3O3n
	8d5F990uZwU6ALkJdul5DctpFFzkl4Bwt1CKhI6j0u77WlVSQ9msf+F5CavU5nk4l+3EGr6UTV/
	QPaumXYhDaJz6JcwzxXpBjulYO+Wx6ZkobMf9zRFeGYbj/Hqc7zpNs06AS/6q8ou/yK1X5Y5ygs
	GiZwEDGcpYMbNLi7OFVNbc4bSn6A+M3Ap0W6/h7GnGNMHghepNNpAt2LwiFRn26+LPiE2lmi2NZ
	s5cpiKVy6AHKym+OguL2yki2U/g/gD7elZbMNnDE5QITQRpkkar1geMdBbiag28XRvCCiJrefgK
	TQ+7VgpKixWV2Gw9PX2voZKvxwTpgR/jzyaW4buCs1gXcSbYwEoQ7qMbNMezhwe6r2CmfW02ZGp
	zeuF53t3p09o0mj/xAM6z5q0jQ2tolKUy8+Wyp5hrbw2yAKXzN1vEBBmhrXXuowNtSzOuzMK7E9
	yLpYlfwRaRf3Eg9I6XWkVMSuuSq0ibnQbK62WPo2o4Z5pfFwIRy8p61Qp5vkH2ZCkATaf82
X-Received: by 2002:a05:6a20:9f47:b0:3fa:c1f3:5406 with SMTP id adf61e73a8af0-4156124503bmr1702094637.12.1796381028029;
        Fri, 04 Dec 2026 02:43:48 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:47 -0800 (PST)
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
Subject: [PATCH v7 2/5] thermal/drivers/sun8i: replace devm_reset_control_get to devm_reset_control_get_shared_deasserted
Date: Fri,  4 Dec 2026 18:43:03 +0800
Message-ID: <6316a1dcfe32a07fc7e1ef982f65af69d1742dc0.1796378254.git.iuncuim@gmail.com>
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

The A523 processor has two temperature controllers, but they share a
common reset line. Make it shared with the shared variant of
devm_reset_control_get(), and also simplify the driver by switching to
devm_reset_control_get_shared_deasserted().

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
---
 drivers/thermal/sun8i_thermal.c | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/drivers/thermal/sun8i_thermal.c b/drivers/thermal/sun8i_thermal.c
index b3f551e02..b11aab0ff 100644
--- a/drivers/thermal/sun8i_thermal.c
+++ b/drivers/thermal/sun8i_thermal.c
@@ -341,11 +341,6 @@ static int sun8i_ths_calibrate(struct ths_device *tmdev)
 	return ret;
 }
 
-static void sun8i_ths_reset_control_assert(void *data)
-{
-	reset_control_assert(data);
-}
-
 static struct regmap *sun8i_ths_get_sram_regmap(struct device_node *node)
 {
 	struct platform_device *sram_pdev;
@@ -388,19 +383,10 @@ static int sun8i_ths_resource_init(struct ths_device *tmdev)
 		return PTR_ERR(tmdev->regmap);
 
 	if (tmdev->chip->has_bus_clk_reset) {
-		tmdev->reset = devm_reset_control_get(dev, NULL);
+		tmdev->reset = devm_reset_control_get_shared_deasserted(dev, NULL);
 		if (IS_ERR(tmdev->reset))
 			return PTR_ERR(tmdev->reset);
 
-		ret = reset_control_deassert(tmdev->reset);
-		if (ret)
-			return ret;
-
-		ret = devm_add_action_or_reset(dev, sun8i_ths_reset_control_assert,
-					       tmdev->reset);
-		if (ret)
-			return ret;
-
 		tmdev->bus_clk = devm_clk_get_enabled(&pdev->dev, "bus");
 		if (IS_ERR(tmdev->bus_clk))
 			return PTR_ERR(tmdev->bus_clk);
-- 
2.56.1

