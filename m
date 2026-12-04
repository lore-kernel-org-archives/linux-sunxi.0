Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380155;
	b=4korHdwU3ZGJRnZVlB+h2+P/KeRpETVNkS56N+lczhXwV8H8TGiTbnY+PfqpkSdrIylB
	 WsG/vkll+DgvAPJQapgmMOrXJJQVsM8IBvQNQ1pYHhdc0fF+DT36zlVoyNE72WI9iY6T6
	 1lI5oKmKyUtE+vVy7QISUbXVUnQdrIOfPcrdi/9/LNGL/Ag07R3K4l2BkQXSvjWfiV+rW
	 W0G69WTTT3J1Z2LNSG4ldVX5vQGTc8nTOLOjIYRgnqH7P4sDKYog2u7a0SQpE/Biipg0M
	 LhSfW8dz5O+Ra9tPjnoxqujTZ3i2kLuM29gO1xv6cTMcWAtUmSwbRP+4/HZbGWvPdgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3G3CWQIL0JbSsmfNksLi3Fp/1YxbYzf4T7l8kEzH84Y=;
	b=S4RRbPuOAIjgo8NCAJ4T2qUboNlYoN4PSmmP7cRxUStpjXHv2yMNTGCeLUNSN7lKXr6Q
	 uePWo8bQ3NhNgHMH5Ga6vNnX9Krc03lJg9CeE4Jb0WcTPDY8EsIepDpXbG5KEdst2LBrt
	 kAcHav5FRn3pejq3UGkVB1lECENy+phO001PnM+Awe4XvNMtuR+6Y4D4aZilkBco8MJCY
	 DEMPjWx8oDj3YFudPjpYBpt43iZH/Y0F92NEfgk8Pskf8oCahuJCJBcPwQCaznVB5nnB6
	 7mhMBPg6tTmZGuKocn/u1TKITnJt2jvTFGYcXlRvbmxMVJn6VLkkUdhDKUSg95U7hvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zm5Wxx6;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440EB606A690
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440EB606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zm5Wxx6
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71ab5e64742so400574eaf.3
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380154; x=1796984954; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3G3CWQIL0JbSsmfNksLi3Fp/1YxbYzf4T7l8kEzH84Y=;
        b=0zm5Wxx66tNCpKDwW6PNcuhRSWdjRXNKF3G9aFMR9d3IRoIK7JyNj7EqlooqQJS9Qt
         1vae9WXzgt61hdm1MzuLTw8q9hTZud9MLZu3TuH7iYQ0ifb3Onjrj62erWzZj1hs6j1N
         wusps7xlpctMKQgyM+tvruullT2/G3pWmWGm3Xg95OGF/4gWxuIbpfsbkpWQ4bjLcjkm
         VHZ3NyNXQL1HmHQiFmVl5Ve2fmTJ0gvjWIz8WRJ6dAaHroU+jkkTjfmaAJXMVDyDcg6l
         ljlMei8emDZLHCzZjxdILO6W2z+f/yOYr+mc4oOO3uEpZfB8hSIypDmph5M5m1I4z57p
         DVAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380154; x=1796984954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3G3CWQIL0JbSsmfNksLi3Fp/1YxbYzf4T7l8kEzH84Y=;
        b=0FplqeNiqC1Dvtcf6qUCMqOkDi4lYKi3i3V94ZqKcZyQoppTokd+WJb/f6B+rX0a2W
         8wxdGzUCbViB8077iA6ZaGKtFMd+AZ9WhPdESGsRIdz8BiuP5pqt79g+HdYRxKT+dQln
         O7EuA0e/t8hkaxh3PSOBAI+TbUVSE4MDhTfFBdDO++kROGZckT7nPKVWNnF/27fNYZtC
         +t6D+cjk4BQ5IezCsaz5vkR9U+Hv+whKx+NqVczXY9RsaQfh1Lmps7VTeAdlNuHjlBPv
         nuHdIemeVosOgtH0VN0W/EahasR6RtZEmVlElIDHYIMGJI0ELdiu5pJt0yYilAr6RDLl
         FQcg==
X-Forwarded-Encrypted: i=1; AL+hErGPTOQbsqhZzs23JKfRdIjJCHG+YQlJTG9WtYTZdDgoK8ZHaidkOCiXlLtqkLGT4tsnwazt9vqR1Hy3Bw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+saXmLF80oEV3My17kehveG8CrUvPqKX5Diskmy0klFuzSprMh
	3zRwpJj382MNlSFNgIi7RL2xLU6nSPCpwDUltpSJbHXQAeVob/me6XG1
X-Gm-Gg: AZFdTZfaoMUg/q3DotXQjfjzbuohzVXyLMzCA1P3tgetIfMiRyAltgweYsM5eXmz+aC
	9TdBNBnfs1N5AfiGrHrJt5PmeP1mRs1VlzXCn9z+uvOhVlbUc2hSsnZd619PlbOMvbndrSpV5wc
	BmGjcBNtnG76DWpGqZqNilPuKqVggu2WNIuFI1V1PQzVxp+4rhc0kjXpESlt7382Md3n/LZHQd8
	IKTVvFms6l7hlgsSF9m+CqWAb/Dj5v1zT4HxvebSqPOQiAbSm3mqWTUSiNYGdCzJcwyOgiG7WE2
	sdL76zJuehFmZfzgVJDY+/HiwCqaCncMCmb1jfvznJbur8FM5mBWe3PvBV/4sHOe2dW/yWo/m7B
	iQwAuM13mgazbe49mQ/tCQ489QrVhb4vY5iHCfNlhJ5+rRkb1p3zfG7DMoAMofPXIrZymFfP8Uy
	zAT7/Vf5dyDwhnd6bxG7LM4Yvkvgrvmn+9WJcfuPyCe9owFRAG43i1cCp/ZelgHIoqFsWUGHVLe
	u23EdiYWCWNpSfdzW0E/1dngZWcq3fwAJjf2bZ+vnHbGgeQqMzKRffULob2RGeL3QacOfz3Vm4l
	jAu8CZPGffQtQJJRYwc4aHgNE3sygpoYtTANbUi1KFPxBtVj91NmKfOaiiKeTpXHQj9AnuDJ7NF
	dkF6nMuOQzqFK87f6V1slYeHwXRCbmKiXv414O3Tcertj0Cg3n5Ff5n8Y05eLStw84lMrZEd4EG
	X6uV4LB/UO9gYFYjP9bNqpfr/3e4e3duPIIhzz80Yyo4Rf/8/wZQsboxOyctaVFvq8lDoF75Ob/
	No=
X-Received: by 2002:a05:6820:c5d0:10b0:71b:911f:ae01 with SMTP id 006d021491bc7-71bf20a2c0cmr941847eaf.55.1796380154222;
        Fri, 04 Dec 2026 02:29:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:51 -0700
Subject: [PATCH v10 06/11] serial: 8250_dw: derive RX trigger thresholds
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-6-1a9fb4f79635@gmail.com>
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

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dwlib.c | 87 ++++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |  2 +
 2 files changed, 89 insertions(+)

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

