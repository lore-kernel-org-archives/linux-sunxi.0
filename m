Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894645;
	b=ylz/8mrjUM8MexzmmkUg3vZ9i+ZSuc9C2DRCW388u1Xt76knXiPjVrDwRsP6fZ9Dw5Vg
	 8nwMuFJArhcR0633w4Y83TLcVae+hl0FKr60oLPDZgv9FTXbkrzY9HJUD1xXY9qaMw7el
	 BQBjmkKo9YlN15+5G9AvDRQZEzUJ4yz0cp/ZTvpfeukECn7BvTSKnUzpHGJoIUSM7m71p
	 jkhtj4OFinKxtGQ8m6l4BipHhGvLEOkIgTecqshcSXc/5OM8ybjMAuIM6OoRDozi1Mfb0
	 xs47E1s4kYkPhZLfbnDpchuDGR+utRmxzbKjk/MUtyEiROZ5ThNGYpFeqC/IIBBh27w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
	b=OfSKHSuvkQz3sf7U0/Znrv5gzMu3dl6kEPwS/DLEZEaG63xZLwQb8KZy+1AASBGk8/ZP
	 ftXKT6MbQy5mzaGS0QvRQhbYoKIUXQ7/DzhaotKQbDVVIMw/9SQ/wKT278wSSbrT3Kbhf
	 SF6xhIXAv9j3Vk+SwiZrkMA+y2YPcU3tT7DYZudqRVCObe0MBna32ozt/N/ybSHOep8Qx
	 dUTszIqGsovgTdehez48qSkUF80m05rYh0oXH0Zp1RvinFrnKbvHsGVeAi3bfscp134A9
	 xEAk1U+iQgF+RRNqInm73gHUTLcasSsgUnCJy9c1HHpj9wfvrroXVeq5xo679sshkww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zFZuHIG8;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEF260A261B
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 09:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEF260A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zFZuHIG8
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8643e92736eso1017422a34.1
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 01:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894644; x=1797499444; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=zFZuHIG8beHWXcg8q70tPEbD7liEpB1bcowv06aibNYHtVB2rYA8gaUg1bFwTrN3Ox
         +3+53V4zbYY+tsX9OcQdmeeiDyZjTFrOY5Jntrr1f/C+k/w2DF9CfGwmhdARha3PECbZ
         Sz7wsXXKsWULliQHKxstrz9wq8Y8D8PueGhW1nh8lWtPNFMqw+JSLcD6T4cgT7FdG/lg
         Wxxy/8Ba0YmJfqRYSkyPIfwybARC1Au1hQmQT5p1yUCdw5TFCKRqDKa1O+SSmXziO5dj
         EdWk70jtevn22yoNC63TrWwJrFArItXr/medx6/yMhZkn/CkDcwKAaezQYOCWgjJcJ1X
         LtyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894644; x=1797499444;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=qFmqM6PX3hAh3lYS2HfczK3RyO7MRtzwHsl1yJnDu3C+LlXt33S28ac0HEXPj7/Pbt
         T3wUhzTkjFIvBrZN7ObIL7kx+/ChLaIV87EccxBYW+dSlZjnul+839zWo26z7yUDWMYW
         8V61QPnMxcv6S6GeKsuQGQClQk3Lx3XjfOKa32mCZb+sgkjbPlXPR59wTI9mA/GAj2My
         TmXD7H2W54tPd0k0nb0W+63QrGnp/QhdcYkdfNyat9xQDQegfwRV7byHN92MFtQ2YU4J
         9FzaE9KIYrtyMF/D6aeiD/8iAv3a6bjl6uvT4ikiioSpz3NimJzGSF0KtwHKLGFO1JHX
         0wwQ==
X-Forwarded-Encrypted: i=1; AL+hErGEM4pkxpdqjB5gbJsG7pGqbNsTVJiOgOFhHH5dUEoaaiUq2egHFU+Ejg1VOECCsHnYPf9b7PD2nrXpuA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9+DddbH4Vtzpo91EEaX9YMdaMa9FGUL+GIFQ701SIUFWlaKtDJ
	qIGegqOXNPJd/WPhSQ8LFvaKt6Am2uUEkeMbTG1FFGI/Zuz+iOB7I/ky
X-Gm-Gg: AZFdTZfSzFZVETGsFgbqa/YlctLSyIY+K7vqUB4OxjjDRALtbWgUCI80BQ0pUWkSGQU
	McEUAe1qB/uVJdGu+KsOtrv9SIXL6DJZFXfEauTVke6SCseIvmRO0owBD1KdDk96Z1HIc7OxNlr
	XVPuWQdDKgsb9pkHoDZKWIXzsa/0XzEioJN7cDlpKyOS2GAPzmDEtvw8nb+KJ0oXUz0aOa3BkcI
	R56c11fX/hsFG1gwCdHY6iE8VdQ40Dyp1Lk8nABE58dG77noPmaflzRE7T9ukYDhCpGhENXHteJ
	8/VRhP3XKR9o4dBPzXpH68xzdDRf0Wp2ZI9tKuTHa1SFImKd85BTeYSsuB21+/wQkG6x7uSruBn
	VMGeVfnZZSreA9ffTsoofinYcuv2bB9QGZj8YZwv3fNtTrkKSwJPe7iYixISeB4RTKBF9DfPs6D
	xp+TAhQIFHfFmJb8A89vSsiIaYdmgBkNjL/PXRcdvAQhfhi526vm8qGDVj1dRCWYKqmR7ppIsy1
	FK1kGLtl1/IjcCNuA1k0oFfkdPcL6LOmMKbVQ8qfGJJnsH3uSIaCTjT8vto90JxRm5FRX9YCy2q
	NK7kFKocJBuybAB4in8+h02gmDNSUWSZoeklrYb44A7Rjcjieb6zu6VVJZjpg+KJaYyIQ0D2+/J
	PLiv+9r1u0yPjVRY7lZGatwnQC2tai1/Ega+f8gOezTvNV1aL9Vcvv+5Uek08pmu99mGtOmYN6N
	zmvIaP8uF0LCGQv81eQNeNstCZ9DzP1Jr0Y8YC8UFTLlBZkBEUNQ/4Xn3FbHxLhLGcNeHrxJQRy
	ns=
X-Received: by 2002:a05:6830:4492:b0:85c:4897:f2ff with SMTP id 46e09a7af769-8643c3bd64dmr4566989a34.25.1796894644220;
        Thu, 10 Dec 2026 01:24:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:10 -0700
Subject: [PATCH v11 11/11] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-11-fe3dc3b3570c@gmail.com>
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

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index cbaf712afab8..ed1471da648a 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -663,6 +663,21 @@ static int dw8250_setup(struct uart_port *p)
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
+	return dw8250_setup_rxtrig(p);
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -936,8 +951,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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

