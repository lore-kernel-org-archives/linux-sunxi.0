Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237748;
	b=d2AxjvuMR6/3qqBFOElBUUttRuhIYrvAQz1e5a+p9LQ+lyLZq7n38XQHZFv/QFK+tGI/
	 ii9RiwYE7sBxHTMUHkVX5ulSWPKKfJgHWKgEYU7L3wivQzfWume93VnEgTyokdyCFDcpR
	 EXUpEYe5bcfzcUZxb/MmtAyMICpDVLXSL3MXnLckAaXxZMUn2VPD2kODEJTXz0NWTLPP+
	 7yO3EcRAqMjP2+t4adAiakWd+RoGVjeXKJLRe6l/keLr6gIf7yS/wD3+vlzGoiI5f9/tY
	 DN1NDRFlGSRyw5Mk9FMoJ3Bd/vNZdLJp8xhXQj3zlwYGnBjiLinGAWI8tRH9Wtot2uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
	b=pPzOOkx0V1CWVEN0erB+UH63kXHpKmp8SG5OrbQEV3qypvrYr3WJduqfRtXNF/PCivNO
	 u+hM9NUuqswEDok4M1BZEI3CI8SmbKmEM7uGlzox7A+9oPuTtrTU35sG7cJX7Hhz3eUKm
	 qFQPg4nrTlCSmm01ScuQEUvWiIpIBj2h3YjIx9rNHRiIQaBzVsyFcyMXmJd8qcyfHc5YO
	 JAz2DReX8c4FjMVlw3zJtHIixExinq6lxOJ3WkTH/OiM+aYOVPiPMppSe5E5KpjzGgtkN
	 obhJav3Bt9tiFNVfrLxIAOCPJfKRIvLdjPr7LAVCpH11el8wkJUohTTWqC03fT1YUUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJovxRlE;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8007C606A697
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8007C606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJovxRlE
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-48ed0b68895so1780439fac.1
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237747; x=1797842547; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=uJovxRlEymDiszUVHwZrcsYCIACe302oaMtaeaQsIadmJaK4CF+WUd7+QXz2jTV8gF
         4YgT1l6HbNtJcxiteFgKbWLzPSdcV1o2LoM738JyxKHoI3j6UYQ0w5Vc8qrH/cUBON9Y
         8N8BxB7Y8OgdbJ2FtM5ZJ8imrWp9m2oTjRten0BpqudBCnH2wVW89XwRgfz/xoZNgNoD
         a4Nr6F22gtZcGvg61+6OdLkZ5lP+Y4VHoIvQ/L1JvemcyEd2rQeNE9BR69Wb/IHp+eQY
         1V6v6/OXH7KBMG7+3lxk7ib3J9xNwjl9y8GgzME5Jyj0qNhpu+rIDvvBg8E7+JR0QwlH
         2lGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237747; x=1797842547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=VrFhA2Dv0a4qjXlvL2JznfzxTiPUZNcjjr8OYlGGfnyUAZQBaDX4d3GvWaY2tecssh
         GiC3CSTcQHCtJsuvhyeXaHHZkTcwS3JC4GXeFb6IjbB9XEdRpX3Y4hOE/6tKOwzRE6Vs
         ARHyaEVsWxNRuToUo7RMLxewehWDO9+vZd9iJTadiAfLp/3EZm393El+p5vXrdTA5nl9
         pzVgF/a1BH+jMU7kL7skvNnF4N08jIAB8D9/f/X+QjgHY+adHuFrO+kiMNndSCHTr8Gi
         sFr4C3r7HHAt9mBKJ7CNyEbwyRI4HROkZ8ErQkDtu1vJqYeMAfwJYcV/356WxkNbX3X+
         50KQ==
X-Forwarded-Encrypted: i=1; AL+hErEDGi/atKd3dhVUAVIeF58PevPsoFuakmyLrQYFpDKAg+Zbt2HvUdghA0G9anA+TSf0J414jAE7dDZKzA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8yJ++RdoTYawVMonTFD4pmMb7UOIlK/Tr/4NJo/onZO/Ug2lXi
	rEaAtSHHIgvn/28VtpPaHCKP3oRBN6Pb3vXwIhO9SFMIDWAkIIdHhnmF
X-Gm-Gg: AZFdTZfkOk7aoaus1bQn3xUl8gs0eiiCmTjtU7N+DGxLu1e5cMDgOrKvgIjZcAMOR1U
	P9g8rfNcgWT0GnzSipWYVVZ/GXltmQJNeGNY6AjzNCNt1AwKVOxrEL/pC3V9ZMxdCBWbOrL8ia6
	7ylafKJg6omXl6tk74E4Q1NDz6vDtoMwx2leYtAly+RYk44V7siuPuABCTLaG8MLrreThEJRXUN
	kZlWu1cR3XXvPhOj0MrAvaFBKSRxG8v9d3nk/P4Mn/8/iyx8n+uEBziDVHodVwTplq3oWlQl/dG
	850g17N9YPzbaZ9tlS5yTPDAi/ZgM6/renVqcUni4KQfCI3cgSrlbE6hkiwZ6M0qoH4hBFmaDYt
	v7Ofzl5efQRYK44Eo9Gw2Cb/JJ1tcio2wMQgDvGf9gxxLiW9z2GmchBNqmrfKBF5ZJBQ0SSel0b
	D1iFnWwxYpbft8wZBDQ2hfgtcOYQS0W5k7Sul+Hw692ma7g6AaC4boSJINgcTI673tLuD3eyQIt
	bOcyAeEdWT4sHKb1y9D3+6OIqXWhoY85CMVv1G7KVpZULMsLsSdvSqdeu3V3vql7hs/dFX/44Q+
	wZGHVWIdwXY6ORBXBpbeZMRixjaicrqz4Zvqm9zZ8poqiscJAtYAcrb0NBonevsFXhqprCgFvsM
	t1iV4HhCLW0zc5J0oMdN+zESTwvtREwgOMtMQoKnuqPwAE3ZpyNn6t+RqwsS/tlwLM1si3s7Mgz
	cTM0hn/bglsCd7YUCAeGp3HmIpoyrkvP1UqOfU8PH19qwwG0hRF/DYByHogQSbK31nJcju+skPU
	I/i
X-Received: by 2002:a05:6820:1341:b0:716:c870:7eeb with SMTP id 006d021491bc7-71c5fcbf44dmr6496073eaf.82.1797237747468;
        Mon, 14 Dec 2026 00:42:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:18 -0700
Subject: [PATCH v13 03/12] serial: 8250_dw: select port setup through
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-3-e5ffcdff34d8@gmail.com>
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

Select feature discovery and DMA attachment through a platform-data setup
callback. The generic callback probes the optional registers and attaches
DMA when a FIFO size is available. Integrations with a fixed configuration
can supply their own setup before the port is registered. Allow setup to
return an error so integrations can reject invalid configuration before
registration.

Replace skip_autocfg with the Octeon setup selection. Octeon is a 64-bit
platform and continues to skip optional-register probing while preserving
its existing conditional DMA attachment. Select the DMA setup helper
directly for this integration. Keep generic setup for devices without
matched platform data as well.

Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 44 +++++++++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 7d2920106f58..a20adb38e046 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -64,6 +64,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
 	unsigned int quirks;
+	int (*setup)(struct uart_port *p);
 };
 
 struct dw8250_data {
@@ -76,7 +77,6 @@ struct dw8250_data {
 	struct clk		*pclk;
 	struct reset_control	*rst;
 
-	unsigned int		skip_autocfg:1;
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
@@ -596,7 +596,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -631,6 +630,33 @@ static void dw8250_shutdown(struct uart_port *port)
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
@@ -765,21 +791,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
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
@@ -862,6 +883,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

