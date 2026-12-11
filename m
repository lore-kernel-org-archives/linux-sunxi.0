Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012843;
	b=5BKajQQmS7/5hXTKaThF+/URoQrecK/+iNvswlf6pNZvoYmgydkXWN7QToG0AAWv7C8e
	 yvVuiZQnP+nQC8vd7ma9/PuVAOl9mF90Aj0fKo+gWURnegnzEeOXRnIIL00LD2nU8Zie+
	 6TncQkb7Fj4iuNOs+Mimb+h72Il1YmRjmaOBG2/034drltSYvTitYEOK8nHdQyVi69yFc
	 HpxpvjOMrjmYWXUzg7L1GyTEmJ47TV2NlbdViYhFfd9iE8RVJ2X7kmbhIkns+avU8UnAR
	 nd/uh798zK8psC2YbipsyqV4Vcb1lWo9nuFvI3JO+ppYHDCAXLYiGf6UhtJlFFpHAtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
	b=veXCyVgyYe7ypFcu6Q/3puRAgCh7FDh0CGYLr8t7aPPQ0+Ybr7/ij3fGeH6FWFXCyDzs
	 jJwGeJMfPpL7TMg672o26qz/2PgYhBkOeuiJxanzMVnrggY9EDvuRO0FS68F7dx8kRLxn
	 pdI6boDqdg5KiJf6kg1CvOwo/BwgfI/pytBq4mnjnyBK1QU4h8+WhgO39/zvOKk+qDcPQ
	 6YCei5zWP9v5kNVkNns6dgPxWrWOk2T98wpGmMTyLmFHKT4t6iD2OtiwQ+b906b3254th
	 sQPwotaAEW+U8jJz0aaoSyO0O1edi7IdcI12s9x/Za2fX2UNLJnX5W21nLDG5lHRUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMawX3Uw;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF12606A330
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 18:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF12606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMawX3Uw
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ac9e15640so1450534eaf.3
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 10:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012842; x=1797617642; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=FMawX3UweM3MdAPMJHbvsNdZSVsp+2prJtt4Kb1iym2TH+jWQa6t7qt27kxsZeupH+
         hmTfpInjVCNd6O9YTaFArdVkCfCEJqr/CdhtLTbROTLKXJZk8KXADFeCqNd5npkON3ay
         lh+U6lxIo7VRHZ+kF812m+Lf+1gqvWswG6Bvxn3z1D2cxgdqSD1Fei0POszJCvDI52jn
         rC02gGWto88wAy5QTnKCmONhqTIGVVKqXPd2xDY+PSrDStM3Lmzumx87+5tGVTsPd19a
         owEms6GECbWOf698oOzJKvoq2bahZ8W//RHx6Q8oMU3hoMOk0zXRKVW8nN3K+Uwdc+Rq
         23tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012842; x=1797617642;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=uSWagNrcJ7X87kWCYpnqUMCP7YQXCbtdbyah3+u+y/vTXoMIN9ii/lDFudAAwTAoW3
         OfsMHYaXXmJZ1FjmRhNvW4VStI4U2JP6d1lSc/Tp7ZN4Vovi1o4SpzuOQHAygf2yZDhx
         vVFUjg8f3gUcJ4Ly6NXfjxZ27fTYxMHds2BgDxSnWfHL5omCwG/+4tI5nx7qeQy9Bmrr
         s3LaaH8LAqjNfCCQQXHLDuHOmI9ZwGfE2dYtKeZt6CqLXOZDI7NLAOL+p683fudo4MRZ
         naT0gvhek9VShcyiuSS2Fu2A+/FNuLqjAV0WIdY4V69m9ZReTOv4jFsSiBMpH5vs4V/Q
         ewwA==
X-Forwarded-Encrypted: i=1; AL+hErEFV9qgv7VdAKSbyVBPOtpMVn/oxk+JpOX8asN207ARf0u43yCnWG321wf/jDsiXbqCHrtGA2l6CqtcbQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8pgvAThWwYpVtBf+KDFEN+H02uu5ZzPj79LqgPR2nJxcMX7qGr
	gs5M/FkNZCSslINGFONkw3SF0KY+8z6vvAZnapANg40ecAl2+DaQjvFR
X-Gm-Gg: AZFdTZeaezk17m/ckv/OF3GXYLq2ZWdrbXn6OOy3sS8ElJqzjIQ+Qjs0J2RhGnmTUh0
	XEYevjuOirwA0L0C7mRNkQZvf2W5e3n085LnmtqYg4ogJJVzD4VAnPx96Jgh4vyN4j06yY8gWHL
	72gtsL1R1IVvupGhTdySIm4mC9tz+swHVY7qSljfsSeTWo8MtGDM6QXPxVHjzLB/XvMJY6ks5GE
	ZJ9Wh2GLxwhuCGcbyvKMTChr/FA0SZ40XpcoMlXRJwOvOKQxtDlKgMze/FcO7OTAMnUmrq9vfaY
	DJiqBwE9tIIb3onkKVHkG4iz8X1U58B0Z7rYZMA1wDAN/QHLH9sXjzLERIJWtQW7K9ZxE1NXgqb
	4MfYjB9I0JbGnJuImf+WS6CiH+ZP+kATqoiH5Ru6PjIJtmVVmTi03P9a9dhH3YTSQeamFDAlRIl
	sOJedfuTcFxo5zmTMErxEHTgXL0eXuy6rklclybHe37WvCGGGI88FTR3NTB23OpQ0kHO+VPY4KC
	jAtwt7+j5bPnn9OtlA7PsIc4ta2oo22QDTuBLnJIp3rNzouPoPIHJEYBxfX7/2NIq35qPDvLEAQ
	J3lVgymP1p/VT5moEfSLEgJGWbVe9M9Wav/wfJguY99cekOYKl488JC9SkdBssTKavMGqUY5U/I
	cDblgUpt8UUmFEbdNK/VV6pA3AQhhI+lz9tlWnQDOkMbKVdFQ6tsOqar6E2jnDAOEA0rSP5daOz
	EymylxffRDWZbc0HJ0vD+TTyFE1ySH1kw5MmV6NM59T5lCDxDIvHFFkYhlaQ05S3o+2Qsr/82Vw
	W0=
X-Received: by 2002:a05:6820:610:b0:6da:29e4:35a6 with SMTP id 006d021491bc7-71c4cf77949mr3067994eaf.52.1797012841668;
        Fri, 11 Dec 2026 10:14:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:53 -0700
Subject: [PATCH v12 02/11] serial: 8250_dw: select port setup through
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-2-baf5da5c300f@gmail.com>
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

