Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237749;
	b=LV+h9kRNooiMGGFDZKY9sI76oSs0Vac3dlD6fBf9Hw/zSsxrwUQxebNlVREm0d2k3R9A
	 /vn3lx/3DZIYH6xLQyyNf+mPVNxzZmf/bqgTcBvaU3lTPHo4c2++ZrHu3nUArE8V7X6Qi
	 aq9oGWUffW9bFObQxR7fu0wk4eOk02w2cpatWmlNs7oS1HprwzkVl/wzmrw+fIqZ4OTGb
	 1lYrzYvJgpbm57gIYBYNILaS5mh/2REihEdjKkXKf/4jd99lIVvbBZuAAgjZJ+ZonF/mj
	 j8ybQaC6DW+Y9WiPZs7ncPkGuvUS3ArpMmWA59WTZDaoSeS0PkQ3dF69rAkYdoLwjgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
	b=pgyY5NiKUAWVc63Tqdlu4wVsl9d57CHmCmXuD1MbXvg11CFTtn22MouZf89gZRsGct4p
	 O7kyhLCHY8JQPP3aY42uVGjEEtDZGXiEVd1DA0F3vgZQLBaRb6t7HmbEcPIk9t4rDyaQP
	 KWna9iAkFwnD31/TEEsdFqCa+GYcGBvlsz6NyPPxVLFtOu0k62d8vnArtrLaOoSIhA9ww
	 ya0d8xKgl/4MCKcVMjKIXaYQ3p7V867PE7/OGp4k/NHXLhrwcG7tRZsFLEGF5djpSQYMw
	 4lpqkTjBZibNACf8jE7+2rxQ8GP662x72d2GP71Bl2fbQlZoKPeb7Soh4dncar/dxyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgkU0xBb;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69255606A6A7
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69255606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgkU0xBb
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71bf012f440so2007915eaf.0
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237748; x=1797842548; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
        b=TgkU0xBb3H/fTB1fkC7j3YZnTiDAfZO6+1PefqZvPAPOoPkdL+QxvGgKpcT/UTrqOB
         wbpMKJTXbT7ucmbIZOxu1APnnT61bIE3LNDrahSPsknnF1Ar53OMa9m9c6n1IbNdQb01
         EmKsMEQQ+fJjzFpFkqzrWqVU6OnuOOljac1adT+JfccrTqFbvuGdAoTSf+FYkcVSiKmC
         Dw0mG8y/Lcy0wbgyIb40jT2TCOErD0o3E2K2u51jCiMn5JGeuxLOvkeihtmkc3G8/ImG
         KdhML75l1E5eBg5UpKBWpz1lBpUMcWpNxL+iPZVmW0OtMq1aIycRJbaPPg+P0dvKlzQJ
         gXjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237748; x=1797842548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
        b=YBj/iZStEbL9pgXe6bMR5OZ8OCjL50zVruTrenGWql/A0qr78gIES7MH0AvdwiSBds
         obxA/ZRTVZiGfPsVpqWXVk6Divy3X+BY/21xlvAQgXHfHI1/ISnA8jklQ0xQkwomjdQb
         ZXj0jlDnyV+Ipf9+QK+hbEGnM2tAL1eF7UViT6S8Rqx23rR50h7LtxJnvatpgHNSvMqS
         jiOyWOnHL3iE3NMWGWA75RWX/L9ec+E7hJ5ff6ql+ZY+G6DZ+i4pNVW/BiFpLdwUJ14h
         tfDoX9QtvxjYfmO8f1JqKrJzFw0ZNYPf/qAUhZ8494AqAfEXtGnREG/v/Jlbt6H2Gl+O
         JEJQ==
X-Forwarded-Encrypted: i=1; AL+hErHApD/O9hHg/Ips58y+lCMq2H375Fk8Pz9UReTWHusK4rBsAegMhEfIKiFssDR7AhKE9qphTBz8643dMg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+c1u70Ut8cbotW7HThiJmmGPmG+RApj1QGeAHguDxmlA8ulg8Z
	SoCtTPVXg6eIguQjEPrBZIE/atNb1T26mMEOERLAhFpL3Ebwh12WCnUF
X-Gm-Gg: AZFdTZe9ynEH48hiZel0YUrQnh/elkIOwvIlBcNAmFcaScvKwRLL8h5tZ9j8z4t+svw
	OMPQ1Ms7dCH7Gdc3d0UgzAN0AylfKzDtpxxkDZNRi5/BvbKOjyX0tXFrxh3HQbvTbuvrbn1ZX/s
	AHhR7/lFCYuqFnoxJtQ1UX125gPUKQPUUJkQjzd+2QFG12CvvI1MOVJlNAGlVt8QXr25HS3k5ae
	BH5EdEH1Sm4IVSur1G7v2vrPOA+RMn/oyyRn2VEzYzVAua3wD+GuBqMKDvdv2VXPBJLfi9KdT4y
	OEocNpTUdxVYStMOQc0zaHyp74+XVxIyi7Ds2oG1ehcCkugNyRFySlYAydQ3N05oZcgrlH+gz3w
	nJMLkkSx/l0p9gxDs/fxZa1TwhNQ4I3zTAdUv5QRE8y0c9CXVCO3ZhlF0jIb/VxkUTTDfhohWav
	1Oc2fO2Bf+Wb0iUPOk/HfU7JpLqc21CUYVBvzmk3c012PJSlcoXE0/j+LUYgUDFRbGIDDp+IzxU
	2Ity1WLKvtJL58lYAaZXNRoOhL5iGcGY0R3GxRtkOZJ62mwkSLdCva4HljFQgthVJxfGMesjkOR
	LJmU9GW89HNtdQVjHYbH0xa/VV+9XpMylObpDZoIZmb+NBDbEbAgsPtW7orUAb7ZOqY4I0cGuC4
	RMhFT9rlQb/w4HCBFzOHl4PIttH4BpOSHUlFbN4OIqsNP3Ui0S9qUb88WeW9L2F2uUimtQVJCdX
	VPFmNI0kXS/6LpZwZF/7PB0Q+cp21cUVGhy41VkYFF/sYl8vgZF0iD0hCxdS8u+hx7AEFThiXuA
	n9gjw==
X-Received: by 2002:a05:6820:820:b0:71b:d053:164f with SMTP id 006d021491bc7-71c624fd714mr6155360eaf.64.1797237748405;
        Mon, 14 Dec 2026 00:42:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:19 -0700
Subject: [PATCH v13 04/12] serial: 8250: widen RX trigger byte counts to 16
 bits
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-4-e5ffcdff34d8@gmail.com>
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

DesignWare UARTs can have 2048-byte FIFOs, with receive thresholds as
large as 2046 bytes. The byte-sized threshold tables, setter argument and
sysfs parser cannot represent these values.

Use u16 for the threshold tables and byte counts throughout the 8250
conversion and sysfs paths, including the uart_port callback interface.
Keep the FCR encoding byte-sized and preserve the existing threshold
selection. TIOCSSERIAL can change the configured FIFO size, so check
the Moxa trigger against both that size and its physical 128-byte FIFO
before writing the byte-wide register or updating its cached value.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  5 +++--
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..1f4f66321d41 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -69,7 +69,7 @@ struct serial8250_config {
 	unsigned short	fifo_size;
 	unsigned short	tx_loadsz;
 	unsigned char	fcr;
-	unsigned char	rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
+	u16		rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	unsigned int	flags;
 };
 
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 0a3fb63991c1..3b2c3e7b034e 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -48,6 +48,7 @@
 /* UART */
 #define MOXA_PUART_BASE_BAUD		921600
 #define MOXA_PUART_OFFSET		0x200
+#define MOXA_PUART_FIFO_SIZE		128
 #define MOXA_PUART_TX_TRIG_DEFAULT	0
 #define MOXA_PUART_RX_TRIG_DEFAULT	96
 #define MOXA_PUART_RX_FLOW_LOW_DEFAULT	16
@@ -257,11 +258,11 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
-	if (bytes > port->fifosize)
+	if (bytes > MOXA_PUART_FIFO_SIZE || bytes > port->fifosize)
 		return -EINVAL;
 
 	serial_port_out(port, MOXA_PUART_RTL, bytes);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 0d7ffdedf339..39e86b3d6eb2 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2977,14 +2977,14 @@ static int serial8250_request_port(struct uart_port *port)
 static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
-	unsigned char bytes;
+	u16 bytes;
 
 	bytes = conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
 
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
@@ -3043,7 +3043,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3064,7 +3064,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3081,13 +3081,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
 	struct tty_port *port = dev_get_drvdata(dev);
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
-	unsigned char bytes;
+	u16 bytes;
 	int ret;
 
 	if (!count)
 		return -EINVAL;
 
-	ret = kstrtou8(buf, 10, &bytes);
+	ret = kstrtou16(buf, 10, &bytes);
 	if (ret < 0)
 		return ret;
 
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index ca8d009e5c36..e2cebb9e9bfa 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -460,7 +460,7 @@ struct uart_port {
 					       unsigned int quot,
 					       unsigned int quot_frac);
 	int			(*get_rxtrig)(struct uart_port *port);
-	int			(*set_rxtrig)(struct uart_port *port, unsigned char bytes);
+	int			(*set_rxtrig)(struct uart_port *port, u16 bytes);
 	int			(*startup)(struct uart_port *port);
 	void			(*shutdown)(struct uart_port *port);
 	void			(*throttle)(struct uart_port *port);

-- 
2.53.0

