Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533924;
	b=ptZXRxN65Sc09OC4Jsyok8RxFseNKA5S+HmzrRtVm6P5NIXNLH7Q7VK6wOGYoE1ORJQc
	 d59kahUE/+OmQpTusmGHscao673yzTikWMGoJe6I58G+5gtUgWxQMg1389bkbiztLUKRo
	 6tFz5Fr+KF1NOleGKumYhZmlgmCBTbape/XzBv5eS3gPKpIgjsC/MvDQe3xK4ZL1TqD+V
	 ZeWsgYyEzIX2q28BCxoyfn52AHFyn7m31YhMvQCM5NXGToyhOMl7+0DtCvGI0HGLnC39d
	 BoC6GT4MepQ9FteBZdHG9U+H6BDnWdmHMxNFemKv+NLqyXZ1uM3LBj8J3+gUoyJv3hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2oyXcbCkzNXY05IVOfvsHhF9kXKDc2Hx3JTUGS+NTNc=;
	b=ls2xF1JrOKmtFzETCDPo8CM4y11bpXFZsoU2ENXATtvICQRKGlJGHD39gFSmB5rHTRCH
	 TaSmC6ULFx4/tWlgrFw27syngm5KHteydsc0fKG1ho+9B3eIwjGUBcoDn2V92f5YBeReZ
	 sBIy7lfW2Gia9k9pOmpbORL6wCdjAQVtU5vqM5Xlgn2leytaAuLySACl3rNKWKHc5/Adq
	 N28IdksEPLsrAoFUcABqp4rUgQkQaspXsGydhZlLj6Mi3svD4ILTJcDyTTCk4D1boMW+j
	 M8V0BRG8/BWoeuJZAF8qp9ljblIKTqK3ip3Um2jpXOmHuDOXnm5JNjiI4+TLw9FI/yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7W6Q+ui;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC143606A688
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC143606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7W6Q+ui
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8643d4fae53so424584a34.2
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533922; x=1798138722; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oyXcbCkzNXY05IVOfvsHhF9kXKDc2Hx3JTUGS+NTNc=;
        b=x7W6Q+ui1CmMCP1YwOfMy38gR32U+TtdHeJ7tn+nnQnh1Y35H+4oCcEwEl0gH2d6gC
         dUKw9R/jNzIxQ2PGN+ysq8IdMWk3lZneRxYd5gSXrTGQbW7t7nM58oXnOb+ACW1nIO11
         60mDJWO5phe1V8XIVh0p9/AGwWean5VUtPgmdEQXvxLT0DnwdP9gYWhHGcJ5YoksrZQ0
         Aau57Egfs23FNZUnr6w5+ztqyhaGabMNjh3p1Ra+F5zArMZd+JexSL/+fZr/yx+CBWY2
         a7A30HWhxcs3j/WvsiYvTvxmCpWqApCbjW8bE77z4RG+Uo8fb5kiqUAxHp/iNSSTQk8v
         8o1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533922; x=1798138722;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2oyXcbCkzNXY05IVOfvsHhF9kXKDc2Hx3JTUGS+NTNc=;
        b=iugyoV+wpA8gYatQcoDEWCii9lv6W9KUHmkk6xILB0Hu9MzlirLay+9hlxr7B81I88
         I7HDq3yqeawIc4sYH33M+0ip6gfjEuzq0XKnD1zNxnKmvXidoAjJfmKuhKhabND8au80
         aRaPWI508m8RQlecdFejQLbZ74NE0d9zHEYGxQPsDtd3suvyhuwbP+IdFy8dEzaCWYpY
         JEC+CKbWM8ckL8pbbXZlljUJpp1iWuFtPvAZlRvD3LUCYrfV9iIZ6Ef0ufD2XtW7Ccio
         GYLXffrrNhpEyptvgk0iK7EFAzE3KtIv4A9qSEjR5qeEs3n22BuqIlFul9rqUmGEM69R
         dNtg==
X-Forwarded-Encrypted: i=1; AL+hErGdEyu2Rqz3XSQJop5vuly/66lm1oIpv8TtiJY7/L3r5pk/qvYjcm5+R1FINtZ5TewC6r3nTUWdYBGr1w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGBqONp43NT3gHiOYLTbuYfcvl+5GqGDiv4Mlte+qu/VlnQpWXY
	MKcgNpwgm9PJTfqf9okGzOKO55BouotSpUpuOdNth4t6eB3/YlPGg3L9
X-Gm-Gg: AZFdTZfapf2xlbvL72mMY+aqInhlJm0FzwTI9izxy+S7Sn7Ws01BnTgXbhb5CfmcHHR
	eHZ5PMUUfrp4ogi6z+xLj7X+k5q0QUjdWAkR51hx2IX0qBcVgpHNVcFIUWZV1cDq4XEX2/9T5We
	JIRZpNnFLANkL4EMLaZVYyn7CC9hfjuPXr+2/hZpPUHScgaYD8fyMylP8+Jnv7/7iAu1iU6PqBw
	rou9KR0mMCLAAgWOvNzMB2ghWthZlrZjQSHajZvisSLLzDqHvkxkqafnljJAL1trh0UyqcTPCdc
	w0gCdnZz6cRRAFHBXaM4z04ed5yNVnvXK6Ou7tbAVvJxo5P83mimkXRD4Am7ORCy1MK41y3rO4Y
	dVbJ531mLIOTgY27/izCvxyxmH2AWoFTUyiVUsGK0aSLJp2I4o6XiSnXhShWt9349irhAk4ZJZ7
	1o+2nj3wQYPmeM+nl+qlgDbSJGBhzB0do7gz6dxkRx1w+pLrqc1FPOF1E8ROCigSxNheAA9h7Y4
	mumuJpyVCNXQFCNuGzbGqnUbDfWJxrmOQXg9AMPSP+Rul34ZrnzjoslIBSE7ZdcRRMVot1hoOdn
	3wAtkZo0xAIaHPgD3Mtcqyk6aAc6L1RejQNqO2d2hSQttz/RVzhZV93y2USgpiHzZIceCl4+i9Z
	6+fFnuRmwxqSdU128xU5/Ix5JQcqcjC0wb5CpJ3TCtm8U2OzKCC6hB6iMUkkHL1+26OQXBEZBxO
	HiLKiSmffkrz79BXeKXUIf8Q8hGd8TS6tFasZZ1tLCDucwkFtR0CObbCts1kBiCQsfk8rXk30k6
	Vk=
X-Received: by 2002:a05:6830:681c:b0:861:5b84:4fab with SMTP id 46e09a7af769-866304ac26fmr2046813a34.27.1797533922521;
        Thu, 17 Dec 2026 10:58:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:33 -0700
Subject: [PATCH v15 02/12] serial: 8250: widen RX trigger byte counts to 16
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-2-61903c94db4a@gmail.com>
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

DesignWare UARTs can have 2048-byte FIFOs, with receive thresholds as
large as 2046 bytes. The byte-sized threshold tables, setter argument and
sysfs parser cannot represent these values.

Use u16 for the threshold tables and byte counts throughout the 8250
conversion and sysfs paths, including the uart_port callback interface.
Keep the FCR encoding byte-sized and preserve the existing threshold
selection.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  2 +-
 drivers/tty/serial/8250/8250_port.c   | 10 +++++-----
 include/linux/serial_core.h           |  2 +-
 4 files changed, 8 insertions(+), 8 deletions(-)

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
index 3be75d2da1e0..3b2c3e7b034e 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -258,7 +258,7 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 3bb4cbfef3f9..92710e1ae7b2 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2993,14 +2993,14 @@ static int serial8250_request_port(struct uart_port *port)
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
@@ -3050,7 +3050,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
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
index 59e008a4406b..f2bce9591125 100644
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

