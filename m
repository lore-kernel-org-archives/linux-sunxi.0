Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501699;
	b=sBzmtOY7Ou9iwr0gzTdd+3XQXSpb9wfIk9ky8maza9NBvojrH3TAxL/hgzFlW1oEZqWP
	 u5QC0CBRAjzo0XmDJ6F+HElBPOx6CCZ1jAf/+BxyiJiAsY2VK6FtmDy1BwNUlR6GoSkEX
	 tDYHnaLxGiA+q74LZvNZMRj9CT4PDv3FaXpEvpitNBVoxARPB6J+7hc72jYrAsYWE8VgH
	 yTY42vP07f6OkVG4gfoUODvYLwmONgmIys/uvTlFNjOw+kczzdv++8UlOTfRzAtTjjg2T
	 u4rAR8+nF/HeBC3jWCPNuofW+l6jLRdE9Za6PXtWaUQD7Occ6ZVE0YZ5WroTuxwFEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
	b=FsWhgTdsoUlz1l79ABjO9ldpn3jyurKZr4EZCKwzOExRCDkZ7tx+X5ftfZDvieZwkNOL
	 igKGcq6UymZmVyMVmoeprs1IFMMJh2PfOG8NuhgnFo1xqCeT6WDeJvH9Zo17KJIwWwAv+
	 61y2y9NmY2eutNcg9kWMTBl0S6rvOYIFNauZdw/8aX/d0Zat3w+6UOHsyJq3dsIa+AW3Q
	 jqC0dxZk/Q4mDMEajRkifqojHXZi1bueaWSydve688QWOoLzwfIJbphTgV4dhi3MG/4UP
	 wPCRjrvxax33HfOTWTYDl6nizDpMoqj4N3lnHOl9bBqMi/aHiLhgFofZZ3z2YHzhzZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXD+CLM3;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0B9606A699
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F0B9606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXD+CLM3
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so3400035e9.1
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 02:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501698; x=1798106498; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
        b=wXD+CLM3PLuq6wFAO6dyppw6ynep9z+v8iriUcW6Ln4SqlpYZPJI/uLfQYejnfBwtt
         8rUBm2MZ04+3awQvHCtWlDioyfUCW0QhAxLGbJZdCisPPRUOc/XmvAROZGyHrCg4VIYx
         e3uULP2jLhGhuy8MvXpbhZJhKQ0f4KHSpFjKZZPR032SbIhXGXH6sl+YbKl1GhH30I5p
         kkkLlTVpkM0RZC6bZwftV0TrSvsWi409NP5LH77VWdCYX+zqITI/W7LmPHHPRqDPIKG/
         XBo+xEuD2k5WQwb8OnVFhxkbdlEEO9OmHAWC+WpHiEuwPdBuwWZL5qKUFDVTeE6PFC0R
         5DSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501698; x=1798106498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
        b=2b4GymGKS++9SXB9ww3jljfq+v818E9KIaauVboXRFUJjnIY1tdcKaEvW4xXSWr0p4
         A6G1msvpsp57839xku5puU7fDub7oEIj974IjTvEcaEg4Dl7LMRCVKdhvGAIStAJnI6F
         i6CKYAcfDJ7MmTUk/KFxXAdsY4v57tfw5W1RFRKlAdDt/WBRROWoMRQQYXKXCUodDHKM
         2IxMwvQhJ78kJRiiCsvX949PoiVoch56dZe+n2NDwBZuhZqIDe3wfvfBTCRA/f8V2I9I
         UxayoP870Vl8FmHe9unA7HOfG0GmOgpWp8pHYDb6Eq1rMv01RgtDjm+Tajr32Jo/jpJ6
         kKJg==
X-Forwarded-Encrypted: i=1; AL+hErEGJW6rk9B+VwTrJU3rJ5ozrbkJP49dDTweB08DN1uhsf1VKpLvJrTlu83mOPB8IVTTvFcofVoDrsmK5Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEIhF0OiT4EYK0ciNuYg7IPul/BQaNOJJ41gNKYE3pclOj11Zdr
	cXav14j6kdjSLtXrKI762dr6DW/+QfJGqWE4Ep8UdyjBQtPKYt5TdZ1S
X-Gm-Gg: AZFdTZcjlzwJ5pQakKaJ45ZDx550wd1vl8ywH4Sw3edH8z9jgTEDhI5kJ8rYvblMisi
	kI6XtckTCcRluan9dZIdJgAso2Bb1XMxwyDGASx1/IBA5ZjRDSDSaSWLq1zHp91xROuW1/boSPM
	usqpKA24bOVC+46oM5/PwWV/r9TEZS+NPYq4y/3hYVAlfcgI9vCU/bs0xSGOCpl1BzmTm33Y5YT
	7i4T1/RQeseZ4dJo+Kr2LsMlB6KFA3KJtxYDc/PGq85lzVoNmpIj2WyYs7TUGEIz/5oxntP5E2W
	UKRLAwR5ZlxFV3NUxV58FZElPq/IUFNrA2Uumq4Xf+R/Z/pf9abQuAqAzi/Pbgx0kWMt3YfRs8F
	Tl/6zKHOiMHJosIg9kmBoxl39K6jTs08R0CUwOBEQyxYP43esLv2XX+34do5SWASul5xb4XIlEi
	RN8UKEkgowSFKnrbl3FbvF5ICRIWQulkcAf43iFPEUHXaZu69EjW7685KpJ2z9N5eLE1BX2GRhq
	3vK3fevuoPMarUar1eOGxC8HoGOC1DrwkWhUiziQIyBk73fYqXxO/ibQN+EM5l2ONyBY/OMhsev
	UJaSLx5yor6YEj9dE4Hu7wO24DmkNkiAL7oCCH3XKlIJAUPGb20XzABSQHi38ios0x5UbwFf
X-Received: by 2002:a05:600c:4e13:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bda1a5d669mr6088465e9.21.1797501697625;
        Thu, 17 Dec 2026 02:01:37 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:37 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/3] serial: 8250_dw: add the Allwinner D1 UART
Date: Thu, 17 Dec 2026 11:01:29 +0100
Message-ID: <20261217100130.2445917-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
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

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register: it reads 0. The port type is then not fixed, so
autoconfig() runs and detects a 16550A with a 16 byte FIFO.

Like on the A523, each UART reports its FIFO depth in bits 31:8 of the
FIFO Clock Control register at 0xf0. On a T113-S3 it reads 64 on UART0
and 256 on UART1 to UART5. This matches the T113-S3 manual, and the
TX FIFO level reached when filling the FIFO in loopback mode.

Use the A523 setup for the D1 compatible. The ports get their real
FIFO depth and the RX trigger thresholds that go with it. Like on the
H616 and A523, they stay in PIO: v1 turned on DMA, which hits open
issues in the sun6i DMA driver.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 1c953b7520aa0..61661dc3f4e86 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -1102,6 +1102,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_a523_data },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
-- 
2.53.0

