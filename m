Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533931;
	b=FYJveW+lidIHz9RX3c2aG5URRcQ0xejKOo/r6lYLHG4gRfJ8Zal630/hQP+V50W/Hbu0
	 wa8OVZ2PArNtOtL196zQ9JnqVyHml+cTM12i8pL7DyuT1UP7WYAMSGsnUEciy/TvFT9tp
	 YAs6l8To/5gze6MNTo6YEPtUVM2tWKsk3hdzgDHLCDTF1ZBu3zRngMxVb26uOwEq6qJl0
	 TRDVJ2I/9+Lr9FUSwD3sX/qjrXv2dBPTPwEGYIcMJirLwTQnAMsPLWB8ujjM6VgcvWfZ2
	 6qcILk+Zpl4V9xfkpUx5MgdtACIytcXFzJeMk0pi9Vmg28etlmAfpOfiPqEIEqeusUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kKHPvVfUja8xTJcNzJUlSiY+UIlIbxkqThjQBLGJ5hg=;
	b=R4xLu+drduE/ubTMPPZv3D5dX1KVbGiYGwkDwWoqcEcbXidHjuwmspI6fYOzpv6lIzvD
	 AMKCws79HocuaQg3J7SfBp41su/BsXGN8rYxv+L2aErWP6YZh2laAbFpQQNVFLHQ7iTiv
	 u8QeTT1Uh2nlBamdDr4A7j+VAVfTZ5wzMgY8VN8SHCU6W+uMQ6bkMIcm0M/kbui0bKZLz
	 /TzKCEOW6ycoVAUIWr5pltovD9S0BGWfbPgN63TwEKGX9pxNxLeowEreh5/c3D3SMC124
	 EmD0YVVjf8bc7TcLA+HEGKwajHksvunvenUDsEbWV4WJCP8HjVaUuC9kf1GB35ivmBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=derG4X+6;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2491760A263D
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2491760A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=derG4X+6
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6b1afdf5196so501910eaf.2
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533930; x=1798138730; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kKHPvVfUja8xTJcNzJUlSiY+UIlIbxkqThjQBLGJ5hg=;
        b=derG4X+6EJ6JFX9WN3l30l1YLil48+4ty6aohN1Q1T0gUFkIxg3QPD24TvKAuylGyf
         HRmsttrPuR/eslc/bD3bZcdTIoxTwlaX+KcW0l3g1rOUh04b3dlS5G4Fwqipt0poPaRJ
         9OO6vF073AtEJMyiZFM46O/FtqyOjYGJmh0PiDAZ7oh1GRdKu3X02+1UtqEniaVz3Hxb
         97M5QRYqo5CjKI7P0a+oPIgUF1VN9OvnRqUSPaLEYCUhnR9veiMqKrclP6o2/UtI38SD
         Dv1ehq5JNsLfjoW2uj4c6XKRn4Gvz7xbeQ4AlnKir//88BsAE1ZSki8ZEu9eQbsIqIXH
         J6bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533930; x=1798138730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kKHPvVfUja8xTJcNzJUlSiY+UIlIbxkqThjQBLGJ5hg=;
        b=lDXKk2vuibB/9ucYrRBXA8zMFH/1aY+C6WU3gTsQ9Rdo5ynjbDJq0uXEIekJC2wJLS
         3MaPaMaNT/R5Dci5x3nWeDiQZBQ5M7P1bszZbwUA3mXjPIValIsXoH04MVgXk2rxc5Zo
         Hjw9nervIQ7wC944CBBBZ4GKx7Ybs1IgZNeNvjh/6ilwtq/IZiS5Nmc3KopRiGijIo4M
         yT/wtJ0lo8xA/O1MHqzFpsYy35f51swU6k9J8UEjzpqgl8HF5SOCJ/bmWE8VJL83clyy
         NouIk7R6h0xfo9PkKwno9/9b35iop4RVJuyLzoGBAYVA6qMVsK1PSoj4c/OGsUMnTwxN
         VwBg==
X-Forwarded-Encrypted: i=1; AL+hErHmEXRbQxfwZtr6Lwjn3a8I8XoDSeoT9bARq+/Oi7SD7CJ5bOApzi6No9i8swwgoufCuJstm1d6GYLZBA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFDWvbVHo2yvjO23Yg9JVI0mlJEQ05n7KjS8J0ktWnsKKsEXKsB
	tg/7BpQHmW7p3/Cc6W2Y4Z0u3Mf6Cbjun+cUUat4Mm002wEhOhPl8yqa
X-Gm-Gg: AZFdTZcbe4KqxHA8Mw2lkkNQnKFz6og9DqpXFiMpeswVr83FPM+udQBa45oqyhLOA1A
	136yGCFa/WshkMn8Dn3rBg5dgsAQLzDbq2Es6aND6Z9xHEhtWmk1QiUOJDWktfPZpWqaFMuyoZB
	arrJpuHy6/O5Yo7Hrw8+5xleZvd/RyyxTH202W7RNKgUTAEoQb8EfSmv32zKd7LKrCCxSzhRril
	94Z3/76ot0f1lOCsaxAritOnWdzX6BMLwvsg5DRx5ORk4cn+Vmi82CsPbrqNPiNN9T2j75XN/Rl
	uPI2gEO5CED1qeo7gm0Wd1fQ6G+ZJlJ6VlohGD6skNdNNAoen+DB7emn5d8VeyT9rslgMAht3kB
	sUw3CCWnRCAzTGIRXbvkgtLHUk/XF8N3Xg3KxbVjbekP9hEkV7Qr7gfwCmCvejWgHZf6ZsEJU3G
	ofzjYYwsCG0BzTQRYwxoeo2nNOMMw+27hbdxATFKFzgY99/YAV3MkbTzjviImXdGkgmF+0toK7g
	hh/59dkRS6Wx/pUpQ5v8j+Z0VOJpwx9MuboHkHXs+oQbwXtuXwBpljdTOu0ewsnQ6vWFdbf2ta2
	nMHOSeN2H8jJmyl0xlbD32y91OxCue7TFz2iulDE2omAp/LVO4cVPNdtlXwK0DoJj4Wl7uiuk/C
	EwFo+AkIKK4OvHY1q67Qb/12ZT7AN10sUPRuFA+40bE3vrTTsZJ/CKiArdBC+/eBAkQfKjcyZen
	aMcxqydBiARWVuDxjdJH7bD8gKUrdMY24OJ6XkZBC9ZIF2IyqdxP53gMcghs7ib8rWde+p3o5N3
	AI=
X-Received: by 2002:a05:6820:6ac1:b0:71b:50a:711e with SMTP id 006d021491bc7-725d510cd71mr2094726eaf.44.1797533930032;
        Thu, 17 Dec 2026 10:58:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:40 -0700
Subject: [PATCH v15 09/12] serial: 8250_dw: discover Allwinner A523 FIFO
 depths through FCC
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-9-61903c94db4a@gmail.com>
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

The A523 UART integration, also used by A527 and T527, has 64-byte FIFOs
on UART0 and 128-byte FIFOs on UART1 through UART7. Each controller reports
its TX/RX FIFO depth in bits 31:8 of the FIFO Clock Control register at
offset 0xf0. The field holds a byte count, not a logarithmic encoding.

Read this field in the sunxi setup callback when platform data does not
provide a fixed FIFO size. A fixed size takes precedence, so H616 retains
its 256-byte configuration without accessing FCC. The probe has already
enabled the clocks and deasserted reset before invoking the callback.
Leave the FIFO clock-control bits untouched.

Use the shared DesignWare trigger setup to validate the depth and build
the FIFO-relative threshold table. Invalid depths fail probe before
registration instead of producing zero or truncated thresholds. As on
H616, limit PIO transmit batches to 16 bytes when BUSY handling requires
draining TX with interrupts disabled.

Select this setup for the A523 compatible. Like H616, this integration
has Allwinner-specific debug-divisor and RS485 registers overlapping the
generic DesignWare feature probes. Use the common sunxi PIO setup,
BUSY-safe integer divisor programming and software RS485 handling. Keep
the APB clock gate enabled during termios updates with SKIP_SET_RATE.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 3f57f582e6b3..b29a78fe7cc3 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -47,6 +47,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Ambarella IER: receive timeout interrupt enable */
 #define AMBARELLA_UART_IER_ETOI		BIT(5)
 
@@ -71,6 +75,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u8 ier_mask;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -705,7 +710,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
 	p->type = PORT_16550A;
 	p->flags |= UPF_FIXED_TYPE;
-	p->fifosize = data->pdata->fifo_size;
+
+	/* Apply given FIFO size or try to autodetect it */
+	if (data->pdata->fifo_size) {
+		p->fifosize = data->pdata->fifo_size;
+	} else {
+		u32 fcc = dw8250_readl_ext(p, SUNXI_UART_FCC);
+
+		p->fifosize = FIELD_GET(SUNXI_UART_FCC_FIFO_DEPTH, fcc);
+	}
 
 	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
 
@@ -961,6 +974,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
 	.setup = dw8250_sunxi_setup,
 };
 
+static const struct dw8250_platform_data dw8250_sunxi_fcc_data = {
+	.usr_reg = DW_UART_USR,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -1026,6 +1045,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

