Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237754;
	b=NzLyt5aDIJ/SbKUbyRgZEeQn8vu0gbb9fzzfp/FBdFnibMvx37+bvqhwVZD3coSmcC+z
	 z6gSj3jv7KIZRODrzNw4y3jEU4eaNXhZlkwQsuMZpZjvvHEfq+GbZT8YB7YN1aOpwDy6K
	 o8FF394REHvuGM7QqtHQTalWULgS/sz1Pe6lvB+BX4IsKnkKBuogZx3HZHVTp0v7jpopZ
	 we4ZigHfj4xg3Axslzz59zsXHgsdGGRP20PbL4OGdZkTyYOE8yEDNTSt5vkD6rr/k9/h4
	 88ttArmxGxNp9Ph20JVWnpqbNwCr89qv+ZjmkTZXgudsgbYsDBZLaDIWDyHgysaA/BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BaOHWpq2oPGIOnl1HKH0VglDvFU6WuUU2P4fDpJ3+4g=;
	b=5gY/6vxLnn8erPW1MFz+uxtiVawDPvMLlo6ESh/BkUPYjpVkszMQFKF3sqhmeRuZOx9O
	 51vR7sH953ND+/7NV3MzE3BcbeSWyq//BWN2b/N1QOTu9hjjZu6LN566JfvumrhYOH83I
	 G0t4t6oiiM5zv6ihVvznaEyhDFf8gEk+j+jQR8bN+srDm1kqByOYv1aMkZwLiSvJDgR3u
	 50dFK3qGcgLWZgSDTuca3qd/qtpk0CRV0Jl4VBJX2oNp4BDNspmlx9HGQdV/6uQxosDZY
	 9Vn6/9LyCa7DyHwzHS9GYFREI8b0QZPlOjMIam/4XK53ALmAaB+YCIGXOY2f9/ARdEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYmuUygb;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF478606A6AD
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF478606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYmuUygb
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8451a619da7so1962299a34.1
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237753; x=1797842553; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BaOHWpq2oPGIOnl1HKH0VglDvFU6WuUU2P4fDpJ3+4g=;
        b=XYmuUygbUcZYXlrZMqbDNnvpjE1QLZoimdL1/gKOU/73N7pBhdgV/ZJqW3wqCPjj7e
         URsmr4wYZZLoadDVHeV6mQQgKi32jzKkbrfTrneKaWD75ISBOC3L9FwZNGwhIST7vhCB
         j3iwjisG7icWRszBHDZgi9eXepxmCL2CR7xDbSBTMdbB3aAZ/c2QKDM19L05jkxs/JJW
         5ZFcbRCCcURU2U8KG3Nyp+0e11sPKxNxXgpzEIUGXEVtpb22h/Ch+jB0RzZlBFtsDZdi
         4lFDdm67w/kvjLl7yTYazfn5HFTCGoc4SSCmzSwLCOYAeJ71ZEb8DfcEDb7tbdG1TxSF
         /NnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237753; x=1797842553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BaOHWpq2oPGIOnl1HKH0VglDvFU6WuUU2P4fDpJ3+4g=;
        b=xw0RQ0GITiGmsLdWXRM8ObaFE4t8bVpqUxyC06upzroB7WfR4HrhAX/dBPax9tyG0p
         6FTyVnXG4joCT/dw/RflgFAjatxSw7w7jjFaJksQLMhaLSAMNzTXyYPXPVcMWRsIn2iW
         3nSy0r1jU2ZGLMmnp+49WqfdE8F8uCWkGi3Q0z7Am2emKg1/dty+dtH7Q/4VAd3A5L29
         NLFod0fYy43JiPycflLznfMmpxOgVQ3BwGwSY9OFGpLI6ffZFgoUOw90ANJPU+tEMAKL
         NVlmV2qNRTIIUjVW2iWeyUmO9KmjBqw/FbHdoxMe3qT1fLIE5Q5G7FtELnQBgtvAC20e
         sbFg==
X-Forwarded-Encrypted: i=1; AL+hErG4nREMovKdsNLDlmFLD8rSFVGN0naTbOfqSUdN2LSsWB7938xGohc1sP9kLzTPHCcV3rL/BxmgeIJR4w==@lists.linux.dev
X-Gm-Message-State: APuU4Z/WxWElA0FeFqZq7nDUe87066sr1ANk0IoOYJF+TKmoRcqMOWNk
	zzqt+8Zt+p0f2GjaJDcBzO5V9LWcFj2YEbPVaiF6v9ZDUKJJyXcuI7c3
X-Gm-Gg: AZFdTZfu7/4cV1Ht6+bdj92nLrTCSESxsdYKkH8Ltg1feqD7n4J+iy8hu5n9m+U1UYi
	1umk5hx3CxXh5gdaHJ5EHFjPy+Xvx+m55cWd3DMkYZYA2AeezOOTCPQYbs+gNzZuudohzOMh/S3
	zYq9sey8AyA6tUcDBU+zRvc1S0iu1wvRiAbNqOxiT+Sl6ft8ftz1E3BmmrklLyFnW+HDronlj0y
	S0Lsb1dVVDW/jhAJEturnNAnxZ72GoD7rNKlOIoTYzP0NIWOUebj8GOFCKxlhBMQoenPdb4cTd8
	RNwxwtkmPEK0jcrUzjBHr9x7mHjPvbaNLcWM9qRrp5+Tfeqfgw5LHWEbaPts8vYy2TglPMYalb0
	C17CJj3HN+treoFUA1+q+OvM1WtCDNbeK4XOWg/JAP9nn7d35Pd3OpIU8IJmIFmMLC78SwUjCgM
	evHcIlouCZm4ciUe0zLxBLaAbf3P2YN3qP7+v6i2gnFT4CmV+qYg/NCXWh4L0uTK4Oy2lEt+s2P
	QdhCzk/O1gWRS09q04bArH2QIEZ6JSkggFQSZA8ErXcroTOctGSuDfRvjOQ7yBiW2SMz8EZA9LF
	7MccqBFUL2aOFwpCt2EmqfaXhMgP7c6fo0s2EFJisGbFk0AY+nT35sPAeaFKGNLhQZi0o0q5Wwo
	ULwOBkCZ/Gp4G8FVSFDCxJBqwt6D/mnsRl9ET7VgAWQ4u5lx6GOHh4Pgp61DvBxCl0cZVAwq8Vz
	ung3afAAK6HcUOFTfTgVGn1/FYwZ3JI7OsvJvgQ2rSfarJgJgbpLpX/4D1osBOr733Dx6rhLcIv
	XXA
X-Received: by 2002:a05:6820:1504:b0:70d:9be9:5351 with SMTP id 006d021491bc7-71c623863bemr6047593eaf.36.1797237752784;
        Mon, 14 Dec 2026 00:42:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:22 -0700
Subject: [PATCH v13 07/12] serial: 8250_dw: derive RX trigger thresholds
 from the FIFO depth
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-7-e5ffcdff34d8@gmail.com>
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

DW_apb_uart uses receive thresholds of one byte, one quarter full,
one half full and two bytes below full. The generic 16550A table describes
these encodings only for a 16-byte FIFO. For example, the half-full setting
on a 64-byte DW FIFO is reported as eight bytes instead of 32, and a sysfs
request for 32 bytes selects the 62-byte encoding.

Build a per-port threshold table from the discovered FIFO depth in dwlib
and install receive-trigger callbacks for CPR-described FIFOs, including
LPSS ports. Keep the setup helper available to integrations which obtain
the depth without probing the optional DW registers. Validate that each
threshold is positive and representable before constructing the table.

Serial core can reconfigure the port while rx_trig_bytes remains
visible. Take the tty-port mutex in both callbacks to serialize with
serial8250_config_port(), which resets the cached FCR without holding
the UART lock. Reject accesses if the port type is unknown or the
port no longer has a usable FIFO.

Keep the UART lock around FCR accesses to serialize with termios.
On writes, acquire a runtime PM reference before taking the UART lock
and propagate resume errors without changing the shadow or hardware.
Update only the trigger field to preserve the FIFO contents.

Enable runtime PM before registering the platform port: registration
publishes rx_trig_bytes, and its first write must be able to acquire a
reference even before probe returns. Hold the UART active throughout
registration and disable runtime PM again if registration fails.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    |  12 ++--
 drivers/tty/serial/8250/8250_dwlib.c | 109 +++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |   2 +
 3 files changed, 118 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a20adb38e046..8ff10063c7ca 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -801,15 +801,17 @@ static int dw8250_probe(struct platform_device *pdev)
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
 
-	data->data.uport = serial8250_register_8250_port(up);
-	if (IS_ERR(data->data.uport))
-		return PTR_ERR(data->data.uport);
-
 	platform_set_drvdata(pdev, data);
 
+	/* Keep the port active while registration publishes its attributes. */
+	guard(pm_runtime_noresume)(dev);
 	pm_runtime_enable(dev);
 
-	return 0;
+	data->data.uport = serial8250_register_8250_port(up);
+	if (IS_ERR(data->data.uport))
+		pm_runtime_disable(dev);
+
+	return PTR_ERR_OR_ZERO(data->data.uport);
 }
 
 static void dw8250_remove(struct platform_device *pdev)
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 4a06dec6e263..5088c9bfe3f6 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -1,18 +1,27 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* Synopsys DesignWare 8250 library. */
 
+#include <linux/array_size.h>
 #include <linux/bitops.h>
 #include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
 #include <linux/math.h>
+#include <linux/mutex.h>
+#include <linux/pm_runtime.h>
 #include <linux/property.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
 
 #include "8250_dwlib.h"
 
+/* DesignWare FIFO-relative receive thresholds */
+#define DW_UART_RXTRIG_QUARTER_DIV	4
+#define DW_UART_RXTRIG_HALF_DIV		2
+#define DW_UART_RXTRIG_FULL_MARGIN	2
+
 /*
  * divisor = div(I) + div(F)
  * "I" means integer, "F" means fractional
@@ -208,11 +217,107 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
+/* The trigger is the masked FCR receive trigger field, in register position */
+static unsigned int dw8250_rxtrig_bytes(struct uart_port *p, unsigned int trigger)
+{
+	switch (trigger) {
+	case UART_FCR_TRIGGER_1:
+		return 1;
+	case UART_FCR_TRIGGER_4:
+		return p->fifosize / DW_UART_RXTRIG_QUARTER_DIV;
+	case UART_FCR_TRIGGER_8:
+		return p->fifosize / DW_UART_RXTRIG_HALF_DIV;
+	default:
+		return p->fifosize - DW_UART_RXTRIG_FULL_MARGIN;
+	}
+}
+
+static int dw8250_check_rxtrig(struct uart_8250_port *up)
+{
+	lockdep_assert_held_once(&up->port.state->port.mutex);
+
+	if (up->port.type == PORT_UNKNOWN)
+		return -EOPNOTSUPP;
+	if (!(up->capabilities & UART_CAP_FIFO) || up->port.fifosize <= 1)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int dw8250_get_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	guard(mutex)(&p->state->port.mutex);
+
+	ret = dw8250_check_rxtrig(up);
+	if (ret)
+		return ret;
+
+	guard(uart_port_lock_irqsave)(p);
+
+	return pd->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
+}
+
+static int dw8250_set_rxtrig(struct uart_port *p, u16 bytes)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int fcr, ret;
+
+	fcr = serial8250_bytes_to_fcr(pd->rxtrig_bytes, bytes);
+	if (fcr < 0)
+		return fcr;
+
+	guard(mutex)(&p->state->port.mutex);
+
+	ret = dw8250_check_rxtrig(up);
+	if (ret)
+		return ret;
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED(p->dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
+
+	guard(uart_port_lock_irqsave)(p);
+
+	FIELD_MODIFY(UART_FCR_TRIGGER_MASK, &up->fcr, UART_FCR_R_TRIG_BITS(fcr));
+	/* Changing the trigger alone preserves the FIFO contents */
+	serial_port_out(p, UART_FCR, up->fcr);
+
+	return 0;
+}
+
+int dw8250_setup_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+
+	/* Each FIFO-relative threshold must be positive and fit in the table */
+	if (p->fifosize < DW_UART_RXTRIG_QUARTER_DIV ||
+	    p->fifosize - DW_UART_RXTRIG_FULL_MARGIN > U16_MAX)
+		return -EINVAL;
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(pd->rxtrig_bytes); i++) {
+		unsigned int trigger = FIELD_PREP(UART_FCR_TRIGGER_MASK, i);
+
+		pd->rxtrig_bytes[i] = dw8250_rxtrig_bytes(p, trigger);
+	}
+	p->get_rxtrig = dw8250_get_rxtrig;
+	p->set_rxtrig = dw8250_set_rxtrig;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(dw8250_setup_rxtrig, "SERIAL_8250");
+
 int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
 	u32 reg, old_dlf;
+	int ret;
 
 	pd->hw_rs485_support = dw8250_detect_rs485_hw(p);
 	if (pd->hw_rs485_support) {
@@ -258,6 +363,10 @@ int dw8250_setup_port(struct uart_port *p)
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = DW_UART_CPR_FIFO_SIZE(reg);
 		up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT;
+
+		ret = dw8250_setup_rxtrig(p);
+		if (ret)
+			return dev_err_probe(p->dev, ret, "invalid FIFO size %u\n", p->fifosize);
 	}
 
 	if (reg & DW_UART_CPR_AFCE_MODE)
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 4d32651956ab..b896dd9bebb7 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -86,6 +86,7 @@ struct dw8250_port_data {
 	struct uart_8250_dma	dma;
 
 	/* Hardware configuration */
+	u16			rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	u32			cpr_value;
 	u8			dlf_size;
 
@@ -100,6 +101,7 @@ struct dw8250_port_data {
 unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
+int dw8250_setup_rxtrig(struct uart_port *p);
 int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)

-- 
2.53.0

