Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012847;
	b=u5eRy0tBwO0ZZUCPuB0WAeFpGkWz+qFMLeFsuceQub+foMZAyHPVHPRjG0TIQmE4rxVc
	 Z/OxbOVVPKeAVCmpeStI8dvJPgQrcMHa4/MAzqF2R00SgfhOm6o7VCtPR5o2RNZi6TGcg
	 9Z38cJ9WCFsnKFPUGxKyHFKW4HGjkLUhnSmGLREe2ti2pCqZEMtpv6SjQk2HnEOBDMQSz
	 g+y1aGKEdArB5JhNUpi0C9aeajnYMgqfepPjwntVRHu1Le9BQiLrPFHP5ie/G2fyRTe8J
	 auWZxgU5ZO67PaSUk+2keyeLQtb2vJJe4U0ET4QgIvNWlnY/FMtIXorvuqjhjBuFQvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kYtvA0zV0wGEvORxeCSWL9wcogp813RrwR6pTMMe0s4=;
	b=WCrbc3alCx+ebllTYwH1ZZlE6cE6/2a+efyuWNA34T6I3rYC9nZvW+pw47fV1h3/nfZe
	 MZ7S4y4rslR/jqZFMYNz3TnZrcllI1KBRZkt99ZaDyuxg7EVHTicYk7Baz3m+D+HX7hpU
	 +/Xox09tczmOwoto71Kv21DNG+8k4nVLqBOgt6xm6r7xk5Jq96avcU3KP/MYPVMw4ON3+
	 rg9MkRZ2hXxsCfqr0fRGOl9wg4S/bAvEp3S3OTluoRyznWocMSZ7vu/HgaFWGPWnULP1q
	 CNyr8XrUzf0aN6IhsOEDW+INNS/YT1j+ZaWHWoZxd3+l+cr6s8LKoKhYdOUnju6Wezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACMNKGul;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE2E60A2604
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 18:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE2E60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACMNKGul
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8629fc8ad64so731692a34.1
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 10:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012846; x=1797617646; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kYtvA0zV0wGEvORxeCSWL9wcogp813RrwR6pTMMe0s4=;
        b=ACMNKGuljqjRUAL89Rq2tR3dIZp6a+XeTDI7kAQ8J63/VCNmD0eh7jnVT8xrG/j7l7
         Oo9+xriQOJ3xFCte/jh2JWpf4KyyBO0GW6ut0eDizUQyoN2qZUqYX/oNIA6AeBn9sUXr
         k3vt4rjI7GL/LUFbUq95eLAZ8mSi2vDPrgBcJ5rqHFc/FQAiYqffK60Sj5CYmeAttHkG
         HXRKzCSs33yokj7qZKO8GncunN2guUMXk4dU9KUhuTEPGPU03snhdXoltQZ1/kxlLUsw
         uTLpDw/fS2WYDP9e0tkwhz8TNqVv0DZVknlyn0YEBv7braagr3BdD+bVxC0P6hr+B2WE
         mOiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012846; x=1797617646;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYtvA0zV0wGEvORxeCSWL9wcogp813RrwR6pTMMe0s4=;
        b=b+w0vKjJoy0CBSK10n85JeBWctmgtkMv8gQxSyO3IrVGwHp4k0x53wKUoWB6Nvw8Hu
         rUiREbZpMGftSl1dYCrEZw4J49XdnYARHU/Cq6SzjydRW4LJuYSlKd/r7FKgOWp0Exov
         LDD1eRDoWZyl3gQpyU4neDJfK+vBmMghRvgG6HA0BtaW4zaae+rRjKpxVx23iwV9FC87
         IdCE+1/M/UGfpQ5i5phhafAlMC/qUuFIFs7WSy1T+3GblL6j8utiusDUvUtMbJi5VIU3
         lQ3zqNNO6pJIoQy3NSByLFU+Xxan6vG6L7OrEjjR5erAHrW+tG151+mmvO14wHU5mcrj
         Emhw==
X-Forwarded-Encrypted: i=1; AL+hErHjDD7+5SEfzEkptQ5CC76SkaTS5VlxmZuzX8PYZ5hgdu/YnPtOs458WmJzlNVhTAVBvF9qXytdcBcBYA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/x/Hj9gVX6jdMopvvifkGD9gRnRZdkxDEMmG3QISPrgyVxEsdX
	sFW1Z93N5ETNf8YMgTUpQUup+bKcX1rvwd8aQeG/PTXgOBRts3vIXcR/sF8OMK+h5G8=
X-Gm-Gg: AZFdTZd2m72MgNwYpR/mvI/dhPlsyVzCbAY5R7OC5LSmtHUoA1jZVzs73o+rVpLhWcP
	0PYXJ1DwuE7e0ZIXmSc40bYd2omO7pogdG7YwTyYo0zNQL3/AkrLDH2GHha+JTVZcTAtwkU8ZQp
	uPHdvGGSaQL1K0ygZmd+W+FUP2wDvJl4GTP+i/SUhG/twZmSF8FfzeIMSzkIGjchbnSMHhALiOH
	LV+lzXsfAHFLA9fI5yEGCUIgmyMljE7L+j+gOw6TXfgDaNe82Fbbt9WzKipB40KQnl9PCr7/sRa
	ClHFwE/X2ik6O1YE/u9Q0cLYNhJqZ7tCKM8wgqaWCZpXGe7h495f+rHiXaqUkVZKCUOGi6o/zB3
	39pUY4SqY33yvsvcaJlFV9KnhVU0l0nLQm2Lcwk7bO2rFSSZqoWg0RJeHdMowHGQCYDKM55XD4/
	ICW9f9XjpabAB0Ne8tNVSLXvNHipReTX5OseHFIZ0tKfEiZs+YFl1hlKbz6mzFM810NCPQ5gCNH
	aIdZtAtFUO3Cy01VM2BRLYN4rivxd0mvEXR3vXAdQkp7RZXiXD5cLOSj50JUSNXB3Q4U7BEtsTN
	0UURUQ3OmwgOfOAVX3dAI2L8pWwNYSK/xa9MvCUhfuPNgbmhb1fvyNQGxL/5aTmMlPRElqPqq9l
	yNH4UGF0ScBMy8NJ3ztFT3CRMKnqsdnYUw8HH6rom/vUccQFHcMFG6ihS8YmmYyyVzhOc60RJrg
	xocuG2ifOiEywcYmYMNJMNvJdmPEK2NlpzFSgOXsLjP/fXNRqX4j2RInsYZ8slSpZpZHfDgoWTr
	d0=
X-Received: by 2002:a05:6830:25c1:b0:829:79df:f84a with SMTP id 46e09a7af769-8645beda456mr4369831a34.10.1797012845705;
        Fri, 11 Dec 2026 10:14:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:57 -0700
Subject: [PATCH v12 06/11] serial: 8250_dw: derive RX trigger thresholds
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-6-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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

Check the current port type under the tty-port mutex: reconfiguration can
release the port while rx_trig_bytes is still present. Reject writes to
a PORT_UNKNOWN port before acquiring runtime PM or changing the FCR.
Serialize the register update with termios and propagate resume errors
without changing the shadow or hardware. Update only the trigger field
so changing the threshold preserves the FIFO contents.

Enable runtime PM before registering the platform port: registration
publishes rx_trig_bytes, and its first write must be able to acquire a
reference even before probe returns. Hold the UART active throughout
registration and disable runtime PM again if registration fails.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 12 +++--
 drivers/tty/serial/8250/8250_dwlib.c | 90 ++++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |  2 +
 3 files changed, 99 insertions(+), 5 deletions(-)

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
index 4a06dec6e263..c7dee5e86213 100644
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
@@ -208,11 +217,88 @@ static const struct serial_rs485 dw8250_rs485_supported = {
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
+	if (p->type == PORT_UNKNOWN)
+		return -EOPNOTSUPP;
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
@@ -258,6 +344,10 @@ int dw8250_setup_port(struct uart_port *p)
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

