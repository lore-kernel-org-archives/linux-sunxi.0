Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237747;
	b=mzsodlqjHnVAORFHoozABWv94QKkQDpvh8nQJLMfy73vIHMWXl6ORU9MsazJkVSG7yen
	 h39+eEhT5JmWluan5OY22cugaMj1a3Cn8CH10N+/hgPZ3/HdKdnw83JAspPfeNLUDk9uZ
	 0t5G3faL6+VYKnGFM1bpRJJxJeAdWwQ6/PSql0LuQd3kvrG8XHfvzY8SJCA2ImPhEJERi
	 G1vmnS7xxeZqqcr9xbikPS8ywCKq6Vbilb4yEkVcmW45iluQVlseFo09uruhUVO9k/1WS
	 wv4f1kvKrA6k2HRsugIEPREpjHjlaJSqgEZSdybUG6e0QrY271500phUPyuADhqFy2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
	b=Qb0vW1g32NMV69loxmtj5CcwfEIz/vYE0xnNHhuJLulXipMWJgcYjrD90Y3HdL7T0im5
	 vSoHUBtvYw+vuupnyh9dFlAj8+FYP5gf2Iz54yLRqktfZK2eVqqIkTXkkGH/4caMdOjB/
	 7Y8q87fDXGRCB4MyediN4GlLvnMRUbjfQEqrPLGqNkzJueGU3r+OLGzkVH4muNpQdc3mv
	 4GO4GdcQHbVjJDcndkhEk4AhZTDWWSnKbTHpV1IfV6i4I+baSCZ2IhWqPvKpzhA61yeKr
	 4ZndG3GSB8R+Z8Jmy06geZiiBtFk/8BN4mpADL9Qf7Tav/m/R1fEeziTvE9F5NEE1IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3krN3DU;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA51606A687
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA51606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3krN3DU
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4932b13c4ccso1828858fac.3
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237746; x=1797842546; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=K3krN3DUQ8b0Z7ZDNyJ6fZDdCJaeKnA44V3HyBas4XWGUBCYB81GmNgzcBABQZmW9Y
         D5V+tDSuTLvUb55pE+LoXrBMqyXdc48VqQffrz2Ne95PC2s1JbiJsIczrcbKxTwuCBR3
         8Hl72OMNfYlKj9cnb0ZF64BIZzJfKEg4tx/rXLYfQTvAmtt2w+52bwsHoMXmJZz3xsrg
         8nQveBLvEv29DWkjOUSqNv/n3DDxW1GZuQbpOTQuPaNZfkljruKIcycV00NLBYxUBrKU
         2GXc6zydrtUqCyxOEN+WQdwD1QfJVvEh5Es4d3dWh+p9A7K+uoyovjiksKtHbTY2lAC4
         f0WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237746; x=1797842546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=OjVPivR+dDuhLwfua7f0rhjhhAFVi1f+q0BLdoChEAic1FW0KI+DRg/qltEClD6Oe7
         hDLS5C1BKIpRx/3rEHDqPE6fXu2p5HAtNN/yFRN8apS/I5NMPYlrrVDshOoLkzTm7o+L
         sxjZmnoNg9f02Luorll4FseEAmoPv0A0OWVukthlGjMV2Dy95cNKVnltSJgL44NyJ25/
         j+6GPCf19YF0zckkjunEeUKfO1tqQBPm82/kU3r3JPfMcEw7yKMrHsE6NxmhDXdxu14P
         jJiIBMUkyeUPDftBNKFNXR/7KnAyIf6ixj9UeRSfIRVHZywA2V7tbVCGFjh+dKNl4/qM
         0ABg==
X-Forwarded-Encrypted: i=1; AL+hErED/VsCKO4v7LK053CgSLEgRczCuQoZ+bADysVpi/TM1yxjRtNWnltEI17m9xsrmGt+V46VTN3SFXBGcw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/jyctnCBKYWzznx+Ie4AACzyRfJw6DGNiVPuaeptMzydnY0RjG
	2vtCHmNe4DZcnOffcjg8GhcAueLCMn//TdTKBVrqTWSeRV5XO8nyejem
X-Gm-Gg: AZFdTZe/TApq6ah9F0NiXaPy2UPL1l6qg5ha055/P8ajgdGqFKDtHn1tsjAphjZ6qsS
	3bIg91e9z7O3a9fXA0P48hR3/s3s2vf/4lZvPCAN0oLh6mHInIuTYnmrk04bPePPWugNmUJ3rOY
	yZHKAywML4R4q+4pLMwSx3PzoSlzsrWJn+nEUyxStp787E8/I8GGbLpDVBy0xrRZLbW5Z17oh4/
	Owaf1stBSbTl59vFijsNvA0beHiw4hsGJZSeOnDHGzir+ZPICWXCBtAq0+9aoGsYuv6Yklsi3J2
	0w8ZZszNqeBq49zJ++Rne1Eq+I0m3oNexddMp5+klIk2cduV52Vk/0t8tMWf433MgUoRhG4dreZ
	sSqWHNW9R6Fg8OtccxEDMcj4zkAXuxH+5SWNAED2mwljidY+TydA3DV9532MBMLOJNGa/syBh+7
	UYr9tQ54lGJuLt7TVw1pJNSDM2mddDK+jGm4Gt2vHK/hL7Z6V9mQhW9fGMpjNX3CmMoDBbYNj0s
	JEB8ylM8/Z0NlKGHl5R2RPjt9k4W2nI26wjc4iu7RM6A/r9B3yTv8yw3qy4EL+YNE+RpRZkEFvC
	oWh6BgcUihQFiH65Bx7rHwYwMltV3y+CQoaCV+2FNnZJM/27sTHO34c/oUA+R8MRfMsccoympKe
	X9kyraAzBtQ4Yqbg6MzHxOPVm/DIPJSkJ1f1eK/vd0lZYY1Gt4mSOsYkRi5XL527vEh1hzR0y84
	7C5h7toOkDMfcog+7A/10e8jPGL+p3Iu/hI/+psf3X1/Uz8f52qBsvZbmFwhqhqwS5gmbPZRKCk
	pLj
X-Received: by 2002:a05:6820:150b:b0:71a:fb0f:810c with SMTP id 006d021491bc7-71c623d19d4mr5821446eaf.63.1797237746331;
        Mon, 14 Dec 2026 00:42:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:17 -0700
Subject: [PATCH v13 02/12] serial: 8250_dw: allow port setup to report
 errors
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-2-e5ffcdff34d8@gmail.com>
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

Return a status from dw8250_setup_port() and propagate failures through
the DW and LPSS probe paths before registering the UART. Use the existing
LPSS cleanup path to release board resources and IRQ vectors on failure.

Keep the current setup behavior by returning zero on both successful
paths. This separates error propagation from the configuration validation
that will use it.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 4 +++-
 drivers/tty/serial/8250/8250_dwlib.c | 6 ++++--
 drivers/tty/serial/8250/8250_dwlib.h | 2 +-
 drivers/tty/serial/8250/8250_lpss.c  | 4 +++-
 4 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index e9bb1df45e33..7d2920106f58 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -766,7 +766,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	dw8250_setup_dma_filter(p, data);
 
 	if (!data->skip_autocfg)
-		dw8250_setup_port(p);
+		err = dw8250_setup_port(p);
+	if (err)
+		return err;
 
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 91b3607b64e6..4a06dec6e263 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -208,7 +208,7 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
-void dw8250_setup_port(struct uart_port *p)
+int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
@@ -250,7 +250,7 @@ void dw8250_setup_port(struct uart_port *p)
 		dev_dbg(p->dev, "CPR is not available, using 0x%08x instead\n", reg);
 	}
 	if (!reg)
-		return;
+		return 0;
 
 	/* Select the type based on FIFO */
 	if (reg & DW_UART_CPR_FIFO_MODE) {
@@ -270,5 +270,7 @@ void dw8250_setup_port(struct uart_port *p)
 		pd->srbr = DW_UART_SRBR_0;
 	else
 		pd->srbr = UART_RX;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dw8250_setup_port);
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 7191cabfb086..4d32651956ab 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -100,7 +100,7 @@ struct dw8250_port_data {
 unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
-void dw8250_setup_port(struct uart_port *p);
+int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)
 {
diff --git a/drivers/tty/serial/8250/8250_lpss.c b/drivers/tty/serial/8250/8250_lpss.c
index fc9ac24340e6..db8b685b77db 100644
--- a/drivers/tty/serial/8250/8250_lpss.c
+++ b/drivers/tty/serial/8250/8250_lpss.c
@@ -353,7 +353,9 @@ static int lpss8250_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		return ret;
 
-	dw8250_setup_port(&uart.port);
+	ret = dw8250_setup_port(&uart.port);
+	if (ret)
+		goto err_exit;
 
 	ret = lpss8250_dma_setup(lpss, &uart);
 	if (ret)

-- 
2.53.0

