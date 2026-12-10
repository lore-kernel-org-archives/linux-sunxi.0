Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894638;
	b=MFCp0Gs5hQyctBF1IC2tG7aa4wW5fRqeTDn8r+WVC6CvWVXr8qjV+d8WZCOqhE2F4vab
	 hdhSS9Jcrol/tMW2o74TLl/SWYHglYJ69mICKYQg2qY9RgVyHUU+c8w7xeZK4PB11sznG
	 Q3KsS+02v6BEm67FtEgqtbgCxML078AZxTTibD3g3lqEhyMJqRqQLHagGTB91PwkKhDP6
	 rppYalhSPfUXrCsHACVaLvxPDUruu5bojD4FBCAgw8t1cFopKGO+1wcbNAFEhPXNV541d
	 pKd40IY0hEZZdFl+sBOoowDOB8yNcyIINNBkhssVdUnWb4ZKN6NcGQHWYlm1ljKHX6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=C+yA1xc79K64Iu8Mjf0JA3NyUdz7xtrTW/xPFhqYemo=;
	b=jrjNv0Fn8BwwlLIJ4SKZBf+AQ0/wgN6aKEkJbOg2dbljhLIOGQoER4zy4Zl85XKnGhCw
	 2n74Yox7gUujgIBvp+k9qYCt6WCQR3kckquqsCCD69V9BNOzl/zQ+VMns23Z4yclfigQj
	 YnsADfuqUtX0QVoRp/jsX94yRy99rhkv/GivIEudDfsbjPWF7uTyLUHhPqjKlseFTDryC
	 kA/cVmuSFcSRVJiwbCxWxT+qFfkvT5u0/dUNN/4TJYgmwu0tjiDuq3I7IfJyTQpnn7Vl5
	 /ODSOkD0tOdn/M5zGaVvanlOweaZOwJospfVFghUST8v+sep9xYpeSLkGAjfm+5IYSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x3xvsWlX;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CD1606A6BB
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 09:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12CD1606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x3xvsWlX
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-70b875f6f13so1916229eaf.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 01:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894637; x=1797499437; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+yA1xc79K64Iu8Mjf0JA3NyUdz7xtrTW/xPFhqYemo=;
        b=x3xvsWlXRj42Cfywk9Q0OOXOJM4c6zBDinYMqo+9/3A0b5G9DoQ6yLkI4BG+wm0apC
         D1j0d7PIQOihTug51kGYvbd0Zcj8GJ7F2q9/udBD3SzSJI0WQ/Eht+mhf5hDNB7jnQHs
         eZh0l/5jd0dygbq4zLirmj2AE/xGAMqtiwSYMX4pE41G4qrtF9NVNvjfEgqa00VlEcUC
         Mpx8kY6SK9kjh8pISSpLKV94s/propjdbKQQVVAxYirsveUg2p1SJD32brGxfnohySSs
         m4ZuRrbkueGhEonK8105X9957xEjGBC7f+WQf5DIxY4I3Np1t9nBWdO+a7fVhk4caXqL
         cO3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894637; x=1797499437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+yA1xc79K64Iu8Mjf0JA3NyUdz7xtrTW/xPFhqYemo=;
        b=KynEcR85fO2PsaopAAiaRxsjAxvQXXDlZ+cRn45TgaS4D0P++bd8qw0HTvmVup0zt/
         D+PddYaKf/RiPJnT4ThQ4JkKr5ivQ4eUrSykXgTRUQ7mfhjORzt7kQS4XW5+2ZoiTMCF
         FC5O60CM+WJqRmMBq3OBCxpl4Di8l63YfT8wAmLVGhmr0jJGseNAxtX3WpXC6jvokgmD
         CWlVXomlT4dmLvAb2VF9rx8Yw2con8v0hgepzz8enj4THj3vTdr4UZFgUd/nV059shVt
         w1Esj6NqBA2Vqkxl0V2ILFNUeVJSsFS3NIClSmBiUi6m4k25WiVITturXUMSj6QJuYSl
         cEww==
X-Forwarded-Encrypted: i=1; AL+hErGlbBOgSP03jz2bnbXAYot8n5PUwQYxSmi9m07aHLhdMplHCrjLivBb0HRcsqWm8bxZ6Cjt6uNuOMtTew==@lists.linux.dev
X-Gm-Message-State: APuU4Z8vp3MjD3oHqcFzQoZugOk1o4YqvlX07NtAHAQLGMm0hceY4lJ9
	+nzUtNVrzm3Gmd5qGLlnxg5JcXZXsCsFTePicUwMX1DFL+iD3/OS8SAe
X-Gm-Gg: AZFdTZcbLoxLa48bpewjm1U086Az5shxAoHylDCTPVN+mHcm8QWXP2zD+dYKNk/GYin
	xWDYf9moK1/AM2bGEnX2fW2uZlFFEh9+4h26F3M0wx3j5hxMUq4XmrvQhJEVeBoctydjBTRKF2V
	fyCGZ9h1kGji7NEsPyAjss2ruBRBwzvuHz7QbYlgqOH40SngLF/Oic5Bf0bE5XY2UZXEF1WML12
	ftI9B/k9bR5yLXgvrug9ZtG3KHFAI2iaFKfE6UcH/HoEI+sCbh2lMQtK9r3fROe6ab6zEPuOfoH
	auM66puKpNf606MNJT3YJ940J4xFJhpT0u/AKQNeCXnfTTlwiWPqQH4TqVLUDlke8iXJPck48pd
	gNewKRQNI+IfmmG6ipsue5mh4vt4zT5WYoMUUEUHqlQGpMKjUwtsc791qZkijePMzBp6WkvRt+d
	8M0HpShx6L2bMMBgYScCHf7BRO4e/69fXfzNGR9rWQK/+nXYol5u/n1A631TrvdAaid4FTuJ4kJ
	4lBwZyenlj1Nt+UHAg8R7bu2mzYwvfUmcZ+KI6MpSRHuh4OQCw4fYC+R3hr0sJR0aaT1OdPWQEZ
	Zk0Uk3uAO9U7bbsBgqALgqaV3CPzOwCLQ5GW7FC/+vsk9gt2ZLyKcxzBkMlDSXRsOTEs7mXDnfX
	9ppuXp3IwaVsG3OFFeXAvs+oG483DtAOfkcoW3VpD9QmdPAuXMn3R9zCMRbJgd50zdgaQNl6Hf9
	rjYV/e6rlX664nPlfqLH/rHxwNj4PbLe854M0qQ4K2rFXzhZAFDYcB87G/N//dU6jzx0q9ycjqt
	Fbkge7KSpBIPtbM3uk2FJVs
X-Received: by 2002:a05:6820:859a:10b0:71b:3f51:48 with SMTP id 006d021491bc7-71c2954dc63mr3168341eaf.3.1796894637025;
        Thu, 10 Dec 2026 01:23:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:05 -0700
Subject: [PATCH v11 06/11] serial: 8250_dw: derive RX trigger thresholds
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-6-fe3dc3b3570c@gmail.com>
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

Serialize FCR updates with termios and the port lock, acquire a runtime PM
reference before accessing the device, and propagate resume errors without
changing the shadow or hardware. Update only the trigger field so changing
the threshold preserves the FIFO contents.

Enable runtime PM before registering the platform port: registration
publishes rx_trig_bytes, and its first write must be able to acquire a
reference even before probe returns. Hold the UART active throughout
registration and disable runtime PM again if registration fails.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 12 ++---
 drivers/tty/serial/8250/8250_dwlib.c | 87 ++++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |  2 +
 3 files changed, 96 insertions(+), 5 deletions(-)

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
index 4a06dec6e263..6cfb7674ac11 100644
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
@@ -208,11 +217,85 @@ static const struct serial_rs485 dw8250_rs485_supported = {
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
+static int dw8250_get_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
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
+		return dev_err_probe(p->dev, -EINVAL,
+				     "invalid FIFO size %u\n", p->fifosize);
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
@@ -258,6 +341,10 @@ int dw8250_setup_port(struct uart_port *p)
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = DW_UART_CPR_FIFO_SIZE(reg);
 		up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT;
+
+		ret = dw8250_setup_rxtrig(p);
+		if (ret)
+			return ret;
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

