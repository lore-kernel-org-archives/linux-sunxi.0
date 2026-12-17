Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533922;
	b=f0o+ykHs8a3pGxW4/nOfefo4sO34FtIkJroni5b7720WSHKOfEZYsalbxry+GZ8cfgyh
	 yVuuspUmfCPLz3xe8RwSAt+y6mmOSoRg/0wdClX1By48Y3R/1Xaz4oAaJS1oTm2PTY1mP
	 FM809J0duPtso2nHMMTqBEHiA8HMhyMSr4S53CfbxL3G+wiwQ/o/hYkH9HHocsvWxGy+O
	 HggDS0EvFS2q96dbM+sjLGOMTyp/tYNpOX9N7CMZIFSnp9W72BVnsXzD16gdYmMVICrwF
	 CvMd4Erj4OFicyOF5eub+nc5jGJySWMI+zrxkaOBK9Fuk98KhxjZwOK3tp6wfy+YH4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
	b=UsL3x+hqA7E0dyvQEbKPic/ISy3cj4NbxUNHoRZ2Gpo6KqG8w5Xk/hfMgaFOxNjt8nv8
	 4q3HX3Afri9If9PjeLFyJUO37UMyIdxLvXmtSogP+TE1PdCB4imYkJKG3G+05LFJnKHxM
	 Jxxpf1XINRc8XLaQrpWqJdcjrUq56GJNaCVtPToHGWLqIyAltNqZCEAjbh7Y7d2tIOVDm
	 knzlAVroDJGH3pON8TjSTurNdFTNJ/YkwY4mcXQdf1lY0+KDvi950G5yn2mAQ+EUjRvHJ
	 3aJzBq8VXY6UrO0X3KPaDgYCpksQIjHdxZ/4mnXLt7Vwi5t/2ljemfpB3unSu2e7jvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1yth5Pw;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45062606A333
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45062606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1yth5Pw
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-70b875f6f1fso987155eaf.2
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533921; x=1798138721; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
        b=D1yth5PwfdM7I0eQ2l2pHKNpn05oOm0wsaj9IRHjM12+Ohw3KUnllHfdbktHb324nb
         6swxbcMJgljKbAB3FX0OHLX+nfhrcEMH95n75VUb+PVTU8iKzz6kza6oFYJUf5uYiZ5x
         ZP9N1xSz2R4qnikYUzd3RO4Ku8ZSamTjXNjc32coY7OSJaX+FFO0AE5U+h464bSlf8Qe
         Q8PbEFNrCSMBAuCQaTedM8rQLrAHQhzaM2HYolsvz0fdhgDWq/Kwl2Hx6XqvyzQgAaHQ
         UE9SkBoCLFmWaz4s1IJ1eQ36xYIGadGep5goAepJBgh0H+WV7elI6buRbZ3fMFPibxvJ
         edGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533921; x=1798138721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
        b=TseMPTFKMyDzj8Fh1+mWbf1LJ7/vTeNoXm3WLCbivFWXdP6j0jst/F6Lb8klhGn9ld
         abbzC7t5wVEZ3uvqF0NOJVPiG1CCaQZfTYTFpoawKUjFbD5exe1Sod5FBksab38DL0EU
         FtylbIboIZTKgzFJAiaNQ62qpGqrWzlpksyYD32ksxLU0dHKdHG3qC7Pu1uje3Z1YUmL
         zeH0uOLp1DGO3YN+aU17ey8PFEncoKLYKZtHi2FYNKcAqATcRDZLPM4w7AFamHV3kpp3
         IzSYHASOZdoQCCWrFlyFH/o7ozdUWhRNlUr85nVtYmqhDpwKgIC7CGunw8J3DwklRc+G
         J6Yg==
X-Forwarded-Encrypted: i=1; AL+hErHN6ndHAuGrQSPElIt1YmeNJ3U8ysBoXmvHecm8S6/XiFXldpv+iU4NgeiF9CHa727KK+JAKMMtBPfjJg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHRss1EQfFQKZq4HL20H0DfXTL0cDeTtSDV2OaYq7I7sk6Xxqfk
	amFI7PHi4E7L9nSjsxK0F90IC9JRZ/LSQvGIMmziJxgpC3haM4id8ceY
X-Gm-Gg: AZFdTZcXkhElUX1PuWPNIm5O9RF1U5qs7hGqDFE7nqwO5vBPQ+YUyNgwNGYKX9CWNQz
	VDqEckhYqbxSzLbGDc96yvLQ2jpmSLnVmLA9r/8u8WT6DSIAUefcIhIB4rv+htBjDZ5sUoD0k5c
	UxMy8bvILz2I4nFayGzhi/XQV6IP2NH7GJdw1Pr4eilqAejHxLCLsezAaaXyyTMQhygVlx/eSae
	1aNdn5h5q8jV2YsIVJQ5ZJ047EQttgiTR2keuCT7t8uSCov++6tjTLNRVQNQ8j3ZGFQm+TpU7Lt
	2RevgeA4bPi21fDJxR/FoFgLol8K/eeJlZkBSWlpAacF/wsZjmy75s9q2sOFAkayLI380llzqIH
	OainL2FFTny4ebLHwDPwn9tIk5ieGgh7etmx/sLQiOYEeGUpnVrBabUckja+3zLpFbuYCDV0PPE
	YSNn+LGrBEKal4Xl9XwEN24VKhttg63ZSH3CrZBd8wm3mA1WHq1iyWKCpPdjkWcnf/L9e9aw8+K
	HV7PPISROYsZ6KcaOhMNIugh8jfXh31DTcR9AqHx6rJwFUYDl6SZnKu09hqPPEKc77BHo7Maq53
	IcekMw3hgJAXCjn2bPgrCxFRuWpbmBXLaRbg1UuEmO3PAeTdVrXFywusU9zRQXl6i6UXdddaoax
	F/vINqPH9ice+r+zl5Cut7SPJv8Q+EJ6APaGTsxzYLYXl1B1vugOLJQpMFJDt/KY+qrUVaLN4MO
	MnbAGOmu5GXtsBQvONjkyhcTOuJfHiBHcWyoVvWVruoJMQCKeRu/DmrlnLLS2RUaG9LRl7+oian
	Lo=
X-Received: by 2002:a05:6820:1393:b0:729:a3d3:96cf with SMTP id 006d021491bc7-729a3d39dbdmr3418eaf.62.1797533921187;
        Thu, 17 Dec 2026 10:58:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:32 -0700
Subject: [PATCH v15 01/12] serial: 8250_dw: select port setup through
 platform data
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-1-61903c94db4a@gmail.com>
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

Select feature discovery and DMA attachment through a platform-data setup
callback. The generic callback probes the optional registers and attaches
DMA when a FIFO size is available. Integrations with a fixed configuration
can supply their own setup before the port is registered. Allow setup to
return an error so integrations can reject invalid configuration before
registration.

Select the DMA setup helper directly for Octeon and MStar MSC313.
Both skip optional-register probing and attach DMA only when a FIFO
size is available. Keep generic setup for devices without matched
platform data.

Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 46 +++++++++++++++++++++++++++++----------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index e4c46d976d7c..eba531b84802 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -71,6 +71,7 @@ struct dw8250_platform_data {
 	u8 ier_mask;
 	u32 cpr_value;
 	unsigned int quirks;
+	int (*setup)(struct uart_port *p);
 };
 
 struct dw8250_data {
@@ -83,7 +84,6 @@ struct dw8250_data {
 	struct clk		*pclk;
 	struct reset_control	*rst;
 
-	unsigned int		skip_autocfg:1;
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
@@ -622,7 +622,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -633,7 +632,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->type = PORT_16550A;
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = 32;
-		data->skip_autocfg = true;
 	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
@@ -666,6 +664,33 @@ static void dw8250_shutdown(struct uart_port *port)
 	d->no_int_count = 0;
 }
 
+static int dw8250_setup_dma(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+
+	/* DMA setup requires a FIFO */
+	if (!p->fifosize)
+		return 0;
+
+	data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
+	data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
+	up->dma = &data->data.dma;
+
+	return 0;
+}
+
+static int dw8250_setup(struct uart_port *p)
+{
+	int ret;
+
+	ret = dw8250_setup_port(p);
+	if (ret)
+		return ret;
+
+	return dw8250_setup_dma(p);
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -800,21 +825,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
-		err = dw8250_setup_port(p);
+	if (data->pdata && data->pdata->setup)
+		err = data->pdata->setup(p);
+	else
+		err = dw8250_setup(p);
 	if (err)
 		return err;
 
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
 
-	/* If we have a valid fifosize, try hooking up DMA */
-	if (p->fifosize) {
-		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
-		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
-		up->dma = &data->data.dma;
-	}
-
 	data->data.uport = serial8250_register_8250_port(up);
 	if (IS_ERR(data->data.uport))
 		return PTR_ERR(data->data.uport);
@@ -897,6 +917,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
@@ -908,6 +929,7 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
 	.usr_reg = MSC313_UART_USR,
 	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {

-- 
2.53.0

