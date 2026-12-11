Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012849;
	b=hSb01Y4M2SOq4rfmap9ZgQn/TfkzU5NQjkBFcyG0hTIFpg344lrJ4Qsv5WjyI1EQq37y
	 8qddp5lK4s5gwFNwvrUbMqiFs0e5/nM2Jrj/X++LxqKCzKkVeUJLVrCRMoqzKuDb/6/mm
	 2NsTgwNqw/g46ISRGh7+RXTU55xe9ohLB8xnR9csannEPqb6xR4DvBa+E4ataaJ8KHgEc
	 9n//K6mfsZy7q/kYs2lSlecxoBmoLi8aenrR5NLz2rZJ8ZxVwP2Xcuk9EbaBkrd3l0bPg
	 yZ5w+pJ9FQSnsOCMrOhKR4HMWQHljh121mvXLlY53VaVPRc/lv04fHUOgs/El1qzh0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
	b=tkGYmUjzOIw3b0LUv1hM61cytlQGq3AwsWaQohWRI5QDXJ9OLV7bN+j/GRRmHPLPe0jv
	 96hAMmCpYOK7WQaBjQ/XX351lDomifOcYXslkYr6ajNW2Q6SkS6g9+FskBmoc4YLS9gUY
	 dpr7gv1DnrknalQ1IXNjUgnHQiJ2FyrFPL6nLCY1+pkU9lnz47cLAnzTTq23fgKMeAALk
	 ebob/pMtbdtl6G7jOdV/4HchfmtyHqwuZsSwKeFX+UKAa0wu/CV0ZxTn8NROV2OHWE+o8
	 kcOtGJoCs0rW1RWYPa57x8sarM8URlC0Oj1PYXsHOchkUVlzmmiKVgVFOc5ru15XWfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBiEVQ1W;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38E060A262C
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 18:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D38E060A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBiEVQ1W
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862b3a39d0dso685581a34.3
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 10:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012848; x=1797617648; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=TBiEVQ1WpKJOjfu/VccTyM7VsJIDpofWAMkWGrP+G68dDTG5734627JO3tfOhr2bd6
         Vu2EAyxKvHCaEIXzpfpfcJCsYeTVI1TfLOyKI8bTK2UnQh54MzeTSBorK42WE9OVVWjo
         hfpZVRwDPyoXIxJsXx8IGb/1+ZccmkJnMWkBF/EgfbskZcEeqesI0tKMinSVWv2prQdL
         NSIQ4QGONJg6sGVUuUHfkgG/6eReo3Vi7KNfYbs9stukMmdcwv5W0Y+h2XL0VJbUfzBx
         FMuswWUleAQLLr7wYrO0NHJzlAYL8BiFfEL3veSgyPKW43JQcKVS8ee3PtYc9Ez2IAXV
         XZJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012848; x=1797617648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=zRCYEypTn3HA8aFL/Cb21XVwshUH2NOeIctDeI2Ti+RWYvqlXsiAz3oDpVKFzqGwcI
         MuBKKyf3/8BiDJJtvYeW57R5FiKnL6dR/7M6Zq05VmljzwCjh7iOElaEKNJBni70sweB
         RQf2fT0Bp5ET2tfQqwP22BZr8IISKzPNixSHX4fk/hVeOVFrGe+V5DLX09tukyHirb5Y
         lGpnN+VKrVED4sfJ5PZVtxdbKmCqZZKpXHhJtbh3h3CXgEeBHWcGbLJjTU/u+l1PY4jc
         vPx6G3/S4fbCb/ahQNWer9xD4Ezecg54wPBdKbxHMjN+i+1m96EJWlDnWfu71SuWvKM2
         TzhQ==
X-Forwarded-Encrypted: i=1; AL+hErEkgS6J3ppORat0yP2IV1PyCzBkzhtJtzD/LXgMLdWCIpw3q7LLczsixjJhxjkYRN7qAOUDXzyqqbe/9g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8X3/CUmYiUt97zIbJ8P10VKIUbc110KhmljLA0UZjDrCvKx3qo
	q0m3z+j0xuLwQdTbdS6Y+tX2v4VIvTIku5m16N1aGOVQIt+3Du8z+Hnr
X-Gm-Gg: AZFdTZedXl8DyY9HrsqDGwpj/ahD+MgrccEDAZiATCiAo2rqWQZBNGlPA9F5+P/8beA
	dShcvLJjtUqEFndKi6Hbh0iLKzqSlRyAaVddOXIdC41c1kEKRhScifk+7VMCRDW1yMdblGumWNF
	2+f/GDLiTtARwfLcTc8UW4p4no3gHn9QYN9N8GgvuIJCfOFwxGmUqfYBz/Bl+uBwcIdRFLAnYpT
	+1gqJVABjf/prB8vnOY19LFxANQgZhjj6pGfozgFH0rYqLeCF3mwLvus91ZrNuwBgzXEgJLhLN6
	Q2EdvXKTTwLe3lGKYhMjMJ8aM9EaoWm9AzxfQpsdzgT+Jz465yp05CIX7XpqG8Nl83ZsMDY6oFu
	rdf20PGmqpUTqpWI0wKQgChOTAC+3/F+nzkju5IHHzL+9BgtMfdAyIBnz4U1tBuryDOoSL3XaN/
	9yLkFFtg6TjT1rN49zMkAIBYrBi8NtIo5pf3HpM/4eGOeO3Ak8o0zgh+bxnhJKmZ1FyD8/LQ04t
	Hn7Or9d2myXYCScc2VAiEZ62QKNwl/8GYYp+yGkWPGuX5F8ySWOHZT0iXDgFddIVfSyHeK85nrI
	y+xKXSPYoNP3kP8VS/HtheHR097ou/cvu2PXgJ5TAGG7YL+ha0FFv+n2epZib2IIt/J1+vR1jOu
	0pbbCXHO9PfyXTqi+tgdO9L/vNa+siPa8hPxRLJzfn1N+NjoDrehLOJwJEm4PlJv5+Ch62DZ/Ej
	1zP5lTqBlMiFYNxXgpWL+qPXpMHBbadT6eEW/BTdvJk6V+pBQ/u9afvymJQ70mpj4TxhyCtjzoX
	m0=
X-Received: by 2002:a05:6830:43a5:b0:864:4a00:97ba with SMTP id 46e09a7af769-8645be1cd94mr3771969a34.2.1797012847698;
        Fri, 11 Dec 2026 10:14:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:59 -0700
Subject: [PATCH v12 08/11] serial: 8250_dw: configure the Allwinner H616
 UART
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-8-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
The 8250 core derives the transmit load from that depth. Use the shared
DesignWare receive-trigger setup to describe the 1, 64, 128 and 254-byte
thresholds, with the normal half-full FCR setting selecting 128 bytes.

Advertise automatic flow control so CRTSCTS enables MCR.AFCE, matching the
DesignWare termios path for hardware CTS handling.

Select this configuration through the platform setup callback. H616
has debug-divisor and RS485 control registers overlapping the optional
DesignWare feature probes. Use the fixed configuration with BUSY-safe
integer divisor programming and software RS485 handling.

Keep the H616 UART in PIO. The generic DMA setup requests bursts of a
quarter of the FIFO, or 64 transfers on H616; its DMA controller supports
bursts of at most 16 transfers.

Keep the UART clock enabled during termios changes with SKIP_SET_RATE.
Its clock is a gate on the shared APB2 source rather than an independent
baud-rate generator.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 8ff10063c7ca..48f783651581 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -63,6 +63,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -657,6 +658,31 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_sunxi_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	p->type = PORT_16550A;
+	p->flags |= UPF_FIXED_TYPE;
+	p->fifosize = data->pdata->fifo_size;
+
+	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
+
+	ret = dw8250_setup_rxtrig(p);
+	if (ret)
+		return ret;
+
+	/* Use software RS485 with the Allwinner register layout */
+	p->rs485_config = serial8250_em485_config;
+	p->rs485_supported = serial8250_em485_supported;
+	up->rs485_start_tx = serial8250_em485_start_tx;
+	up->rs485_stop_tx = serial8250_em485_stop_tx;
+
+	return 0;
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -882,6 +908,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 	.usr_reg = DW_UART_USR,
 };
 
+static const struct dw8250_platform_data dw8250_h616_data = {
+	.usr_reg = DW_UART_USR,
+	.fifo_size = 256,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -933,6 +966,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

