Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237761;
	b=O2tPRfNBEgVv0GjnfBsx6aXrk60pOvETdqQC6r9xUcUcqveYQwoePbd/x+urlkxhNA1N
	 NhFuWwJJ/lBQLR8hlqcUA+ep2phi2TcJND8VWQ+sQphjbqf5UJz/o8hhRb5sE4mvurGDs
	 GdNmG+7IWjVp+MlWrBvTq57A13l4OuoPBU9qddg3K4pDm82zD+ZRpzTY9n6bcVHTBwyW3
	 ruVfEau+fwI7MkSEEdr1K6tQuvrG//cPAiopHeEewcmZ5GBG8w7uqjW+HfKT5ImrAJ7NC
	 qTC2r2cCEp/CPrUX145qzRQvbf6UJmZic5mPksiWmr6WljUBRZ9yRnNwG7Ttjnqy0eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
	b=orXxIj549iAmaEC7cNZZnHPp8y4ijHP/uWuK1rJuVgAmzLWCR2ILIsTVfaLWWzSuDbjm
	 bM09dPu9iqsd6+AezJOr93uloYrKhZ000hM+tgtwfpU47F/3vW7JrGfJCf9kG2tooskYZ
	 t63oUGA2eh5Op/8HH9Ty+zLoUsf5JGCYfMrcik6ccEuDuSjd0n7I1gzezcRAqkcHv01V5
	 Xw0/R1yOD1IkiO4pNg5q0n2ZoO+e44nQ80gWyksEknJpvjhk4n+PXFp3KVWoCl9ZCTsc8
	 6IagvjjwnmyrTA0PMw+GrixawdWSRc8yxR9gP7BR7bT0fOpAVm3pwNhqNDzEGkclulg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HkbHw4h;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1310606A33C
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1310606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HkbHw4h
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86428dfb8a9so1721994a34.0
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237759; x=1797842559; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
        b=0HkbHw4hFkH30cEfI+f5/QEs53MDzWYPE8iSHGZBsScgzuJA0KAN2BLtBvbF/hyWza
         DxNL6lEfVHM2lvdBhH3OUCGPgz+dko5+tNM7pYlOZO5M2bUP4FIoCKq45bIyJy9RMsIA
         Hy30Oh6YFZdwP/5Y25eFkBGK3t9qJ9hk2t+gE1cqrPVhIjVvzq/76V0ogr5FjNrOJp2w
         PKoX8AqSZFHSlgeBDsPAERJUVjexuXWDIjh/+/WfgT1WZ/uQLSZ4xli9Olq4z80hSNQ5
         ZIYFB32edtl10dnVBnwUOQjOPVO5YNJ/IZMOL6KBItz6o4c40ldQc0MIQqjLE83LaL4d
         h+cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237759; x=1797842559;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
        b=P1kd1Nvz3MS6t+l1axBkIm6Y/CNX1UCMss2vdbBMIJ844VQ8BrYRJ1LxOlVNQQq1VY
         a8Vo78Eq27GGKIlOoa8zpQJbLbewiNjX2i1JrNfCXTipnw0B1x0L+2+k09rze/ff1Ww6
         KdCfaLOEKzU9Q9JrXfDJsB/eOD+KRUc+Mmt1zzoqbJAt5q2eXSxq3duCg4EgP9qgxNEu
         XS3w0ge5unlX9HyMRoY7T72LSIEgC+EbrCP13HQCXl1uZgum+PZAiZTjWuuhc9Hm+4YY
         UC4yJ0zoQo9/I3csp/fSCIdUOviXlc2bueAR1rK6DKoEUNKMi7W7kQbIl2/Ks5mMgO1i
         OyPg==
X-Forwarded-Encrypted: i=1; AL+hErE9kgVsIFe4GSsd/8gl5hqyOKn+n4xzvZt4P92kc8m+o1DJDpYWooapFdQqqnYValF5+IAbP9nHBnQ8NQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+bss4b/JOjJ8x7W6RQQW/lMqgAaDx6aEBW5RLL3SkonpXmv1jK
	t8YAmaHw/OBG1LNh6vSqbfFEJrSESCD+zdA78aDFIsxsSj8LSogBZgvN
X-Gm-Gg: AZFdTZcQCl1Y5NoUvdZSU1v9FNehRhMUlWaItWk1Ax8wOVQrjQGosfvbdEVUHeEjfV7
	kDoJL6/Q7gPCDAlGBMolMcelFELErIcpX/GZTmQ8wrntHjZNm9EKup4xMBzT1a44a1Kr6Kn2J8+
	HEOw17IuabiLzJU2pf1gyQRlhJMtFW8mhgGugKNkyepLXhVWlKy7HjNzHxnu+NzOcD9BrmRvU9Q
	d0dlQVkizjCyFFSDGoGim8C7RO/SlH3/yyCxKircS4Z33nCJD34qCHfmxL/56b7hGj7PfBwMC6N
	A5QGqbi8xsz29gWsU/gKEQjEnfadpB/42ERR3W4wA4j3tMQqJcf53BfbcvxMs4AmPQMoqpQ6p9c
	+D4twRbFeZAQaGIO79oS9Odh+MZZUyoeVXPp6ZxLPKhXVuLSePhfQL64expQ6cx+JSyI24AkriP
	YWULY5/1I5dcz5/20iujgNCfXNRzjvhv4LKj+hLvyNo7i7yDFvRqqsMYFB4YG1hWvjSpmAbbvNf
	9VWTPFWy8csbABraXwrS0ZaO9FkaRkfznwrRfEob5Tq/JdcM3aAmPv81vn5A8XWaEqbjKBAdtYD
	O9bEX+9Sh6MPjLoGBWlDic5YzMYUzcRCDXyKp43A1QRnT4gYznu2N4Y7zx6gpkYwRGQR+y/Su05
	WS5ouGvfqBYaa7joxPjHir6eHEC1FqBnnRP4c2yNRY7KEBkR3sFHTwhT+sVKpCjoUdrt9wyoqeN
	9kfVRlTHdFIFutBoUnA+HUj9I08iFTikwu1PdB9Wln/NIvoNUkEt/93MREyL97NKRs5NxR6rzXP
	3sq
X-Received: by 2002:a05:6820:290f:b0:71b:8238:4e19 with SMTP id 006d021491bc7-71c621f19fdmr5813679eaf.5.1797237759580;
        Mon, 14 Dec 2026 00:42:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:27 -0700
Subject: [PATCH v13 12/12] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-12-e5ffcdff34d8@gmail.com>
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
index 4cbcb58cda43..88812607ce0d 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -668,6 +668,28 @@ static int dw8250_setup(struct uart_port *p)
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
@@ -948,8 +970,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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

