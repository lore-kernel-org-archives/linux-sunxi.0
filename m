Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012851;
	b=bGA5LOQOCOYNCzcTyMNtYDaQNgL7WLFqrtKXFSmonTEF6JZkPiV290aaVcrVSOObjQw8
	 lJZgM5MzCSaRZo9kzUuTV9GKtuckWzapv/FYow57jkoRqBOknv4XHzppxmCuSecjtJ2XG
	 MZfWxbs5ApGRYtr2ZyIQYr33aaJz1eXcugZksn0axTHmvJG5yQiqBGgQCYSDnLsBg9A/q
	 ycyzB0WLt8IaH6qehP7EKcNiV4pYcLkCG8M18lTUs1RzSi+dMCNOtN9ELih/e7lJT003y
	 493mXdhhJx9o1nfMH8jYEDwSVUsi2gAFCA6xOLNFCLFFEgt1huBO17ahH5KVb7ZbPPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
	b=qB4/IWWO2y4cW11iZw1vBjdulF7uCkpgRm3QKRwZH1pX7vL5VriFTcvCG817JVyTAcI/
	 rPR77f4qoim2lOvsQOIIlmJ4+VT2HKB3LcVoPV7EnD152pndxEQEFDWJxxLl2ODIA5iF+
	 MeBNE+cNdUMPqoJMmOdsu3qUaVGC0n0y36wrDNIuV/B4j1Nz4lIAat8r0gS7yFnuEPtSU
	 KkZaYrszVrs8MZFRXWa7MRE0DG1SQDrNj0QkrZFMeF+FA9O/34psi9LEvpRTxseceeUBq
	 e5spP+fw0YQkj4qVNQs3rc/fixZcyGovewEpkh+J1ruUqu5i6gg/ISo/DcI7qsj5gJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u4Id/Wr8";
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3A360A380F
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 18:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3A360A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4Id/Wr8
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8633b750a19so713354a34.2
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 10:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012849; x=1797617649; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=u4Id/Wr86E0xXEtqSCGHGte3cJVhs6Ll2Ht9lE0RJrMBGcftYeTpuKS66KqdciifBK
         WsrDGzg2NfSycCkc6CbEeCohZ8U1XEvrLB3FwpzSORtZhfFhpGRYYzdknti68dhCbwcO
         N1nOTcf07SOzGtdryQigw/6NbUZfaklcQwILRw0i0HbyWNylCtCM06TgzQQOQHMVoa7C
         t4rFvmAHmJLON0fWeo6I6tH5Jjr7myX0NBUXAaKOzgc9NerEknvZHnkGzBnyq44EyoEc
         TJC6drkFyDYRdRNqTUXVd4MXiv9In59K6oPFqKr1IeMPQ2frBnX3FuYtXpiGCtspNzSs
         SFRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012849; x=1797617649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=PLkHjQmhaoPaGqngYpVxh5ATTpjat46JPJlQlULUNVVuAUo6KZXXK7n2q3p7EKg5yU
         8YE9N79Tox0BhH5gNB5wkjC/ZxdfDGf1lc6kRCg2cTs6qrlQx9XVLExsCdc3060Ftawi
         bHJKKq6qTQfuGNsAk7/EU6YI4yXdew+k+bGZJW5wYQ5fa0b4026khWW7/rBixdsli5Dq
         WQu1KIqwnrIeq6pJqC8N7bSF/F2S4NpE6QhvxWbPIuCCVh7WUQr1OOmbgQsM+3o8MSza
         JA0+MgAXWwrGnVfEJ6XtenzZEhVipmBZXviWdnwfYtQLcKLNe3LFwSoknzGb5UJTpHae
         lnVw==
X-Forwarded-Encrypted: i=1; AL+hErHfIHFFDkcsX1/iFu8P/1xtbAveo4dBx+jtf91alGoVYNkCW1NGJgS+XbeUQy+e9jikhUhWS47fTS+KnQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8JzTwrbgFHzz/P8BOOGxw6ZymNu+11EOg+BDqTkYamRTd79mIs
	ozW4Ad93YstkShQO/BTcXHAOQIfV/IQMiknojryihY3Gu4jailtWOj+W
X-Gm-Gg: AZFdTZeEMp/GOp+gxAmg5xZbBo7JNli8MNjtuGaxF9GTa9uSl7RGzlzUopFt9dl9Wzs
	plIEgabEl9UY+fPYkYBiGBUyJ8Qeo6ipvEQVOcvGqXUPZ8DK5zOy/3Yison/NAg5YCIFMKrGKjs
	UPnjIzAdrwGjQSyZ7HzSh+8FYZg5EppjpRyI60EqkhuhwAtkTlkFU6xzXpjL+TV+hJQm+e39CzK
	ZRzaaiVKsvc95AlsNINpz3CPVoRhk4hmEhNy8K01yVLohFcIu+VEf+Wv4KvwXF+9nGlTFsj7oKn
	iPcvKzv7QGOQJz9MB1D8bEnWNDaCRMdPAvnLnGnS5+uoHy5WCuS/ZHO2VOeh5ke76kIvxILlPwr
	H4Q2hzFrnh80gQTgqxh59n4Ml2FY4+CK6yZ3mBh5GhU+bFpwalNC0yEC+g0eNFUcG/4vyYxSqks
	3TEyN69aIqvR5fTW33UGVa4T+AAsLOit0x81S4PVyASTp2E4DmXdbQlF8QaPWIxo2XuU/PuMtyC
	gVax0jZyVo9ytCHrG1vng8a5cvQnG0VkJn2Ubty9uokNQ5gzE1ZVMx6qXOPgO+gHyLV1aJZQ9JI
	w+w68uQScp533Sm8GcXxYhTkz6ZB9cUF7Sd+776+xkk7WCnFW9nTZ0Infa5d0Q0J2Ybj1Dcf6U/
	OH1Zo4Gnnv2CnhLp23kRaZUlMROEJqN3Nq2+/oBWywIVIXFtc1emGKMx4SANYhzqf3gHi3MqLqc
	cr9qqcsmd3hgEr7jAR53mFrZBuEkWlYKUtbDBbbI29+4/N3nIw1gUj77GxQWXt9ZF8OyVRlSx3k
	zg=
X-Received: by 2002:a05:6830:916:b0:862:9deb:85c1 with SMTP id 46e09a7af769-8645bf4cd66mr4431846a34.14.1797012849524;
        Fri, 11 Dec 2026 10:14:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:01 -0700
Subject: [PATCH v12 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-10-baf5da5c300f@gmail.com>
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

