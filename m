Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237756;
	b=F+M+l0vHss/JHcJK+ANFJBc4Sx6g7kWF/+mcgJ4mxUqH5IHwXC6wMQm46sUKDOHkjYte
	 s8lERhIHALGaeKLPr1/haoda2vdo4Lw31R0BHBSncS1E3lwfd4zTNPHND4b3A/M3qMyRh
	 Xl7+zH9Lkv0snOXP0DHmyl5UoCxuvRRwjYrVAdi1RvzMOKqy162uAyZO9jC+b03YpQt9p
	 llab04CnAgDFMcxTPk/RCJ7W9FTMgsS2N6j7n2kAAlQW1f32mCOUrFLep4tyCSaBpq43E
	 A+24T5Vm2bzFp7WBOtZuSEYWdm8GmU0Evco0/zse85HLKKXVeo3U3Y9MkFqALd8XzMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iFeoUad31QS5HbBiepBKow0dk+HHmZUPXFIixV2ovrM=;
	b=CrAtRXwh7hI1ETQWETDqt7Iii/DCBgeBxClCSL8DOcQnjfczOnWzU1dOs/Oy9mjqcVx7
	 6EFbpNc0sXGG8fUXs0eff3T5cxuHkIVlTQ+77koluP/jPUOSm+Uq6rKox9Ktq62b9K0Fr
	 7tMCvfTTnZ9O2YiEaaIQAQ1P1QmN3nL9iTbB2K0rn3uFGfhRDIEFbesgFutqfGBrZcyJq
	 0FvhgRv34LacQZCu96GkDGqm2nErPK1wG+Bb1O1ODbkqSFmgPObsaV5msL/nirldcujir
	 ApeImhwhywLdYwNh41ipXjudPngchbnaVHGBhZ0TBGlM2czCOCmpVXYhbuC/4ltGGIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xc61xjQM;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABE460A2616
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ABE460A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xc61xjQM
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6df5e315bd1so2800037eaf.2
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237755; x=1797842555; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFeoUad31QS5HbBiepBKow0dk+HHmZUPXFIixV2ovrM=;
        b=Xc61xjQMTYF7cD1jTchguF6v1t5Q0vgdtZ5fhFqs7b4sUCGb0jd8GIo8Zsa9E/DqO2
         rnuQhso2Ex5HVW/XPxAiuTM0HEXlbpUG254z2RMHLmp/h2bY+fNDIejn63rNlGAQkwi+
         Z8t0O6D0zxSgSPgJEFwe9CYcJY0HdWDJ/NY9EdBCAJYXs8JOZOxyl2HuFmAMqQuuY6r5
         NIvamVNGXdIEeCQQWB2X9ZJkhK+0+HO2tmK757IH8pdso0PbUzFC0PW0yhP7e70oGiLX
         v+LddKbjpbbPS+kgWAPLXpe1+dO2UapEGQn92/zlVIApTicIj9Z3CHmNQhx6mzNtnxgu
         yWCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237755; x=1797842555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFeoUad31QS5HbBiepBKow0dk+HHmZUPXFIixV2ovrM=;
        b=1ppqg+SxiIg+tq2ZO0oSbQPzHuqy/NPFpDUDHq9axYeSPqIZlOKI5UGCQbhWW+5/7s
         l173DhMwtU8bGQfdOo9/QpAp8QrQIr2C18TpYjxyZ7ckUzzY6u0R0YBMyzO4ml+yFpzf
         AfaPi7n8k0rNChWFKrjUeTW0SKy0W8Jjwpox4ygWpzE6nfuRBQePcYm0sh7RwAPzc0Mc
         IimS7aF3ii4rnYS3eOGzVpY7hTsJAx4IpA7xOx+jfau1wZ/SxcXaPYpgIeTbZZS+vkmF
         YLo0O7qrl0ZNUKe8mncWCJhzFeoaRT5Q9E8IiwXV5q7zCawmUTxgKxvF272dhYQB9Knq
         kupw==
X-Forwarded-Encrypted: i=1; AL+hErFMPkgXtaR1BtjRnfJf+teLYH55/qClYbThrKBHBiXjLGQ7GY6UaJYDa4XlC24m8eM/UJ+uJzc8+7Njvw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+27RZ3rTmFTZRATFV1pZHbm5TFUAbzi2a+ccHDFl4fUOxUFGLv
	kVgJEpMFm0C+bV463V4GsfyRw1yNX1CXAYqwfn3X4bBZNdu5/hTazaKa
X-Gm-Gg: AZFdTZcl8Rg1yNNYvY+x7TvGlJxAW44v37tsXO2m9/gMjK/fUwnlrCKE5q5StZGIcOJ
	GC9+WPEM2u0SldfNo4j3dVlpxJMmYrJPASRgpP5vs8p1j/RZrEgLwvLMH3bI985Ofe3UgtC/HOv
	vsCHdD0+oupHBv9slfoF7RUit5qyoz8yZ9F2Lz4kcYECRlYQUXQQLYtFj1wTp0EmBm/vq5Apbb0
	aULIiz6grWOf5cYFJsAbVMHipNU5cblOUP4tHCUimYL4CmiKZZ3ojN7e88FPUKNurtSSeLH5euz
	zeiwRr4LgECVSHwpON6IPiBm+9bUv4gmRhJfafu0EmZTyBD7b7rkhBiL3+cQrku45sEwqUs5f+L
	NtuwEQyvDx6JTK6Ft2DSgZSBIDjnwjGgI8HcsB4jgxJ/huzL6l4zQTLMAKn9enY+s6xaRBRWxwr
	P3ZdCjCjeaXx7+cflwi0dt90WoA8E/HSHjckV6PT8G0zobN/df1e/GJLzAs9WLedkget+rMSnBx
	+MpjCYiogKhsFAQqrvIaH6OOeP/01QHXzQv8pN/Y8ocC/wBtrdnKYi9QUY6WwW7Cwq9cYarH33i
	mSP+ztXHDVv7Wzde6nQcUYfGbQk3OUcyrF10fHP8B7SLIHTZje76I8nNyuNjM4Y9oxi0ZUQEsUt
	/0X2CxPlXwRoYuc9iJ9NOSk4XxGVsbDCIDPIiePii93DNPgACOduGBrKAgjQqs8sQvXoZt/l02M
	8QCG2OqjkJ3LpkoGfzvnn7ZMusMhmjXyrcm3Q6wlh6oxzruofAPb4DfXSv9yLUdZJiM64FA3dHX
	7+L
X-Received: by 2002:a4a:d1cf:0:b0:71c:6017:a019 with SMTP id 006d021491bc7-71c6017a0cbmr4892539eaf.82.1797237755286;
        Mon, 14 Dec 2026 00:42:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:24 -0700
Subject: [PATCH v13 09/12] serial: 8250_dw: configure the Allwinner H616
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-9-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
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
 drivers/tty/serial/8250/8250_dw.c | 48 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 8ff10063c7ca..43d056349528 100644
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
@@ -63,6 +64,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -133,6 +135,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
 	struct uart_8250_port *up = up_to_u8250p(p);
+	unsigned int tx_count = p->fifosize;
 	int retries;
 	u32 lsr;
 
@@ -150,6 +153,9 @@ static int dw8250_idle_enter(struct uart_port *p)
 		serial8250_rx_dma_flush(up);
 		if (serial8250_tx_dma_running(up))
 			serial8250_tx_dma_pause(up);
+	} else if (up->tx_loadsz) {
+		/* PIO refills an empty FIFO with at most one TX batch. */
+		tx_count = up->tx_loadsz;
 	}
 
 	/*
@@ -158,7 +164,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	 *
 	 * FIXME: frame_time delay is too long with very low baudrates.
 	 */
-	serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
+	serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 	ndelay(p->frame_time);
 
 	serial_port_out(p, UART_MCR, up->mcr | UART_MCR_LOOP);
@@ -657,6 +663,38 @@ static int dw8250_setup(struct uart_port *p)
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
@@ -882,6 +920,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -933,6 +978,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

