Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894644;
	b=kNTQKw2ToXSEvTQ5+K7HRgdNfHirFhDOkKVSpyJ2qev/ai+28EQLqDMxlt0bSJBFa/7S
	 JRFhIEOiCZq3Z3UZt+zSyxy0xUG4Urea/tIXLPvfK22Jmz9BAP4HO6Rjd1fiUJpIlDV3G
	 dJ1ZNEpFYxuel+Wdh1D3gxin/bkIt9IYhO1fcT8F2bjcbgW6pwUjA74edIZjQ569XRF2P
	 +KscHkHa7lhj7StsCPO8IqxkM+Ez+smBTiVO9hWkKc8E6DnEu97nPT9BCKLUMm7orJmZM
	 wrQdWY0TgIQVCslngXv2v3e++M3GZcv9SEwqbGq06bHB8itsIRZEjaqDx5RwqxC9krw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
	b=C3QHQiAkaUYckKz9QKf5p8SbxNaV2mRn9fxuWzh/Nu/SN4r/LTXqoKMKuI8n/guBIunZ
	 J3FlmF5ohCdrsparbbr5tZhGaPo+PiKKTdUluTQ+jvhRw7cM7r6xWbpkgQQIGZgsBWpHD
	 AYKIRBPfeYoBkNN0QbQqmxXn1ipCnUKfInlkmdgx3bs1zuWxykoZkLJHtv2f4gc0SxjfA
	 ssF1EMssd3AU1nGjyFHXE6XSJG0grKFSfO/8+zAvnaR2OkABS7Facf/tO02wNqeLrJZxw
	 lWJPeXZfHyQ/yHW+bnoxsVdrdnHFnXpCbP0WGNO77ZvcVJDeLYu1UZ8f+mb9jpAAVpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yG+Fkwre;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3BE660A261B
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 09:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3BE660A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yG+Fkwre
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86288992de5so493062a34.1
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 01:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894643; x=1797499443; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=yG+FkwreShQdFx7WLwrORrZixEeY5WOADai2LpjLcMyfPd2V4UUBzTMrfXkZ6GQzfZ
         nDb7DB8FlMW/D3alW+rQNRRuOShVHcORjhoRn1iB2ERXoZLGxVXaaZzXm4Ludr/16YgH
         hBM84iKrWZdwhGy2m9WZonpiQddgQh1z2rmq403/eGZGMrgm8/Si9KZlJDZe6cNcSD19
         CiWR+qDjRF8QopewUoFf0sge5bDru6TXrcad3XMr/+dS1IGXPWl1DnpuIlQ0UKzid30t
         TfuH+DPslX5MvRUw8wfQoiUqm22c4Qtk3L61fev5Yo4bLz5LBzZeNa7YyT5GTJd2cY88
         7Znw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894643; x=1797499443;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=UrUDwFu4UV2OIm2xDqeMACX1O1yw43HrgM4aWSYUvnd61bOsmMnCDs7vZrps5WXIIh
         8cc70f8puNFU6R6Etcfr9I2H7o31usbIC50KNRQ6u9aKvXoevDK0muZJx5h17IcygsZ5
         UWZdCZkHea/lI8xrCloTn/14GAz0dz9tEWIRy+OOCBEMsPBCIp7gDv3Zeg04gW7zWMqK
         mLi6Y27FDg9hoPkZ2nUdtibJQNDAT0lH4wrIOlFBJ9V4xjwNGAyQ5dd4DHyTRnFTi7VV
         cqUjWu8SLG3gRKG8s1ojqeoeUXuGSJGFuKXWszB3Vh+Hbw+iTn1/qWSSoAbXdvGnbbqz
         NpyQ==
X-Forwarded-Encrypted: i=1; AL+hErEbocgJpcjPVkNSUAoTLjc2LeGwqFJE1W2OGRG2xs8HFOVi42S6ZCq3VlBQjSPUCoMS22li9H8s8ROZYw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+rmOwpINXMggiDksMqR+UZSBzAI0LWydV3jw6LRLsgs8CtlbNO
	prRIJgBP0yEKoHS/+qVLaSqTmV4fpD1tMdgjRcqlcdMmwo2dhlVHhSy70ePIMNj1
X-Gm-Gg: AZFdTZcmYcoWl8byWPwX1oX8T9FzmxatoHPZ8SAAkRo0oE+AYNaPVUHFjKSQPqCbtQ4
	b7mdiIZWWki/3J1wzlpVjZ2HIHEfTlV5CE9id0Qm45XhjISUlgS6hIURYtgCU8nf3W9V5qZkhCC
	xFTXw4Bxw4RnhXAyMtrE2vXUyayggrJl299qPw0pbjH8Jpuo9WNeDqQGsBSaZVJJ2YT7uUfGvMs
	exFCwfNfEsRTfJtPUaHEvJQRiyjI1kGMNWB2TFpCrnUyBdrnaQpH8ZALS6WsJcgZ/2jkOpUeTjn
	jFrdSVFUdPW9lhle7N/udTfpThS3tpiIOZvugMOAwXrI/tlT8Xbox7ToMc5ZvOxfNRUalmvIiEH
	48bxuN5Hv4tBcCqIqJBuxHY2fGL4KstpfVeHFidQV/tapXs2ih+RrK+HDgUi8rl1k35WDrj2fK2
	cviE6XwUlJ1rQgO+Xg4Qbt5PSD5SXDvPaUwq0e8fD6Yxw78gYHs6ezGU/Etj2Gzo1hz8uF92LW5
	orrcsg3DrqLtnWo2K5HHcLUYLqbnrqi7JsKJaRT76B+/gdO9mrsmJXVSFWg0SS/SzacoHwI+JLX
	KOR4CaFsuvEwjpdVmX1kQdQOH1ck/0HXcSJ+c6Ar96RQl1D6ernMyTJiryeU11Uc++D5y/qTLPb
	cdNVQ5WDHCoW4ovy505enNkzUDFhajtcO1DNHkHMn16/kmwfmrT4w21sBIXXsGLD9n6lKGjjAP8
	eXx/LGL3nnK6Qz04x83C90KhRpC+TjYHXUh14SwBZ9HiAcP0H00ayP1WzQ74bkGuCElPHmEbTSJ
	Ns=
X-Received: by 2002:a05:6830:6410:b0:864:4fd3:9cc4 with SMTP id 46e09a7af769-8644fd39f75mr880729a34.24.1796894642882;
        Thu, 10 Dec 2026 01:24:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:09 -0700
Subject: [PATCH v11 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-10-fe3dc3b3570c@gmail.com>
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
registration instead of producing zero or truncated thresholds. The 8250
core derives the transmit load from the discovered depth.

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
index 48f783651581..cbaf712afab8 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -44,6 +44,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -63,6 +67,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -666,7 +671,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -915,6 +928,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -967,6 +986,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

