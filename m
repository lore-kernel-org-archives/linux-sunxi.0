Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391760;
	b=qN/pFY7dLy8NFKQTg0E6qZWRFr2imldZwxe/awunsPTu3rQmj+F6RAZMiNJMuIgD5xu6
	 r21IKywK5fNtvJIGRhVp/N8a++4AyURw4Byw5ZeZdoauc2JPYCosNYdf257Uu1roAOTLD
	 8crEvFHMLRgI8QCpFHF7n7mUVb8KAvlG0p/mbyp9z8zcJEhh6el/AKL/b84DAdhdB6m8V
	 iEyTxxGZGpN5pNerm1e+H76Dp1dds6XvkF9n5UkWZpuda0Ti0QC0pmWuK+RGAeOo4Os3w
	 le5PEgM8GGvktkk0g4va4MAlUQtaFSuy6ruwSiSfPYH+V0WX7PJtsu5hzWW9zqxngTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cIblKHpRnu+uclB91X6rsXzaCC3/tIKuyPRLznjvwGg=;
	b=fmZodzvrOsdYJKjWVjjHBSK6yTbEdS+3n3nS3/OIkBBn/JOwllRBoD96/7hCHoytGtiy
	 IriqP6XgK21DNKyvhYRfwJWCVJKxNsvKs4fKIf5HwbRPs8/Rt4bMd3ornp7G86i9OpxUU
	 dDDx+6CMrxwJNs9Q6MKggVhy3QkVyQuv1vo76fclu9RrfOO2UQfQZm0LZsGsVnUA/HNE7
	 Dndf3l9SL+QGwfyNbXXWe207mkiJkMBcfJaJnzW2b/YFxmeaJU0Hv70kak2wp8pZ1pkxy
	 WaDTLbNonnxw9940bNUvqU3KL+epro0M4YpgFdiSj3Gcy4QH8fK+4R2pOQ2tINS4PSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCJBYFX6;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991C9606A6A9
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991C9606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCJBYFX6
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-844a8bf7e25so858193a34.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391758; x=1797996558; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIblKHpRnu+uclB91X6rsXzaCC3/tIKuyPRLznjvwGg=;
        b=CCJBYFX6+1Ke/s/u/q2AKuBJnCw/cS+EyK3NaLT+kJ+by1BYhQM7DG0j1ZVGxKrDwC
         DlnbWS46AcVton6alI9J7mg8uDeUUspgcy3IBGhtql4feBK9Sb6ZdT7lvK63vVH5Bi/T
         dXP6ZBCQnHThga03geGfVuO7Sq2Ic6R/WUcYWy4hUlhhip/KrhfUfVAQy8L++xM0BgjU
         2RN3YXpXP4ZWJNgRPgVJ2dvbmWXndGt3oerCeIPPj6htryUJRvn7/tD5+oPCvpWUexGL
         OlLhB0zUbNt8EbljrMSs+V5asxKLtjJYWu88DefgahhwddwUIl2kBQpT8H7FIgBiWuXT
         GUJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391758; x=1797996558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIblKHpRnu+uclB91X6rsXzaCC3/tIKuyPRLznjvwGg=;
        b=zwIIUyLE/TNTBxTTC5B4UOThv/Rbh1nXmpcJYORaMLJ/HKHeveKXFaobsTcjPOWyHj
         mJDRqEeRlPd+tRdDx5QVcW5xHQzHN6V7qXogtjlvzArW5e39yT4oqV/KApizVUOU36Jc
         NXMKKfA7A7IQoYrit1v8BjhicxNtFSj2XmaaeWf0QSK1ALyf/e3/7K0vv8Crp3OLxiLM
         FVSuluNX7W8Ay2lHNOW05n9ATVbstD37PJEITm4EGal3XwFKr1WLvhUTFfIxedcNIEfT
         QP4z6IiGzktsIjCGo6HH+IK3gOcRh5fLY+jiu2QrV9+eDAE0Rinhh86orRFUV9Mq+Sgw
         jneA==
X-Forwarded-Encrypted: i=1; AL+hErE2KyMPoQpL+gGgH/qMT5vF92pdWkIdXDfhfzKqOKViearYp5c+D5milQupQvLxpHEJqo62uw6wE3QeEQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEJjCeV4eM5YcEC5+MhASRvN3Fo4eXHnYMjhxSf60IcJqg+Lekm
	dp5Sg4SvGuOgzFaS+ln+HRyxQrOSGTgHOfP6MrCW7L+rBaC7aG6DdI+Y
X-Gm-Gg: AZFdTZedBzvEOYVwrwLbU+Zq/+rjoE3DTGW8ntnulCMvxoUPdyaJYQ0m5j0hOESER03
	ek/a9q3z1uzdtwG9xLLm2Yhh4tXpsASiwYw6PFvjXV1jEq6rzlAt5HaDm+DRulvVM+Q95L7Vv/2
	UssulYzemkxk6uo14OUS1K6Jc0OA1wCtgcsUrQ8s+zwm70/f3L5PYIQU6ANC3n0dy6reZ7m98N7
	Xx/lEQQjZLgEo1Jq/TyxoMuyWhr5LBiEMVwH+S1I33mUpUqGEzyQ+E/9FobTUmuzeYvHbfeBZc9
	YPIVrnGforRg+jZnuhm0DNfl12ESgRkxbHSrjOLu6OkfsJU5rq+kWHMxFMnaY+lmueMFfsAfm13
	jTyRMgMZRqY4UcUSXCtSWGlBbAdePlWMF3cDCdYzL1F7HsHcpLRSmYeYt5INFEY7NVYtAD1pAP0
	GQGAiANrSBGce1UBLh42ZKu7zNJNm88ta0JLppWLXbanLULmDpTQUAAmwpA2T2+oGvCUk+xyMWy
	nRzCgx/5EmJxpMV7808JNkXilsKqVAclig10uuJE8+0eIr+HGq0g6I0D3va1sekHqdGPKgsNSbj
	n+LPPFsJYwyu0U75lSfLwlWKy/xY2olTOJkkdTweypvL119MdZKlgHD8WeKXRqVmde9zQozevbS
	uRbTmQhf4/P+b9+/1flBW032RyeSp6xO1SydCGOewmQzsOlLMENniZASOaX0u/gZHe2t9DXc6dV
	2kx9CjElo5pkeSiFKVWYmMpd48gBrtp+nukexaQuzDY15YH49f6Xsijd02NZBK7uoYvJeppdG65
	H8=
X-Received: by 2002:a05:6830:2546:b0:866:13c6:1fb3 with SMTP id 46e09a7af769-86619707214mr1564323a34.17.1797391758560;
        Tue, 15 Dec 2026 19:29:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:07 -0700
Subject: [PATCH v14 10/13] serial: 8250_dw: configure the Allwinner H616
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-10-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
Use the shared DesignWare receive-trigger setup to describe the 1, 64,
128 and 254-byte thresholds, with the normal half-full FCR setting
selecting 128 bytes.

An immediate termios change can drain TX with interrupts disabled before
clearing the FIFOs to deassert BUSY. A full 256-byte batch takes about
267 ms at 9600 baud with 8N1 framing. Keep the 16550A's 16-byte TX load
when BUSY handling is needed and size the PIO wait for one batch. DMA
can fill the whole FIFO, so retain the full-depth wait for DMA ports.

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
 drivers/tty/serial/8250/8250_dw.c | 49 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index d0106893f177..b5474bcc07de 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -18,6 +18,7 @@
 #include <linux/err.h>
 #include <linux/io.h>
 #include <linux/lockdep.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -70,6 +71,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u8 ier_mask;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -188,7 +190,12 @@ static int dw8250_idle_enter(struct uart_port *p)
 
 	/* Drain any outstanding TX before redirecting it to the receiver. */
 	if (!uart_lsr_tx_empty(serial_lsr_in(up))) {
-		serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
+		unsigned int tx_count = p->fifosize;
+
+		/* PIO refills an empty FIFO with at most one TX batch. */
+		if (!up->dma && up->tx_loadsz)
+			tx_count = up->tx_loadsz;
+		serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 		ndelay(p->frame_time);
 	}
 
@@ -725,6 +732,38 @@ static int dw8250_setup(struct uart_port *p)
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
+		return dev_err_probe(p->dev, ret, "invalid FIFO size %u\n", p->fifosize);
+
+	/*
+	 * dw8250_idle_enter() drains TX with interrupts disabled. Keep the
+	 * 16550A batch size on ports that need the BUSY workaround.
+	 */
+	if (!data->uart_16550_compatible)
+		up->tx_loadsz = min(p->fifosize, 16U);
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
@@ -950,6 +989,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -1014,6 +1060,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

