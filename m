Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894634;
	b=jprOmxBReTRfoYn/utc1ULgswfG6AUWhe4Gb4shNqnLW1raltRc9GHol2kRvYrBhpP+L
	 jSaI/ogepDQvKMg/RDmA+cF8aXXMNWTvbsNzvpNxHml9LGRzNJzAmUG6/v/PtnL+bFxJF
	 sGR6aUlxd8LERD0btEUfmQjoOX+2OIrhEwM55Epf5Ke9RgExlrrLHfMnQti84wCKLi05x
	 s0obEZyUlyJhwbVr8P8V/srV32DgmV2hS0tlliqC3CFCnq/5mSdXKP8kXMcZDAxXCAlAQ
	 J56ggHIDLRnQGjLX1b+WV3PHTiweVoQI916azy8m6UX6WCUN65wEQp786S1wHC/f2JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
	b=B9jvTyA0VjCT1nqqsfIlLZZ5NncWBByW/9fKedu0bwpQg0TzGSSayrVTEC4GCsNwKvLK
	 ZRvRkAWegkjX/kuYu3jalM23LYs/0OvMciyvsl3Epe1ihT7sLx/pjkryigPuH3jMnHAPC
	 QrhFPzVY3FyZis09yBUvE0l07JuQal7DlzNFmdT0iuV3emLf3pYF0CWmIBu1/m5IAQ9o0
	 7wKF2bWAXFZ4A8Js0a9OOoTyyQd4FN4VP33aKVki2T+5NCdnqD/t4fNHD+6pPaw4VsjmC
	 j+PHM8YFpUx6HMqjkBzRYYnH0JqWWvrse0LyopscnG97NeWMEpVHecJMDy9DyWjSBfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDnv0EWA;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06383606A33F
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 09:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06383606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDnv0EWA
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b3938d98so930391a34.3
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 01:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894633; x=1797499433; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=RDnv0EWAUdjcvuvcC/+P5eSMe8VOIr7pMbGTn1sWJfywqoDg+PqhCsSSufOiXHFKMD
         ezH6g6BHv/ZEulwCn73jWAMXhrTgY+cnkoqRpW373AqYI9E2lanKXARhBCl54Bqvl5Wg
         r7YH7nyrGpTam0zbTX7nCwHQrDx0UAG6eUwgroU3+k7cd87t4Bb0QcB1f7gcYCStDJAZ
         iB9EjBhpzWqYtRcMuJ0AhEl9qZCnMFB/XgFyBuYQVjkC3CDnqUATbk6bCLBOeDvHds1l
         xl8dbedc9wboE+cLiUKC25kjudRXkc/MRhH2h/IE8D0FD84QxQjUoeyo6LGYtpaXb0hK
         cXPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894633; x=1797499433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=xHcPKB9J9CU2wL8/g3TqZKq2qU4+7ZDBye8W7V9lYKN0xPGB461KfIZaPfCgWrowWZ
         aAiMFAqER7l9JQgMkMum6tyhOml4G1ak9bb11Gm3WtjS33nahD3XSAxAm5ImqST6tPGw
         obrOvwnChws9JZr+WZN7FQPU13B0r2XlSYCSxQgl5AZUkaN62F1qGXHdqNLdy/nmulNv
         izITeARmJb7keL8xlFoBwlT7DhlStXQWKF+nujYWk6Ns2twd/ZzwupzTOlFOJtJ4NNHW
         Og1wEzJTOoVlXHjtF8Jd+ycJLOuXsdh7FuBCddTSRzRYIAnOCs4WpT79j09nhSVJOiZm
         rYHA==
X-Forwarded-Encrypted: i=1; AL+hErHYRQjpubK4PylqH1mGeeY1QwMXOwc7P2IVG4c5h62Buos3W8QmyWD9CzW/BUA4X+9JWlRfDqArWDUFkQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9YSCzCTwBb/nmVZV984pzU4g1pG+X9pcIrxkaRGrnkZopvvWkd
	VQTmucIjCdlxRzhBHtZjn8jfyBPxXJ0hAia/r+Lrqz5sd5vhtKHP9cL9
X-Gm-Gg: AZFdTZfgWsp+AEvnsgUwo0r0Sw/QYYAQA6CGlxFE4OydRRB+0emmBrHsbpv/2XAJNZS
	PUUj2+sPj+4YpeUC3SJ1R7JYYosQDHlBxLSVN0jATsWbNaBgAMa3LsLToNmvGZyZCO5XU6MgL3I
	gVzoBAjD4L6zLZKAsYsL9vFPnVa26fHpVWeMILMdCtmNRuWP1pSAYgDQ8+JaYxBiZl5HbuNDgLQ
	sang8moDkvBvmlwiHWwue2jILpjWkn+u4kjdACsxHjQhwW0jqifj/auXu5HGduQ/LjNH0/6V0e5
	TV6JIOhktxkw1GQE8bH2rEZkmhVGmreafZMvxuFVJFAwxzFEsqj4GxUodpzx4ZKPG2ZiSXUjYXO
	mvozQZlWvSMznjKbIhRXYbJqOYj1vKGp+7aNdr9hGXk8aAnV/k9HaT3d/JRRDa/JkbGZ3jImyo7
	PKeOMsPVk2/FnO1kU9PFVXeKkaNvDk9651LwTAYy2QjvV4zQEnm36Eaax/KPLL6ew07ml27y44C
	zVgOmk68sRFhptMP1rnXJpkx2QoS9UhDppwcZYaxU3doUoqFUoMEolucUnMHNu60tlA1ND+N/W6
	O+KvFxia9MSwBNr1lYeY+yc8hQjH3Lww2DyT72VeZyslMCVLqygeLh5akIsLc6Jr4pyDu+0VO8f
	q8wCHZh2G9v/lnVvefdLHThlFPkS6YhiG1LaVReuOURtTvi68DLvprV65z6M8IjouRoTsJE7iIe
	JOgVsBAXxraQVYZSAAC8XbWXAq2JHycRYWvosJ9kvoYrSIcntuv8y5voD+Xzb107dPi6MaTlknG
	hI=
X-Received: by 2002:a05:6830:34a9:b0:862:cae6:db3d with SMTP id 46e09a7af769-8643c3f137bmr4930431a34.11.1796894633055;
        Thu, 10 Dec 2026 01:23:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:02 -0700
Subject: [PATCH v11 03/11] serial: 8250: widen RX trigger byte counts to 16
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-3-fe3dc3b3570c@gmail.com>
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

