Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533933;
	b=gJ7EeVwKxKURMBnVZRBnnJhgynI+W2x+LMMyYwP3kjfww9anlekeCVQL+zGWiHaJ9OFM
	 fFZHc3raXpLnKQYjMreJYxXrRhxv1RNPMnFrnd98ChoJN4es0PVhjy2nAsop1/yNGQD5u
	 ux7DuvIR3zFh407fLvhYP3CxLHdDNCLsYR7nmHR8naNkZUBTjEtzMt5DcJq5joMXo2Bro
	 KHIyBB4m32I9RNgNHGUXfwOQKndIpLkOw5SAz7raX3FY852r42pI0Zdx85Z3rcFc9Aq+Z
	 aEtHGdbGFxB3+ydx0cdEnRqK1ndZF/fT+mLc2+PjAS6CTjyIWgYoX6fyO3WXwbc+2Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
	b=MMD0ayS9kS200z5pqWMKa8nZ8a8VKh9KZrO1FmWw8jodMFy/f5/Vwiz3HdUu5H4KQdMB
	 EQT5cDGuV8NUR05vvk3sSaq0G6rKIAAMjTlXJ4y1cezHcMcypGVmyw9QzSAlU3j85xZ0g
	 aclMa1UPGlHfKZEpPCVFbUsMF6T9vxWJ46VMmpPVMSXnDM0Z7ZnLOuMKJNzhNU9SBjULE
	 LfMyUoMS0XtOgPxtyGdM7JRoKfBgmz4ocmPQT09rz11+GCmY7j2TAObHXDiKhjW7Np8Ss
	 LVS3eFYoSlUxeEDvziHjV7E08B0ocVFJco5ecrdntw3NSHWwd4cba7hpxW4OJIpJyHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XAbkUY9v;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BF860A380C
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BF860A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XAbkUY9v
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-6d290b10a35so476943eaf.2
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533932; x=1798138732; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
        b=XAbkUY9v+RjO2yd/KT53lGSz/ncIJkQvJU953DDV7/TJ2CLx8kRI6XAx89n+zNLa7Y
         9rSRqvVZM553MKmNvyVSHUTUe9x6HcK7CsOZCAvnTowWCpUVWsci2U+x9gmD2MtsyMAA
         sSi5WbVTvq7uaBRx+xtVVYmuWKcT3BqIbx61Qb8bqaxJVlknv4fS79IzaICLKfgWD+n/
         o9rqDXOXZh2YAskHv9F1vlC9Y2Gdm5NyuKjmWbrhviiYsH5r1yOzxHPspe0iHiITi8Az
         pRd50tdhFqa7y6Y8lL2yCNI/ygBQwkkeB1ol2NsWWWieZQRKiEvlByhLUUHjzqVFLd/V
         rXGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533932; x=1798138732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
        b=fh2+eusussYrRcmQ8NrCbkTOg3/lvWGdTU9RwWRfqHMBgewtPjYX+GTm0nDiSf8Zlj
         5bcn2gZrBU2J+v3k1InRsxr7wyykr7viH9FfCDgzhobh5EImASLYgix3lO3iEJvbYsgB
         EsCxhX3d8/Ad2nKfJcsqNa6K9Fss6hpufdl3MZVPlFXtPdEgBAlzBTn4yBDaQzteO8IC
         5a/vYB6ZaZdD1+fBiPluAwQQAW2c3+PkrgbEAm/nEU3A1d6xqR7BtfqVdQ83dPe8rXHJ
         mnkv8O2mcVs2EctHKjTa/LjFwAlsY2mcCHyPev1pHCzBijv0iL2CID1YoUQbHlm1my76
         SSSA==
X-Forwarded-Encrypted: i=1; AL+hErGK45ID9E0yGrK+ilPAQE7nzr3kipSTrna7mP5vemy9g2TcgUjdMkehsSZWlaXNEwo5M/VsFKM6Y/7pLg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGi9p8NghKvaCJ19dpgt89IBk49ffIQHNDdlcHyfnu/9RxVlAEj
	Z1tNiq2FjoUuP++Jf0GPWcCIJHnVDK29fzBC4U3Pgf6rm24aab4VBe3d
X-Gm-Gg: AZFdTZfF2HjyaMY780JRIM57b7+NR4z8+6AZp7ssrCTQvS/q6S5tSjvthE1iGuvDeLM
	zKYtpAUcMlck9QGVg/bavay36a7KYU/QPmvElXWEbLcZa3sHzE16ETwO/+cCMR8GGvGfo19bIv3
	gnAsGEBzVj/TVUC3mDSM70z6T3LgrjxUE3fYAJQIOsysOzKvVlyL08siu9fi823Ic9nQ5R8SXpx
	kvMhfR7I/FRmr59qIaAqM80fESxaiWF7rromlmy/Va77kYjEgM+YrdM/z8VSa8AYvlw3P1Ep2vr
	L7znoEDyOO+qIdnJsLN7pqyAt63BzGLx1qRpZ9r4mV4PSUXL//LLKeXK/26DXQxthCGlMdQHUkX
	h6KnoIl6vZ8pRzK4sI70cMG50ZfRAyPNZ0Z1dIOEV4OZ+rXpIGiwlpjBpDMsZYE1cIZ6xNfmJkM
	bPwh51wbsSkPvqswnkEaZ5LaiKRfac9sNWzTmfIYvGfZJAiiB4IiXg2tpMlioyDGjwbKnfm/VIx
	24pWd+1ZnsJwu3dmjohOqC4Pt1hhoH7LWw2H/qk0oskHhSuJ24Hh4KxjKwEoiy/8c4x14E31xsR
	tMaJt9XttW2fLxgfug2kbi3h7kilfgptMU9WZN+z44LREEfZ0a5Niw/vzD/eA2JasK4X8Jcx8d6
	+NxSdEYS5tM+WqX8d9odlRhUMSYMuF5ax/ZAYuKjCaPLuyjGFiTPNcMhhCkP7gwEXFInXbR/kCu
	3e697zmOWnTWPLvO+5jYDgP4wloNamlZJg0siKHvZoi6l8oo1BLWqdeXzxbGyWvXSqPNRd7AiJm
	dY=
X-Received: by 2002:a05:6820:604:b0:71b:845a:3383 with SMTP id 006d021491bc7-725da69cf2amr2013220eaf.52.1797533932199;
        Thu, 17 Dec 2026 10:58:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:42 -0700
Subject: [PATCH v15 11/12] serial: 8250_dw: configure the Allwinner D1
 UARTs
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-11-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The DesignWare component parameter register does not report the FIFO
depth on D1. Generic 16550A probing leaves all six ports configured
for 16-byte FIFOs.

Use the same sunxi match data as A523 to read the depth from the
FIFO Clock Control register of each UART. Angelo Compagnucci confirmed
on T113-S3 that UART0 reports 64 bytes and UART1 through UART5 report
256 bytes. The corresponding receive thresholds are 1, 16, 32 and 62
bytes on UART0 and 1, 64, 128 and 254 bytes on the other ports.

The generic DesignWare RS485 probe writes to offset 0xb4, which is
the debug divisor latch high register on D1. Use the sunxi PIO setup
with BUSY-safe integer divisor programming and software RS485 handling.

Keep the UART clock gate enabled during termios changes with SKIP_SET_RATE.
The per-port gates share the APB1 source, so baud changes use the UART
divisor.

Suggested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index b29a78fe7cc3..ac93e47f152c 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -1044,6 +1044,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },

-- 
2.53.0

