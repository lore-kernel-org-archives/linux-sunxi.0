Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533930;
	b=rt93BxUrsVVmMsP/ZkXjwt45nZ/1E4GUfLvZr23BJkeUzAvZxKlj916UJzEjCWqxuEBE
	 PBcAiVlJJNqa+elVb/cD6QCSqy1NiQcFcouLzfG+5C4nk/VZyhFiNMfBM+hC/8xovTmBh
	 PsMZroCS75z6nn3pQOThDzu/DimPegGFPEULhhAwOaMmahy8TyxlhZx79NHuiFT3z5/j7
	 QslUSS0raC+gv2vZhsjdNfvXhaLC4luw2EwMfNvt7LjooAq0DPeW6AK8maXXZOKCg7nvj
	 D0ggLXNwm1E9XVbBvdmBsPNTayUGgTLssRHjbCpaGH/O+pBqmL1XUkEbwPI2FDEMJrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=EznLC4BIfPlloA4sqZKmjx6IGxkcTPaZHBMKNjmMQZ0=;
	b=TMS69mHzZOx48SkNeda6WkA9Za74gNrUoaLPmEvkLFL0P33XB/2sOmobqlOIJMKJ52ar
	 URORD/0QJuliGsHov+r94FNPznNnASkdBQTX8GRr17FhUJ3uAMaD6rd40hQdQuFNk8GvQ
	 rvJraciTKMYqh5At012mPz6di9cfLQVvNqZKSp6XsXbHhKypUci0A4Sun32L3pov5A04d
	 o1xoAmDlFQdduAi5jtkSXlgta1yxuf59GzK4I46oZjSElWkcgGPAg1RYE72y7wKLnvNUL
	 tByUPKwxCah/c3yOVwcXEUD7OvpEl5sJ8X8QrJWFoP8kFn7uHJtPR/OwLy0uR8F4Jyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZ5UL97t;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1228860A261C
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1228860A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZ5UL97t
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8650c6922d4so426455a34.1
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533928; x=1798138728; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EznLC4BIfPlloA4sqZKmjx6IGxkcTPaZHBMKNjmMQZ0=;
        b=eZ5UL97t9cODU021VtZZaBE2FMMvTG1fqOU4YrkHzDUdkrH0p830xNhE60+gCxumC2
         Is1e+uXsPK4in52/P24FmLIQ3z3zHNiRufmglEFfSRBiO27oZfmj1VpeYJplUuF08w0X
         zgjOy42UJOJZzrbId5dFe9M36nUEnAcBOpZ2cMsFrxuuRgSjZGAoqLGfSen8w2YDu9zz
         xWwa45OYHRF0w1vVQmkuglACvxKo27FsF/1qdjV5NJ9QqS6M2Fo4lB0iH1bUaikLfpKD
         y/JWCln2dZINa8o/0+ewwH6IGyDn7iAOPceDJ8FiVDKSZ6W2+Ik1eHNQebjIoSfjW0o5
         28+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533928; x=1798138728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EznLC4BIfPlloA4sqZKmjx6IGxkcTPaZHBMKNjmMQZ0=;
        b=zD5BFrnf0yXrR0HfLDI07pRf18AqTBBO6ETuZ/O6KawMnAc6k2BXT+UD/KfY0hFvPn
         N4OyXFwtbPHHxqbh9+o9F77hVjmy3+nkjk93Oc3MSl8H89DpRwQlRLKacrSXg+QZQ8rR
         w/5SofSUlU86Mdj8S8f0uYTQEbue1xoFgB3y91zYJTIa+5fkVzs9jtMpXG1a2zyhc6Zf
         ZF76bmeotcwbHVnClaksc9v//5rhulkNozVo6M3zM5J4zcmqZceY764L/zbC2XBt3VXr
         WflAIyuzmUq2vLWmi0PANZXwzDhYbudMj/VCxa9bs8Pcv77uwlMOz2WtZvR9JcIcqMkA
         PMew==
X-Forwarded-Encrypted: i=1; AL+hErHyliBQTUD5gsvizdgd6vENQqr6Y2fePsUFRcSX6rprG0nEw2e4R2/N8NjdqpzZ9/Q/aBasn6utGbiwRw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGDqlMw6sV6BoGazwj/1QRKH5i3qc5lup6USGLDhmbqEbcW1BPu
	h3YIG749NvxoYEQknoaSIfxirR8OiCSbA4DnLdwgltl9j3PXgI2aFq7q
X-Gm-Gg: AZFdTZfbtPlCphF6KjJCnYVVTFH9D1Z2Nvaj3LE2Ck4LrbvX7A7ox9eoUxNilEckOtC
	NTFG8UDuUa+71IxfLjcX0fRLpPCdFWNSLA8ZsK4OX4aaw57+sm/Tx312TxXJpKVzDiiDclXLyeK
	6LzvH9Jf1ok2CvZqYO3A+6xFGSojQcv0DErEE1UjbSmR4jlySxGG6zJq2GuQFJgOe7/CtuLZ/g4
	iVKGQzgUxjWJ0KC0ZxxVOXvGKw1BDt9TiUxQcovOY3mcHBTcB2JNo30il3IV7GcVjCu65/9hZXn
	TyW8zhm4oohVsyqzwbE/gFU4Axk0EtqOMOhlcun3Y6UgXcTQCZg7DKiLuD94R591EPsCn684Rfw
	rNguY9DzHYpTjkmM3iuTP4EO7zzmnSFwP2i4Axat6pYJrz03vgi3dSsKLZAWmq4klhZQWBxkBg8
	RKHj7RqtaRdsiCgUZ2vkOdK3IcbdL67pEcyErt5x51wfXEfbzfO3qthHeCvQHPyG4raFZaU/JU6
	y7JsK7o42Qce/1wnVhxVdUjf/xSzD9niJBVIH5hq9X9mORS7z8CU54oPk8KYqgJ8HXP6342ZmqA
	0DQgBW7prPJeMnGWrYG0rUhE0U9iUt3N1mS2o/BEqFa2/yu8mth1RuIkhRqUDKG3hNxM7IVvC57
	QEztfKYnXgVH54a9lvR0Z2Ck61NDquuOKx6dQYMCYpGmgaWPELHTilnQqTBTg+M1uWJBE1wgDwW
	DPnSr9mZ4sanofQj1z9FpOKQ6FdM9DKIAqPwbHOyvFyrXUo47AFdKXjDmnZKw8N+ZY2Lbi2pN3D
	Si3
X-Received: by 2002:a05:6830:719e:b0:862:9bc5:5c24 with SMTP id 46e09a7af769-8663044b2a0mr2276339a34.31.1797533927935;
        Thu, 17 Dec 2026 10:58:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:38 -0700
Subject: [PATCH v15 07/12] serial: 8250_dw: configure the Allwinner H616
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-7-61903c94db4a@gmail.com>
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
index 4863aeb0298c..3f57f582e6b3 100644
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
@@ -140,6 +142,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
 	struct uart_8250_port *up = up_to_u8250p(p);
+	unsigned int tx_count = p->fifosize;
 	int retries;
 	u32 lsr;
 
@@ -165,7 +168,10 @@ static int dw8250_idle_enter(struct uart_port *p)
 	 *
 	 * FIXME: frame_time delay is too long with very low baudrates.
 	 */
-	serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
+	/* PIO refills an empty FIFO with at most one TX batch. */
+	if (!up->dma && up->tx_loadsz)
+		tx_count = up->tx_loadsz;
+	serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 	ndelay(p->frame_time);
 
 	serial_port_out(p, UART_MCR, up->mcr | UART_MCR_LOOP);
@@ -691,6 +697,38 @@ static int dw8250_setup(struct uart_port *p)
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
@@ -916,6 +954,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -980,6 +1025,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

