Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012844;
	b=ZX4GC58Hq/KLiXd1dkvTpFtYXEn63PvIlQ36dS/DkzULTTJyXp/SO1ltQ7fOF7OOeSqt
	 FseAFtllL/dr5HRJC4xq+3gTIlaXpnFLZdx0flKvPrvl9VoyfbtE1ua3Fp/J6J5uFUjgs
	 zqSQZ4+BX/MiasMUV2xVMY2T1UdRnI/UHgLYfxZ3A2pFGd6zWGoHyJSps2UvSxmD9sSTj
	 TPWUQAqqUFptaZ/Swjil1iQVjOnenIB6+hS7bvn9YmYnIUid7y9q1WWSZedrpgEsViX2Q
	 XnWslFT8NnQgLoSAnrHhN60WMwJtgv9o2LAVdA0+1H0yfQvztFb/ByTjNYPDeooOI3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
	b=vqRepbgEwBqz+hV3FhTOWvyGzREkNK+VMG4Gr95bTu6UKrAWuNvndtzQOTMcexvVZhLJ
	 LD5GkDgeJGkHrGLtAGnzIHSsk/soMAIdhx9g/A3Vdmrg4EKpCRnERNjYbys5ocU/EQjmh
	 lk/+B1V7WDPra0FHPyWRPqQv7henI5xb+9v4Qz7dn87YNL1gO+PnJOyEUebK/wknojW77
	 SdoDG+CoWjBeY+doM0m05735CIzXYXIWp1FxbOXz14xz3Vb/2P8sA0a6ildxaxyhDoXMj
	 bJhT1tMFKv1xsdcG3NHcnvYFl1l6o8tXdo7aH2UhmWepUm/eZpU9Gzu1+Zq3rkI4Hzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taWOqU8a;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9418A606A692
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 18:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9418A606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taWOqU8a
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-843b6f8e2c7so1333338a34.1
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 10:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012842; x=1797617642; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=taWOqU8aF/nEhSZJMlTBSKnQTJH0RSrXiEhOOEueQBClu84xA7+8wyjdBvJ2cupJ4y
         ThKA3qhUKvXOKSzu13vfmkb+uF6XSNp0N+8irIPz247l7eQ5tWju7E+UAcuOgda5lZqx
         OQ/fVZ8sv7tmqng1alNkT+poTP6Zu6wSFEYBepMkm9ZgNrjGhiuH7SsFLhI1lwnT7bVv
         29O9NWPAwTHttkyYBE5KZMvgtY5+pqJLUx1yiqtmCwz6ju2Qakap53Ucls3kqh6NbXpf
         z1vn51OVuWyHva1O5Rd6JePZX8jX9Q7yrh3z138goFveBGD9WkPKinKUXdhoZX3a22yB
         6RsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012842; x=1797617642;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=FQocfsK1fjeVA81gvGOkA4x2tAtVWIuACRRq2UjfNfFJMfBpaiMiveKW2YTDVcy+X4
         JPX3GKZCroYQdv1TOwDyIHzW1wd03briShYmZOv62eR0yr6VHvkUmsTqhEflkwNREL0l
         50l7sv9PSpReG3JpKmiWVchPYpINMr/eGPaO09pzViXDqzGi/MB/LcUjsVwytWbng67P
         kzkV7o/lhx+ZFkkEwjSlFpMK7PYLorttXTtcMA9gUpQpKvkk0CxKp+/vFnoigpinptT0
         jMdsVuKSQ8H/zAAT8IhAU2vMGXg2ZsjSbKt62nd6+56j5y2eMcmF3HBWHbF0zg9zom0Q
         rqzg==
X-Forwarded-Encrypted: i=1; AL+hErFDW2KUmEnBSnr1WmQX5+yy4lsl0vlGYWode2cBfxl8jqfSJcFSsnQYPG8kiiT9NhXePK38gtCaTHBaQw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8bep1KWQzdEsKKBdpfhKupM920uKOzxS8jpSIL5RaydWvDtdju
	/Ol0wzAGOYX+rs6U/IZ9fYXxL1cgoAgJtPFcebcGv9G4UfV3x+1QqMnt
X-Gm-Gg: AZFdTZeTWKUsvJ69LHBraIhnNoLgP1PQB2mAyEmlN0jwM3Y3MVx4NzkhB7L9yvcOPWJ
	S2e9TITdHYMkHC1kne5FgwNJjfDrhL2z1HYiYAOgtwuSviZ8bOSYpNy1zTY/G8nfjaE/tUjzdT9
	qC+OMJhpVNEQG0qr1I1u2GQb5/a1cO2qPJ5wJZliEW/3spWb9KvA/M9HsES6GMbnTdqALoBQEwN
	DU5azd3/1f8XsGizFkRDjSIpp072SYvNB5+9fsmNpRlvN21wIjN+MMa7ZdcDbsxsHI24BK96iGw
	szpDF0avjgU6gnuIz6M5VZLMOfRnyMdbSZ8C41Dvk6OqH6cFmxkpBR04wYlt/+1Pgc03pEqkA/i
	UR0POSrGEHjfJhiadVvrVgOFyOpY/C/YrB5X+sDzf2Hw4bl3eBgx019BVI8paSkAvZ0JJ543DB+
	yCEC4UjG+B1Cn8iXzt/qn4f3hN8Eb5Mk0iAiqtVENdHxaWfBexC1Cc9ciDWLF42ixa+yc/OAIdh
	NsDa7O2OwEXy5DLOSiG8tkpNQFXT4bniCmZPITkp4OlMdpcdoVu3fqa/Jf6lDrooM6ek4ixam/P
	M8PFtrABNGMcraKilBonaqaGX6noqeV93DdU2E32bo07gtszO/1W6BZBOdktQfGi1VdA5FhwYDz
	RIaV6BJigVO1wZh7Gul2pgm8FdlUU2ixYMEUjUitedB9b3JejT6xxvza3xZ9jn48uNx7vdz3/bR
	rb79w9N201Lw9uvljuoCyWhGQeHC1ZCVCSAyTWBkb2hVJZZcZxIxMZ59uZNaYtoP2G3IZy3sE++
	vQ=
X-Received: by 2002:a05:6830:264b:b0:862:cc8d:abc5 with SMTP id 46e09a7af769-8645bf52c8dmr3866901a34.12.1797012842623;
        Fri, 11 Dec 2026 10:14:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:54 -0700
Subject: [PATCH v12 03/11] serial: 8250: widen RX trigger byte counts to 16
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-3-baf5da5c300f@gmail.com>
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
index 462441237a90..31d15e52a7a6 100644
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
@@ -3042,7 +3042,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3063,7 +3063,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3080,13 +3080,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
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

