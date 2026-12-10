Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894633;
	b=tMj091KtLhcRlu9hXhbF3hEwkUP1oxupftISoMAE/l/mAU+WJ3o0qrBwJjfocOrNBj4q
	 AJJpQNFRGLbW7uYL6GdLPIDX6ua9ISJS0kY2FbSVU0BfaomijV9QwjUXEt3njx5mb6IDS
	 iXvD5pwj//YNDviP+aDdHnS/xZ24AMjv/jGmtJbdnV/2/C0wipDiHu5lkRfHf+U80Ke0E
	 yekURfgnxbW42rCVVVJUQbHtnUUHvrUIFDBR5aFBXTaBT1orcZ2VW7y2pF4U/VoMWuzyZ
	 hTaXnnJEXlBnUofq8AhmNrWw6YoaCyswXDRY6MDpObzPx6HhTQdtN4pHn8N6XE6CAuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
	b=egdAFHLQXDW2wZdU9mhejXNwtZD27tgv1QewO26p3MdPe2kqQTVfgZUAwt6IhzaMIIWJ
	 O4sh85Nxe6Aw92tvykx/NnAva06EziLpKDkyWbXXxBw0rNPw97wCKUJYbtWJTk9GDsfj0
	 wYO6c2nnXHO0W1C5NF8grSER0gXkto4TmwM9GOy0RvpwvuSx5hJMJFqEZZ6br7RCx0o3A
	 WnPYeEFjPR8TOncvtQtuM9VNksfquWFnlnHQjkcaqngO/fM5fe337HQtg37YGf2vuDPVm
	 2PxAmJW39JdnIVW1VA3+wX3iVOdC2qewbhlsV+kFIV4WlBIS0psTJkT2ldWFPVz+wKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPxo4+a7;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A5B606A682
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 09:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A5B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPxo4+a7
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-843cf077f10so1855313a34.1
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 01:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894632; x=1797499432; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=DPxo4+a7xvposk0jjIWFdMIb+OI8R2TkYEpqPZ6lI8Qd+VJhC0ZcsI73lkR0fNbSms
         2Rop9OlpLbo3ZDPE0QUZHQeSjiI2WnAs4K/u/VU7M6qPwoXOHiwNKdgaWl2bVM5cZ+9h
         QtiGTEgFQf6lNIRwsah+aZCA+VJxCj0BADyIwGp3O8HONjPzh1a/JZtrQzYVjxJcBSgD
         OqNMuMpCsasb8Dh+pNUKrFyMfHW35eicIABH6Gw8kCdtM+YW2N8JaSjk5O8Jfr+EgtI3
         OSVo8VOI2FXMXPfVySkSmHYPOEnixh5WGxPzA27V2fMGyGUJYRNO5RjnUPGtqZI9kuDW
         FaTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894632; x=1797499432;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=NtxBhD4z080CtSt+pnVhnjphGGEz1pxeoI6GPn7CifbLnr086VYDzOahOxdfwfCaKQ
         dlNr5tO3PoeB9hN15kupseP6E9q0+81aEtqQ1JwcZahIYVEucbtyYUIyT7VO2azj5leN
         H5OES6NFELmjipfIzy/ky+xAPpSF+t3e/5sOzzKruYQo2cPNNu38D/LuOFKnhDrS6TJV
         4HyNaDPL+wJaUvwlEdjcUPFTFTzTC0+uju1DGUB/Ylh+aRSp8tKWQkqEOzOB2BJrdHqR
         IytsnSPFJNN4DEYQo7MlC06/Zpqy3iXPh/YFysADrrIjwkTR/Kg9+zLaIo7u6nhfsMV8
         /07g==
X-Forwarded-Encrypted: i=1; AL+hErEqXFAwgvPNVZgiOTj83zbuNi6EhQP6UzTijr5Tm6uN5pdmMoDe2FX/S8foWznMw2JWDGW69wJjcxmduQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8suSd/1Oj7+gWuhheKsPR5ogqljNzquqMlRPqQBoOzgURZ46XI
	GO4UW3M5s2SpfrpLQ2o6O7wHxg5GemIOhZTZKSrhebv02F++wFrbR01H
X-Gm-Gg: AZFdTZczQAsao4NHfwgqgzqAE64a+bOMaz6M+mCiCfkTFkbzzGmSLjAVEuIWKDT5gqM
	8dEai7RE2vVB6+3TsvJtqAhuoS3VxF/xYUyv3VJq1WSUdMY8FFl07oejqqFZG+XfpSgdGG46MGw
	QblmocgLIB2DGtyibZw+U41Yh0BuSQ0r9BWSjkLay61sz7Zh6wmBb8FjCR6UgA36TCX5HT2gZFZ
	m9mX4z8bsc/ABClpMZLx4AnTs63pS+ocWj/nouivR28a7G6/oBRyzjBov2Qlszu4pHehmhy5+FP
	mqy13cGxLF+1rgEwWa/JJBM1lP9BY3A7f4T3dnM1W9DtUtfCO4mIbnpX8jgKkwVTkzi50WVlEU8
	r5VEVocBnI644DgEqOKo2FjCojexdznP5srpBTdmEpcSuHpdZsZiI2V2Vj+jMJyCCcv3gGGwVkt
	a0ju+k8R7cPHf5iSc8g2ibjDfAs+BoBQUQqXcDNvl+lizm6vxZHb+Ps8HNVndokGl7y2khpiL4r
	eo/4uhtkeq9rPmH2B/EfKAJhTdk7GzB+XevVdIOhqb1cxVS6Wc35MOwCeNnUTgqtZ3R65NeJfr6
	31O3IUW/biHltmSNrhOev/x5h3A/mYpEBQ7pUyX6mM0MHctoVFhBhAwHq1zvzRxJI6ksTh7wZuV
	wgI9QIq/aNubwiO7mSjgcj3JYb6p32FPQ01/Y45LT+s2q4qPqTTRiRiDLakyHdyO+o38RY5/rm6
	nFBUjXXebRwyvivjsjEIFnS7B9x5kd/j+2+0nItCxD5w/5xHewOlD4tlnXTrOYs3YTtc3TprhzW
	OA=
X-Received: by 2002:a05:6830:4127:b0:81f:8a6d:7b52 with SMTP id 46e09a7af769-8643c4aa840mr4514079a34.24.1796894631703;
        Thu, 10 Dec 2026 01:23:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:01 -0700
Subject: [PATCH v11 02/11] serial: 8250_dw: select port setup through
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-2-fe3dc3b3570c@gmail.com>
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

