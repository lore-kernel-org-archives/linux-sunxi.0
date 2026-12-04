Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380150;
	b=rfCr4m5Akf1eFn4bqjztKGHc3kPm0L3XvSuiFTzzmUYIIOFS6CWgdqBOYE/X/ciaIvus
	 bViIZdka8q+GwRwDxlvDIFvannF7xGtLysocRHKIEM9S+EsIVZB2+gkpePLGCU3i6gh77
	 9JnLrkzmuvwReJ69+iw5fbwi24r+4WsbvikXydqEyYDnCkX/EcCvXWFdmjJKSL8gaIkkI
	 EcksDHnAMZSJCW/Hn936JiChvdIHb/Lyz/pbN8QgewAKzypr0Mvf3fg8M7mYh9Fjd/yoR
	 fIx1Y8TSr3phrZQLFC880z4i8znnY79t+BktQ0AphQ60R302bx1SvFJgsUqxEikb+2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
	b=22CJmWA4y7KKzyXwsJSf0802io4RCM4Rt7v4Wvg4MkqbFp2POZl1Yct0Vj5mnlYSQVkf
	 YQUU19xMd1H6MhX6CaOjzncNm/2oRJQGVjtr24/hiGXolSp6npoMUgutuY/ZOCtoQSMZE
	 yyuNZHHk6xIo7AfBy9qtHfeWIBMekWev6T4+kmjWF0OI4wtqO3FTqI72mBocwTKPRygB4
	 1KXnu7GF/KdlxOU/JM4IxqYXWnl96NdAVNb4BzB+TIQsEfCA1oxw8qtMhtbzsmqJAAdE5
	 DYC1/QX27Mrjz8IQlmOTCRTTmI7YsUFeLdvfpb+V/vgRi1qpVmbZWUaIJfrHUyRuKDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RielfzpW;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D06D606A337
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D06D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RielfzpW
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-862b090e3c3so413746a34.2
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380148; x=1796984948; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=RielfzpWJQ9ZyxoxiA4ST+3GLbDoaMX7XLJ7rSvLS2Yidq7bgWbSAIhNGOgILLkrZU
         0roFE92nRJxZ+ky3+NhJw1D0RpeONNP6DTrWIix/cuX93gKTTLOTcfVukdH4vF2WT1LY
         0bl8f5o49YsbMau+w52BpXhAtVM1ashCMCI0qxNmuVVq03/EJ3NWtHLwhJwBcdpzafl0
         jgSCEnlZizIYtz/pQiVjSu9TGj+5A+QC82NwXvjGAgMhISoTWG/GiXfUxOFTbBoQQ01q
         2GKGD+IZtzWund3URQUWZ6mhYJiWCd6GmdAHMKA+R87INmzpvNhyS/dQESB6RngrG1KI
         uZWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380148; x=1796984948;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=1clVi07EM5bpCozo2M7MyZBqYTT6hQ6W6LXHtbRTtRiYMje8wuwk5I+QuK7b7mZgdQ
         5YIj3wfwqeSwmsaxcRcFiSR1ybWDRLvq+S7/iYeNG4LwbgtGLx/Jg1Xpl4UzF2B8EvnN
         TYtOyl1J/fT9TzU945ieybI7Q44y2DteEH6ugP4K3tlHXIS52IZzxIJRPgrZfDg8lrdi
         LaWum78TjCfWf70zmDCWLYwzv1WPrYIvfOD2LY4DLnE182oYOaBh1SBNHy1veSLWxp4T
         fOcyW/+AvXPErmvTgA9uB1BZyOg5tGJbHj0HQdPBXgJQm+D7BR0dtkYfdbol9sIq7xoC
         Zocw==
X-Forwarded-Encrypted: i=1; AL+hErEMTv8nQg4FXh4RnFSDl++c0TrLbiNOVwMlM/dvyfgpHYlcL0vUYbv/om41U3rvie/8QG3vrHbbHaoJjA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8HUFPTImPZg621bmSbUgY1i1tbItGtblbffI7j0jiuZ2b9/p7s
	AEaAu/IQE5JpNDYQ3ENjsHohXdco7a8PjYGGkEm7SlCQratDxAe4k922
X-Gm-Gg: AZFdTZff3Z0i9fE1m1wJv6vtcbPLDcLJqSRPmNElu7BSlsGoHLEzE9E1OHAw3z4JulV
	yTwGscNcIoB0tenakP5vkX9ub4XKuSSUU34fgKPdDKWuKhO5zRPu0Fx1UN5OVbK4CkF4uKbV+uZ
	ArDnqvqGLL9dbuYHMH3MjULiOSo0hEOGPpNj6LMYxAarc30e6iHwVRNnZ2W9W6DfUtQkBvlM0Df
	vjdziMeh8cFE9QvC0yzZAu5+6sDLFy5/14Q0N5fNhOuwzdzUMpMkYh7zDuCP7tx5E4qQkPhSjsT
	vf7aH0t/8v+ajHtAzyPtHuQgUgG6pfzV7yOZhiUN2dTCUGdBxF55fUfcotQhQQlp9+VVrGbeyPQ
	X9/Wuthqn2rtoaWjEOx07XBpOfLqwZue+is61g5GIKWRRZ5idHQ9lXPTaXpVjeU751+weyjRbhn
	KEUBhfCJafJE2bFpRDxugi6WuMFNvFMpXWDleixxXGdept8hieJ0dCOvvo46tXXVTXxZp65WbJM
	fwEP9GvyBIRhoYm7+wWwV1NQikbiI81WBCHuCyrYlBl6xLAj6d7uDkVbOwODbMsh3ko7JvOeaTA
	+AzTbvn96qCUNHUzCMtKG1QJbH0g+rpPbYNWq20+ATzBJUGmGoRLyQzd2p6wnNs0VHupLvJIqeg
	qDydwT9AogqVVHArNbdwrkWPeOmKRFyYGh6nsiV5AzP6KFaVNg1UV0amTDbwEMclRnYJq9MSS7F
	nQ9RauO2STlBjuq3gJCt1IJ+vZRH0hzBuV07mql4cs6WHgZZiPAqmmUQ==
X-Received: by 2002:a05:6820:a65d:20b0:71b:187f:1d05 with SMTP id 006d021491bc7-71bf2092728mr816118eaf.68.1796380148193;
        Fri, 04 Dec 2026 02:29:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:47 -0700
Subject: [PATCH v10 02/11] serial: 8250_dw: select port setup through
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-2-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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

