Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894641;
	b=ex61sOdhWpqQqXTsQGUXq3Dl0D2uslkOuriGnIOeXOqeEHDPaTpYzaoh9IoFRKDQjQwR
	 Q6fRQxA5nygyzSzpnSW4iakLbX3iSY/lmWJrqDSU07DHPrD5XGOIsUu2AlDrAAeLjQvtd
	 HXh9aEQMTFARHXGk9LHQ5CAGi/CbDrQ6baA9xznlA46BCt8RxX2QaWVX2MyFjUled3T+m
	 GOglfRnC1KtIiwMqsioadHOa60Gy9laNckbt21k1+x+qE08mlp/eazCmr+0IrnFMz9gOf
	 0Tw7vG+LNPH6xiTXGnZqeUntnbuhBJDjS6jDLKDHblXZTHvXv8cEKEOY8WbBdR3yp3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
	b=h4pu7gcxBOOHV+L4nyiHO36S3tf2ozFnryyvIsAd6znsceMovKRrlLE9tA7S97b4xYFU
	 RJYj6YmBCQsg97cJ29Wn+yW8aN/St9aPCM+HhAhr6kH2VD/4tqvahM+gvD5M8mU0olNOn
	 avXR63dnxVoSfW89PN0v8ASeNqLDF0oDh2mwju6hpaTclv2qvPrwS1oy88ItG5C/PzWaF
	 QaM45pesWXCYBZHxB+eXkH0a9M0wHHinfA1qOgvswXUg4VVSL9CwgUhntr4gZzREPTF1L
	 WGDGcfSJmv0U6B7w/32Ce1DLYUwe5wyhmPgcAGP/XN/tRhwOuhdeKFu1NK8l/F4g/pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcJbQhrT;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6EA606A698
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 09:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6EA606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcJbQhrT
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-70b875f6f13so1916277eaf.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 01:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894640; x=1797499440; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=BcJbQhrT3pZ3Pgpj9SVBWJYjRJyK/lVUaU0eJW160JD9mRQEt7Z71cSOrO5dH/x9YV
         hOaH0CDBaChP56Et45XnaIGstzM6YcoJe94QoLI365sbXonzilHm6cLcBk+dWOryqf5R
         VPNZIsdHMZX6rx+Pl60hrVXh5lf98CN2Bq2fsNUj6YAmVQFJAG/b3rJ2c6KkQ9v8/fhA
         62ZGsHp5supWgJQpnxLHxRWZczsXsndET1jKs1gye5AuIXvIKtmuRxyD5x0unAYgJEFx
         zQvElI2HYTQfCtchPuvs/fZSTg++nhGvGDYwA9v4MpoORzbZjNPoFF2EPCjWO9wxn0c1
         qQ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894640; x=1797499440;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=Rz1qqVWZ9zan9zIrz9ttZl0EcqOhTn6JEGhyapijTwCpyqxJOC+pbwgNj++jqVY1a9
         RMDaIGfvHvfrcXncmIJGNIMN6fNUXiRNT/CKyiJoKexMdTISiS1rNnu9Nh9YkzmVuPvq
         Xx5j4RKeoFiJvgJwD8A5WlLwtEeIuyMPOiNIMeuHtn0HcSzPXdkjp6zOOktei57bi48V
         EFCVqPND5Ckd4eBPeM7TKFexczyTGPRMfhYdoyJtdT4rGpjhHu8B/62NOTuEevFD60Rv
         /tax3X8p3rW1HyBzPk5c8LChc1q8atUoqPoBup+YTvMyslh95x+D57Z/a9LMr1uE7kAG
         dFig==
X-Forwarded-Encrypted: i=1; AL+hErH060q1jMMuclgs9NC0x9fIGYBBlfCvMu0jh8rm/yarepZ2QY/r6yvf99qj0wfiFmds7QTH3abR94ZleQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8izxRC/j4odw4x9f42yuS4HyXLOnxm53e90wUrIseflEXGSm11
	duO+SmDId8YO1ujcllAsWmvILWUd9lcj3YKCEvbGn0UsrPp2pojjyYN7
X-Gm-Gg: AZFdTZfRQqbYgpMW2p+kIncGN86LLj4lma9RtdsAVkzWe1CFY7WRSrY1TsXsoOGyq6V
	f3YUevXOSUVWs/2sAGiKVZ/sIpCuFs1Rwe9V0F0qLbiEqR2F/W0bGeeofz8ab6U+tNbhFKB7O5G
	vo+xGgkBN8J1bQWBLtEaTXFZjAT0F7XV39VGjlsMc4/uIKGs1SSUjciRXNyTRQFg+yRgITY/oF2
	Uv0HjGRs+fXKUVL2Llo2oW/fdmieitzHFCHb2qY4KFj0joNcpcn1KuveZBqaNMdBf3zBYmysMwS
	LaCdAF9mCw7wOeLKVowStcwqf96zDS0R74ZBWNPvbJRyXMkTVRPZUeTLtQLg5hYsX/tPmsYEdhU
	XyO5dC0cy58SXCRbFj3KocQYINZwaqiNmG9EQSDEdsvMb3pl7d7mInwLKhcbloNQWECwyc1JzQQ
	4XtJDBE5zcRsqZXwniFFQUKslnO3+h5qGacTdlkOkJie5SwOAuVb6NlWTizUe92ZIqHNFKq98Ep
	Mtdn4V6RN/L3fLB2olrfc4twhpz4/DsZ5/rxa071FkhAG0VEhq0Dwd/JFbcJuNICLqJyTnCn4BK
	3ShqLx02W7HFZz0y2uWsDF65vGYi72wwQ18YpmaLl5tKg71ZSwmAeB+0R/oLlpohdVa4x6OORsQ
	f+vt25fDNkK7gHXejpt2B+phVbH/AXqftu4DUNCzzUQsjib2hN6b8vSnOWksF67+9F5Fl4dAsKj
	+MRsvEIAN8glXoY+6nAWq9He4kRfSg0rp2plccL8byVMmdW5WYuk8qyQioEmCpkMhg/HoDe+LW7
	/M=
X-Received: by 2002:a05:6820:f02e:b0:715:21d1:b70 with SMTP id 006d021491bc7-71c2954d6eemr4578872eaf.4.1796894640204;
        Thu, 10 Dec 2026 01:24:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:07 -0700
Subject: [PATCH v11 08/11] serial: 8250_dw: configure the Allwinner H616
 UART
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-8-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
The 8250 core derives the transmit load from that depth. Use the shared
DesignWare receive-trigger setup to describe the 1, 64, 128 and 254-byte
thresholds, with the normal half-full FCR setting selecting 128 bytes.

Advertise automatic flow control so CRTSCTS enables MCR.AFCE, matching the
DesignWare termios path for hardware CTS handling.

Select this configuration through the platform setup callback. H616
has debug-divisor and RS485 control registers overlapping the optional
DesignWare feature probes. Use the fixed configuration with BUSY-safe
integer divisor programming and software RS485 handling.

Keep the H616 UART in PIO. The generic DMA setup requests bursts of a
quarter of the FIFO, or 64 transfers on H616; its DMA controller supports
bursts of at most 16 transfers.

Keep the UART clock enabled during termios changes with SKIP_SET_RATE.
Its clock is a gate on the shared APB2 source rather than an independent
baud-rate generator.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 8ff10063c7ca..48f783651581 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -63,6 +63,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -657,6 +658,31 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_sunxi_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	p->type = PORT_16550A;
+	p->flags |= UPF_FIXED_TYPE;
+	p->fifosize = data->pdata->fifo_size;
+
+	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
+
+	ret = dw8250_setup_rxtrig(p);
+	if (ret)
+		return ret;
+
+	/* Use software RS485 with the Allwinner register layout */
+	p->rs485_config = serial8250_em485_config;
+	p->rs485_supported = serial8250_em485_supported;
+	up->rs485_start_tx = serial8250_em485_start_tx;
+	up->rs485_stop_tx = serial8250_em485_stop_tx;
+
+	return 0;
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -882,6 +908,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 	.usr_reg = DW_UART_USR,
 };
 
+static const struct dw8250_platform_data dw8250_h616_data = {
+	.usr_reg = DW_UART_USR,
+	.fifo_size = 256,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -933,6 +966,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

