Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391763;
	b=iI9XmicdKWN83DsS7GDhu85K2kzz5G7dYlUAPyotrH0nvh1gYsI6LwZPz6g3v9Umi44V
	 sTVV7E5bWZ65+VNzfZ+/tAmTs7VKOHeBpBzLSBI2CG/9OON26LZlEx5/yLqd/lqApXh4a
	 vKqFrfx68P2abMB8HdjNZes3Z8wfQZ10RcY6FkWf9GEpWHO6cVccXo6vvdObrmLPZQ510
	 QGB98GM7/dIGEQK+SXcW6w7HWCspniEvEgIif9OBazqJD/V/ycNmiBt/2JvyV+u1/GfoH
	 C5li3g54szwDf6Tt67ISsEfO5EbD4eoxMKoUEtnCA2DnkLBwWK3RhTBhe9GeTrUan3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
	b=yEyTyP09nUsrrXqpS6dkZx8yTRxZsK6AUqP424AOHm5fPptCBumoHev0a3pAgD50A6/S
	 H6fCPUFEbWZLL0/n4oExFdiL8MKa7HPC1MhD1b6+0P96Hztt8jk5eF7pL2zXRxB+GngeO
	 ztpRfgFNrTCHaZf8kmco5ceucCD3M9qUqkml0sCRvuBBJFzDYIe5QLvn63Bmbgp5uYzMs
	 cPQp57/SY+AtmS9jY/64//F+ypjnFqjviGMNrJYGMkGguER7bJkNwdL7lI+5Ocm3CEK7b
	 KuQit4ZAb1RU0RSJF3x/005GQHr56akWwfDCkVz7Vf2ZNV0YIqK42a6iE15iCJkNCcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBlZwS6t;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC139606A69B
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC139606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBlZwS6t
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8652e4a214bso1226000a34.0
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391762; x=1797996562; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
        b=TBlZwS6tOV9gDIRMJbmPR3le90mmQ/S4PGKdmJYapYbIje8ly8KGRSg9Zu83OCwC+o
         fgPmy9P2Ngp94gtMsUoWUmtNYpEK+CN3RhdJacLneBcl4DPFMKSnEWZDxdnvOUHJWuSS
         AunAFGpu4Fidu3c46rLFsUrNcGA0ocM2F5SXRdSZE0EPiFwCEw5qdRDmvqSWdwjKO2Eb
         2kv2scYLlviARxV77l0P7mgHTPusli3aVen8bW7FPLdwdn92rqEEmp5ET9Zw4o7QUXmV
         6xPYTbouXaeZOSgQvaW177J/HCMXqYojPinB0EeRC5slej1xz0FN6+xJ3ZQsaTeagGYk
         ixXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391762; x=1797996562;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
        b=SxS2bD4EnzuU66vixTrMqycWZ+F0uHwfK86uVaJfGuyaFPBpukOIPDuAQ+Uh/2wgAF
         4wqg/vccwgzZHgSxGi61DpWdY6ouBMEli7gO5DQpdZvVyGLMgp08eDQcwWNShDucMUpX
         hw2z9gu3CuBT6k6Nx0penfUjqTStK2QqyLE7CPkeT28sxbCkFfKiIGOzeJPgtmQ+z0+1
         bWfs7/lXpmL4qJnHFmd9wkaL2clvT2Sz/cwPiLRo6A3cHbf2nGJ0eR5D19VKzXmyHI6n
         v98K+zyYCK1wZ+W+yUiukzRriofr2agmXPHdAHFyEN+UBQtCIACwRgqBcZ6r+D8prOm6
         Hlfg==
X-Forwarded-Encrypted: i=1; AL+hErEYsYg7+wdbE1FGC1DRMwqgAO/PbB/K5acZKGvAEi9QnDj7DdM3nEjgBqX6PX42jpyQRNSPhiGsLlS+FQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFVDhz2nn3b1uFTmWB2H1Gg1otCJEue1WCOtca69e8ZIwOxEJl+
	MvsnuEk6wgCP1kMNzrrE4efbP2SNH6FdKOskiSX4dyr/04XZ6lvsQxZp
X-Gm-Gg: AZFdTZdJfhE1MyDjGiYTaHBJ8GMKJXLtWMqSFi+4pYPn+B0yYCUL7xG/2nKC3aIGuNs
	X2gLaO+EB8mYaQ6K5N1XqwhRqzJFRp8Qa6n7xbo3/dVcayH5A69j07yiJhVRSVk5EJMrrLZxEOi
	+vC7C201Y6bdbnq84GH+N798++Dz7jORUoEbYbh8FCS0kb8MLE9JqqcjdXhhskFEDDVrLjHnDq2
	/lRhrJhMoA/LBJBV2TNHsvtlzk+Hr0lBAvv3jmr8+4mlXEzX9N/P8WutIg1oiRKzc1YDB506BiA
	F6Bf8auLjt8EW0FqYfxs2fL5CkRHlZADyjDECstZKlRb74UkdYfwMTngd6YoNsJ97tM4W5lOPqK
	gqHrbynvPwg7CCt3pRbK08a2ZoE0vEqHtOB7l+hjpfj4QQqEpQpcV470VCcFU1qIdPiZfReH2Mw
	SX/bg5ZTf6qeoMGp6S2MdAd58V/nfhPt02rsEFPfswozZXv2E1TUnb6RtpLgMrLJutT2lmbmeoS
	yh2ANH35+ydJ4+/bQA1xJc3faig/3vBjxUprzSjCV4LfBxWIjTi3/7pwpgJ6GHSoTf4GgtA1xbn
	AoZfnj1LyqU8xdbz/rXGu9jbNUHVHFYpVkD8ypm5ZSRGdFcXw5+RHuezp6v5YNBk66IU26FfbJv
	QVpZou2Rz6IZChImDOUhUM0NNjr1enVMILdLNDfE9KWMEGAgkkH8Dc/rC5NAi623UO44rHL4i7D
	1YqfGTN5fbQSKhL+5OiwXZKVTUNiYF9XCo9d+l5peHZgX6rNs4+1KFs7Kz/h4QXgg5oLJu/Kxl1
	/U=
X-Received: by 2002:a05:6830:a8b:b0:866:14ff:2619 with SMTP id 46e09a7af769-8661d618b97mr465283a34.17.1797391761834;
        Tue, 15 Dec 2026 19:29:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:10 -0700
Subject: [PATCH v14 13/13] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-13-5236b215cfdb@gmail.com>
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

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Firmware can supply a depth for which a trigger would be zero or too
large for the table. Keep accepting such ports as before and skip the
optional trigger controls rather than failing UART registration.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 4937b87683cd..1c953b7520aa 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -737,6 +737,28 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	/* Keep the port usable even if its firmware depth precludes rx_trig_bytes. */
+	ret = dw8250_setup_rxtrig(p);
+	if (ret == -EINVAL) {
+		dev_warn(p->dev, "Skipping RX triggers for FIFO size %u\n", p->fifosize);
+		return 0;
+	}
+
+	return ret;
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -1017,8 +1039,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

