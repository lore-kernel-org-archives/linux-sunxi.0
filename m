Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391762;
	b=TI/zuY8QOH25pU4f0e/6uOOMbSzk0LMIWSw9/DO4CQ3hc4crNlrl7FzfOJGALgMqdv1t
	 HoeNlhS1ubav8YAhDiUoA5vFd4Khq6+G0M8abNT9hCSRmlEV48Yni74Ivrf13qu2E4Qsx
	 7QeF+w3EX+fZHmuFIgGRCNYGbBilnAtxjbkEEYKz7JDjm3sM+hy3ifdxnnTxzrVmd7RoK
	 oXuHjbUPyshXH9gnU75vM0/fcDFuLvdBmOhVSnaIMSBPWw2JIqHTALVQWJscSHJI/jMeV
	 96EM+4VZFrFgdmfiwG1G7yoeaKq2Kp6d1F7WMIsfQXThJ7+YL8kyqoEIoXhHa1rpNTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
	b=p44ZhSFid/7vtonArsjRg6uU9KbK55TLfPemuaXgbajwgVlbo/OROO4l8aQtlufTaWaa
	 W5NCjQenEAfZlJdwn0RidWNCYfNWKu++gQMhy52JfwYX+t502mpsaF23yVntSfzQ30nii
	 g1WvlqtLjeHQascfsOm/+72c3lBXa1SOFWkSrX/5x7y0OmKBg83JqKOCdoOkAhErEOlj4
	 4EZJOSWkEyeUl2IzA5yvdIPgLxnlWUduz2n5exjZrBWTn661oXzsklbJrA4SA02adOyar
	 P5uzgA6mHAtzFhUwuosJAomd49+t3MWYKCAaHG+CyMhiFe64EkvvTcwNZQ5wvGqv9Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEUOK2zK;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9197606A683
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9197606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEUOK2zK
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-864b9111becso857253a34.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391761; x=1797996561; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
        b=GEUOK2zKI0Wy7BlgRSkTcCVXGuyfaL6h+k4R4xPnPbLPYqYt4zW+XJ/koK6ZY755ND
         reK3GZ6GB7e1cKJcpmEg+6CXKxhxxKbmvDiN/sxpb5RFUBAP8ye8v5hMKJIAwOTJMeii
         nNgO1SidQYW0H9YVeOJyWEzK9tt2/FFxag5JDouVRgpjcyni/uMTiy6wbao8PWNW6M9f
         lqnjQMI21G6kEkbkABpycRtvmqfiHUhhc0AT4V0H6H7wiWQuHGEd/dQzjRuFqWgx2/QJ
         EW+82QK9JFntwqQ58UV37ZAzGcXYSL4cdrD06aJ+rQ7/8V93kgSaPeP2TekXJ2rIqKO4
         VSAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391761; x=1797996561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
        b=SmBEBtVI+clE2qyz0doByU0xs8hI3xiu6LszLkhuO+6zKF8UrKYt01T3AfclOtsdCK
         xRXjBZJhjdqhsRWSlQOpnQkqcaMtZPmN5/wdfzhlHp8fs5cMjeTZ8JYfUDAIwPsO5eRa
         xrnHaPuLHCUkzma4MKP/HL4jHEU834ikczP8pWKmkq93/iP+TImpGsH7j6Yc0LRuudvP
         ywreIhhWQmJhIO88JigHFNGW2BbLa00c94LB4ERtD++qlBkMVTw1oukGvLzyfWf7DlSp
         CgRp7vWvIXQXTy7ksL3Nk+CsMPNrJHKBS/wtSPGY2geiicy5etvfN8nlm1Nz1glLetM0
         /yoQ==
X-Forwarded-Encrypted: i=1; AL+hErGkhv4Ae1FWfh7nm2JD1sWWX5uVUuOZZ9JVmLcA4s7NVWo/dC1oEqvhPdsEQvtiqm0liztYsuOvlch+Nw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFmnwuHmYPB97IVAppA1ueTJMKdGJn6woBrbvhaI7yoA0bMYMxQ
	jt5R5fm0V9yUQ2AiF3RCl4S/uzUH8zDuM1RNvFX04L/mlxBJI6WfsHUz
X-Gm-Gg: AZFdTZeqp5mVXVN3QZpf8uaPyD+Cc0UvsQQ6jekPKcMDSUtzZFC+niL05eG7FEv9p5N
	NScdsxVUshIm4+fMx2QejsIwk3Om5EqBq17Z9JhZurEJEFd8cixD9xy8p3rp3nMPan6/ZW5i+Fv
	rwizdC/PkZIiXZgMl+sWH+W7ZFq/wriDo74t9nQjkqqZvD/hxodYRo8yFG+uysgdxpme4KNc87B
	p7+4sthnpvJ3z+PRGuh9WipTqrEkYRhSpdQ+gPoaOy4RMGcJnYNibcwJ12aFo/8CKz7xrOc5opP
	/AfLN3QfZu1Cgc67+sJk7q+Bmm/q8wQ9df2kd7dWJ/Z/6OPY0ysH7IaXGFCxDcVeHBsMXOV7yRr
	B1h4Y1e3Ud+TvseXVXkTk4rV+eX2+hY6jcXxoAWl29YlklXHpYnaA1MCMCGPbTLTSi3cYH7KCu6
	DarfBL5Az33HgAW97ci6Kmp+7bBJMxAdIwVgdbIorTiEdKUSl4gx+wnMR69gG6VCMNqPtwhUlnt
	VPNeMD4oZ+yAslbMzcuHPbzrPaftsU+9MkDikM4n4enp8ljFh5+0L5c9IEn7a7kV4v8xoysODn4
	tNRNtfA5IcaL/7AGpFyx79O6L6d2iK/uRpMsH8A85S13HCw5F5Nk9msOmDWjAquYlzeWoShOO9n
	vh3wTl/lJEBu2nQ0NWCTAQmuFMAlWvl3Y6wuhf+1/wGXUxY55cYonmqS8qqbqaYWQP4YbQw4a3l
	csdWvmGKYl78OM2fEk7PjrgrTKFd/5/gONz5MVzxwY7kYH35z+pJT5LSnQbTwLcy1DDVjJWCiNW
	umy3mPQP2BP3kofwHkk0cUu
X-Received: by 2002:a05:6830:2709:b0:85c:4897:f2ff with SMTP id 46e09a7af769-866197140famr1560381a34.25.1797391760868;
        Tue, 15 Dec 2026 19:29:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:09 -0700
Subject: [PATCH v14 12/13] serial: 8250_dw: discover Allwinner A523 FIFO
 depths through FCC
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-12-5236b215cfdb@gmail.com>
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

The A523 UART integration, also used by A527 and T527, has 64-byte FIFOs
on UART0 and 128-byte FIFOs on UART1 through UART7. Each controller reports
its TX/RX FIFO depth in bits 31:8 of the FIFO Clock Control register at
offset 0xf0. The field holds a byte count, not a logarithmic encoding.

Read this field in the sunxi setup callback when platform data does not
provide a fixed FIFO size. A fixed size takes precedence, so H616 retains
its 256-byte configuration without accessing FCC. The probe has already
enabled the clocks and deasserted reset before invoking the callback.
Leave the FIFO clock-control bits untouched.

Use the shared DesignWare trigger setup to validate the depth and build
the FIFO-relative threshold table. Invalid depths fail probe before
registration instead of producing zero or truncated thresholds. As on
H616, limit PIO transmit batches to 16 bytes when BUSY handling requires
draining TX with interrupts disabled.

Select this setup for the A523 compatible. Like H616, this integration
has Allwinner-specific debug-divisor and RS485 registers overlapping the
generic DesignWare feature probes. Use the common sunxi PIO setup,
BUSY-safe integer divisor programming and software RS485 handling. Keep
the APB clock gate enabled during termios updates with SKIP_SET_RATE.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index b5474bcc07de..4937b87683cd 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -47,6 +47,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Ambarella IER: receive timeout interrupt enable */
 #define AMBARELLA_UART_IER_ETOI		BIT(5)
 
@@ -71,6 +75,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u8 ier_mask;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -740,7 +745,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
 	p->type = PORT_16550A;
 	p->flags |= UPF_FIXED_TYPE;
-	p->fifosize = data->pdata->fifo_size;
+
+	/* Apply given FIFO size or try to autodetect it */
+	if (data->pdata->fifo_size) {
+		p->fifosize = data->pdata->fifo_size;
+	} else {
+		u32 fcc = dw8250_readl_ext(p, SUNXI_UART_FCC);
+
+		p->fifosize = FIELD_GET(SUNXI_UART_FCC_FIFO_DEPTH, fcc);
+	}
 
 	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
 
@@ -996,6 +1009,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
 	.setup = dw8250_sunxi_setup,
 };
 
+static const struct dw8250_platform_data dw8250_a523_data = {
+	.usr_reg = DW_UART_USR,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -1061,6 +1080,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

