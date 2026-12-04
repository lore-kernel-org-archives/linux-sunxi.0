Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380161;
	b=NQQOKMNGxFrpGfOwtYrHIlbTlBny8436brRXmnF3XfHYGHItCADGMOszJy3fedQZ4ngX
	 lbuUeVLmVGELClECRcailb1XHcm98STJEbNFCRTkKlQplUdU0sVyBBS/dJC4gQEQ4n3eq
	 fJau/lQevSWxk2sbecpSJo/GlxWnKKSsdd4M9UmNJKd6RGbbeeuxITgxSF4GEsYam/hCh
	 dS+59t+oGlAiJI2Gv1G1EmYv4bmtxvn9bYRE60YdORP9mDSAa0DhU5jj5+SopJd09TOQ6
	 kk6WgFSehrfAtQLoHH78/61jxhqIOWv+AC4CatPzqVGA87sH7twcYzaexravgULLcIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
	b=VKKWxcBevIdK4pX5Zj8O5YTzeYu4MFJd0uiukHU42grRqtY/L2rt8MIJcGEQI4EV1daw
	 Z0K5XdEA80NFs7L2Iu645xANPmir7HiHwSnn8rGsj4PnWoPparkweI6kByQIlgE6WBzrV
	 dp3p2nnOtB1qU5SdqmKlh/4nsp+GCa0B481jE245CVRTRwpsTZ9rbrK9Jwir+RiIhJxgj
	 5CLPcWMl+JEYFfbTMW8TIjGHy9F2rpCWAZlZ3yMUVLSQRMLhKx9tEnk++0q/DyCWdbw1b
	 FGked07RgoZQABNfOOlpAIT2yAyZ9HvM4wfD6sCn/RG4tlo4kCaPIUsntkm5aoRv9Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnxxB3Pw;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C0B60A2626
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C0B60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnxxB3Pw
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8253bc5a613so578162a34.0
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380160; x=1796984960; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
        b=qnxxB3PwwKLeMfXYFAPyDeAyAhCVPaIovzc4noFoCPkNhOlEGabZ9lusB9lqpWFzPa
         3+6Wcb7rBSFkS9WPU2DyxINx1JqGxZkQ6UO4+//GioPGhgYamq0Czura/ltaaFWEm9z9
         9HLT4iJ1nVWNtOhr1CLHsupbZRD83Q5tRLqkzzErBBHbEBPDKtWvyJemhrBraoQNbVBt
         JUlpJPJOSEtU1zZYfzfgBWdAycvHP6ICek8WRGRmhMQaNj3TXe3rsMBrgRh9LFAHZS2M
         3R4GceqgkE03YGP1L+jdD1ARLkHkPffWJK62jwG9wZXkAcMCtGVIyk078pslVLnaHFzL
         LkKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380160; x=1796984960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
        b=gkd69dSATvrmL/PjkAbLw/upQS65hgy5F3QNJhFJWJOuOyLhoc2XC7YkFwO3bMqC1J
         6m6wcxpkELEdzMsWDElhSa270maEP2wlCqLDEVEOxxfbpqkQ67gRbR/hRDcJC4vk5XFv
         VnbOjgYZCKuNEvUyn7ELw9yAvvIxPedb1tBW/tCORitWWIWS5maRF1BtrStedhcMaXAG
         5NPZhs9cp1FcuvkWIQl0GqI0fTZncaHsaeXAz1mXi0uHAdmANtT5N7MfG09QO8SVrpm+
         ANKTTKC/267jQozzSNO6U/dpioXhu6z/Ym5CmZ1K32rU8kFVPTS33933iX5E5Oq39mBx
         wW/w==
X-Forwarded-Encrypted: i=1; AL+hErFBTBbWN4DpFXWSyqQOlO5rSTniK3VAg9Foyv9XxFLN/DIUsfPb4a95JNo+CfIw9KslkuV/CaGWcBrwMA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/joawuyyFcsaaTMIS0Ym3mO4ZbJ0MvtiJAje2u5bqsppt0UK0a
	P0UqqPMNSuf6+GOU7U0nZA3aGuugVK87x3DFc6KZhFdD/FMmxffY398m
X-Gm-Gg: AZFdTZf/CaIVIR4hjWSCHKpJPfvixaoEh9a3lHvD4aCOsHLxzfd+tQHjeffBzTE6ysB
	JLQR5xsSo/mL/riqphAUfTPhCoeAXzkHBagjFgWoQSap7kwEos6ND68buIbNWje73wBlq7Cf11J
	GOQ4sYu2/Uya4QuVIuM9KG6rjirBQ64rTbCb/dTodo/l68qlTYPgleakP6QDVmBIywMP2W+SFBS
	9XSZqfTLQHACIRwHgIUpENwjRgApl1DBHj7fev9oR6rl2TjNcfJ/zwMPnv5O4cceP2/hWtEEL/o
	onTDC+ETsrtKKRUGNCHNYBNRPMhgCOMvD5kxSWaZX82eDDTHVCtX/vEteiK8b4if6xx4t8gQnNk
	wEi9HlRAoalM59J9t2CH5a6nJUWCCqxtQgxGHWLrlIdn5HibNGzCWurPs8ZyLCnPmlg8Y4/hids
	gw/U619+w5doJ8P9DM3QwkAxxW8bC7zOhYpKpDUu1d+USR2DansjOmoINFoE5ZMoLu3SGj24xd1
	YyQ0jioLZ0scTqWRwpgqWSud5DhvjWVi7o174NdC9l0bDa4hV8i/6+hSxnAngJs8kGgyp4MSYbI
	GgsY17dzfpAQuv/J/Xrm7R2bDByzBQW9Wq+KafrVeoa+xwT3KSQeuHPkqE5cAznCCLtHMfuAFQQ
	7Wzh22KvOa/7bFQR3BVTIe9ek+cVW2hlNec3Pviu8o0a6fBddoq453UofijCIyZ7TsRCrK8qAE5
	b2Xq9SDYqnTNuDqhJABi3CGgY7MA81up+c0O7eq2cknuIusllOIYzFaw==
X-Received: by 2002:a05:6830:91d:b0:862:9ff6:53b6 with SMTP id 46e09a7af769-863f89c973dmr1740624a34.23.1796380160087;
        Fri, 04 Dec 2026 02:29:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:55 -0700
Subject: [PATCH v10 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-10-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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
registration instead of producing zero or truncated thresholds. The 8250
core derives the transmit load from the discovered depth.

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
index 7695755666bc..466fafa0bddb 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -44,6 +44,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -63,6 +67,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -666,7 +671,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -913,6 +926,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
 	.setup = dw8250_sunxi_setup,
 };
 
+static const struct dw8250_platform_data dw8250_a523_data = {
+	.usr_reg = DW_UART_USR,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -965,6 +984,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

