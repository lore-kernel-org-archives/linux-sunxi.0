Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391754;
	b=B0WGjkXYb8iSot42pM88vkHpOoWsGnyq2PEwe6ZXn9hGM3QAUYZLnX/aK8bbxVBtMhdJ
	 5l159/RwcgG4Z31t0XxpvyCuXqlX5DbfRLkXaD2LMywqRtzjGAv98barpCvMWl59vGpTy
	 V/1DTKwglcq/oMk8+FtzVyILgtFtgEsu0jGpTt9HQFxd+vxVswKGDJVVA5ahPurNW8rn/
	 FL3m+7KqrWnwusI7inP+t6UZo+IkH1Fxn/qmJdLdkR7t0uy5MdeMMSKZnkE/xOyixZKoE
	 cIPQccwqA2kNHGw02MIMnji/J0Iyas3glH6T04d7LHe8Q4FEOYWD9qDbMQ7QI++teeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=N+kL1vWd/p86Ad5UbTl6R2Bd8s574ydwH5vNPNkTPIA=;
	b=GwFf5cErQe8WU8Bp4ZFZSVFzglDTQP/u3l+pUnTUvRvFRjHwn1GvMnbDEHcyiKRelRHl
	 CZboiM4zcZjKRQMcbkCikFv/MKnWkcw/Mot7w5uMwKUwNXP5ynYfvMZR5kcrQ+jku/JMF
	 g5ElWM63GFmQcxuKQzzlSLz05eXpNbIkmjbUKjVZpr/79VwHl1BDo0a4lpvYw0xLZivf/
	 60xf23AFpMfgX23W5LqSamvG4zfoSaN4LZraxtwBLb/q6IjOuax04O73Vs5NIpgse0UVx
	 sq42kNAtOxe8M791BCO77uK5xqRjbvi8138Ds7W5wW5XQ5M/sZWCa1Wdubk4/niRFzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6rPZPod;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E9B606A68A
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E9B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6rPZPod
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8651abf0325so886897a34.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391753; x=1797996553; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N+kL1vWd/p86Ad5UbTl6R2Bd8s574ydwH5vNPNkTPIA=;
        b=e6rPZPodMSzvb2JibqRsdMnVxGpfCe+4K+jGWt/0N7H9VmN2N61dTHWSh6LGsvrHpF
         BEC36UJqNmZ0E1PKZptwI8XIJyhAKglWohC0pTILTCgYMJObcgLa4iJe89hS2NejwizJ
         XG3Cc31Mj4c3Gz9bv4I+GT5QmZood5XcfeQwKHaRY/Ymk1H5W+9adYmXj0gY7k75nfoC
         0PnaZXtP8NZtYfI9BXPJe8QLRo5jBfaXUmYX5UVPk38X5P21ywPTl9kqfm5jZSBd/L0o
         KCsrCDaVfducGKKPC7VtZeHhlCfDgLFlSXeGqxgOIUc/lP5clUNpoJMq5Xt0JwfFuhjA
         NXxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391753; x=1797996553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N+kL1vWd/p86Ad5UbTl6R2Bd8s574ydwH5vNPNkTPIA=;
        b=nXvlxS43qrq4um7Yy5rnXC6oWIYcfENnjGUgvehkenU9rNhQivBNzF8Bb1waM6SrB5
         AYjbwsfFb/+eyS2gmmuJawZXmHNa4jhKIbC1d3UopOAPrOhv0fCJuQaBoj090FI1SFdJ
         3n4ueq8MPHW5fU7tvgTpCd8Uz/lUeHyFcYisXbgVc1MYJUBL/o+JMIfE7+XgCopo0MwJ
         M0mEPObMm6XVDBIYhPWoapB63HdPF08/7mptGFNmvZ1mZLPTg0DhDEE4KqolexoFr/Ab
         G70ROKR86jzJIbm2MdKrx53cfQR+mnyNuXjmTUSh/fpOQVgtZb0aJFzZRClHV4Gn84C9
         RzVA==
X-Forwarded-Encrypted: i=1; AL+hErH9CZMx+dHw4yM6+tSMfdeSW6ZwdkTRkEmWv7ciPU0M4y6YPVHPBdWsd9iWcZ7xeoj/B+fI47HcwQ8Ljw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEaM6sMSpOxeYF8DKleh+O14Pn8SQ8IpCkdYlji1CkEXUeDFx74
	M0Pp8LL9ndj3Em4EpSWIzXLZgrtlSquTdFLiGsGrbxstdnWF7cxiUiV8
X-Gm-Gg: AZFdTZeFyF826lENKAjx65P+N7mr5BPmRkArghhftat0ZYn0kCLWgsengzh2P1E+F05
	ufkNfSnIV6JfidvzHY54emyD+r0ez/pVi9moMX1YMR6M2KnJ05nvvM6a6p5QaAr7R1sPN3kS4IO
	T9Ahp5atAcSAnPv6hBRIVyn11lRVUc4ZL/O2mhNCDI/vp4ntkFMhZh+P0htM+7kozRJ0zU3f1jP
	oaXiLwcLc22C3ePCYvnJxTRm9Y5ChsZlA904Bbp457K/S8XTpFT0Ro9g0U706sFrik8U6bw10sP
	frdQxwzFYbcS8XvuWj30tmoL+T0MuGTJTIEB00bZxr5cq4NeS19gPqA+TlzDM5rjOmUnkdDecAg
	d0VwkAm0hkwPCuy7bq4NSNfyCpm31cmHLZ/EOMlegVmujk7mRceNcOEjmqgZpmH68acRr+TqblZ
	SWsZstpa/pnp7CTRxBYd2w333nIx352tv9ROrsMYX5GSlJLYEDsioYara1qIYS46xlQQO2x1bFw
	uTzJRlPY1tB4tsSjIwOPJpsmdv7bkLJuQKIB7q05eUVdIlhe0+Tmvl5RrfO9zn6WdLZs5tz5S5N
	6QyCc3SfQx8v2JggVPVeaEdsmrPsiU39YFevmGakAvoymRQutuh6WiaFGqH64YlSHTjL6G4LNLf
	RMTOATxbOnz0EKgwnY7G2lZwCiaFqQxetmm3x+n93EJHj1EN3ANVHLug7uDrjxxDYXMH3nFa4sT
	oT17RBpYmdIidjhFXosSJ1qbmV25edODknVPDj4ewVgjce6Pf6hmEJC5GjmRzxmJk4cZ5JLXeOZ
	lo=
X-Received: by 2002:a05:6830:438c:b0:862:c6cb:2e1d with SMTP id 46e09a7af769-8661cf25445mr701455a34.18.1797391752921;
        Tue, 15 Dec 2026 19:29:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:02 -0700
Subject: [PATCH v14 05/13] serial: 8250: widen RX trigger byte counts to 16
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-5-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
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
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 7c337a03ef4b..1da89dece800 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -70,7 +70,7 @@ struct serial8250_config {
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

