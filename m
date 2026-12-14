Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237759;
	b=lNhoSijMRUxi96xvUoExHmFqmwNB8cSThvPOp61HfC9GKigRvoR8G4F8PVVZbOLxo4GI
	 ApDXBLI+e35ycipNqPjql3LBZWFv/mMTBZo3ku+8P57MdfYQposlSGschi1t3PZHuw3qp
	 mONvbt9O7u3UuPga2qhqMFDvGkF+RwKko9ryAjSr/g6hSDkbTtOlFFalYfStRosYABZMj
	 Xwa0l/AnjEMHXaJVA1SiLY+ZicpU18zXtljt5rWknGVCAEAYD3nmqKJprTlxzsMbeRHVy
	 l3km1Ecdf53ys6tkRuRPiwTiuSGcg2jBbC+t8nt/U34qWU54a2DAxjzU98FbS4gbSfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UWIrL0xSooO4Jsx9c7+lipnZu4br4cokeu7xeAa6PLw=;
	b=4Vfcaju2yu2RyPg191p/F07zkXxiak8Na/CJ5DF7oGGQb8sbIboo8c6dUlXJyaMX7kkd
	 Rhe6CLBhOuxQVDD6mt+d3Ijtdpo9L6r0nd+h+qoXHFWwsfmSmPqzTPwrX75f73wTmNBXD
	 nhcNLdZ0aPxOs0yMr9dEz/MracNgHleBF8dSH2cnTa/WPNsDP4IlyDn5pJzR95FThjCHd
	 lFWzNOVPUun6FbBQQlg1K1uxQKxDR7RqbD/CnedqWECbIfPDpX9Vf6V37LVS6WozYMftH
	 liw19IsGML+jYFpyku/3KQaOYrpDMitjnczQBz0AYmniQbhU1h2NsA4HocarMJl8UpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYc4OxOb;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C517606A6A1
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C517606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYc4OxOb
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-70b875f6f13so3684142eaf.0
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237758; x=1797842558; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWIrL0xSooO4Jsx9c7+lipnZu4br4cokeu7xeAa6PLw=;
        b=ZYc4OxObG/oxklnhgJiL9XQ4X/h3i5LyFjYsrU1dQlkfLBwZm2TVJD1xJPdadouXU5
         aeKHWXgzWEj5HL0uKXyoyIkqh5QB3Gvfjr2smmgiTAUsHYNj30GUWgZ/02oidIyocawx
         4k2dVkzq9gJrKsV1eZM3YYBh/qP2R/AtCE/Bj1TIstkcUGOnEeXNIOQySL2n4+WVGm52
         +KL/KO/k8MLroaJehJ31QxCLW+EGb3drewwb+oJIn8qUhgz3PtrvaN1pDxK5FYafBwvd
         3EXOJQTALyyX53auYfoTAW7hhBxfqUTCJf30VZxuXicocFDLJHLQw3FZ5C8C93Z4nJfL
         iCMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237758; x=1797842558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWIrL0xSooO4Jsx9c7+lipnZu4br4cokeu7xeAa6PLw=;
        b=0GXGL/xjLGgwusS9xcGw3Im1Y8MAl1uKZdVBMfDXDsRpzOK1vFI+D6j1fiZGTWdsSV
         bMkl1qU8bFQxwx9kgvUx/wkwiclmglh9DEZAlPgHyldS7ZSpYhfb+OoziIwh3CvYAmD4
         FX3ptTdqgEeNjsi5CH3DLEagA3fSPuRt5yUYU1CeRQ55u7LIuySCURqKCYJ9DHuMVNnl
         SY/dUueP8bRLA3Pp1bLVeve6zA0JdIkYWh7fAOcMHnVop9dcTV1ulE1pPWZhUm3ecBfB
         LbR5zheAdSr+FWUd3eaBatC346URjIuztR/WVEqhXDieybWUUGMksZPB9lKIngejVRo0
         ehtQ==
X-Forwarded-Encrypted: i=1; AL+hErG2K6pVydtYFxJ1FY0mGqQpPV6WHTj8RTKIXJLdre3iOQ8eTK2MtBUOb0ep7ywgYif57oEPO80vaT3Mig==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Bb4K8pHsBRYv5o7HLupE8Euidpglzu1OF05nh/19MxXySw2QA
	LVmtOZ09taekzlxTWF3it7uDNwD+mowWmjfWq5sB9affQD2hAreGjqFJ
X-Gm-Gg: AZFdTZcHDkEU08DgsIQ+fF9xUXqj6A3QfVpYmkbIn9qwbvOB8YfXvHkx1Zzo12hj+ZV
	Fh3EDB6OQGt/68vjz5x9qJLHCLJwt/REStVllDFokDdQQDDRWoUdHtdxhzchjdT7HmpNnUy8eNm
	TchIHIT+5ZLVarzI7cEoJM3/VnD9tYp4Md/YOJ1Sv2DMUKJcACDKh1VGKfWH3AX5hso+KNJGVeA
	DF2QYqtnJoz7gS2/kBFBIH+J9n2UDmjotk2vhJgsAaXyXswjNsAW/r1Jy+ID/E5jWEzL2gA7w0k
	l0z1acUpoJyjjz6dJ+oGL0Nf6gDTM4vIO6cyvhS1nBOhJH4knpMRbnSOZW0CkqPKu/8I+bRambe
	U5tWc9X9g+3KpODtzVCnYynxJ924ADrTmxHqRkWc1MzLPVuxhIjQdnNtBHP82Gbck3kh+PLQRwX
	a0Xre3lc53rgRAKE+AqfROvbqnZ7hj+9YGMgyyM8lhBVPtVJGDXPWFAT0kMJvRnL1yunjvT6IwY
	/h2dR79mF4g//XdOE491LLaCiAzV4mstHSA8p4SaQmDefXA3DYxGEDacJ0t+DNHOIjPm5GkvH8q
	Crc7cd4NXzJ2IcHkj5nobajlxXaJgeshy73ELUcmD8ml3NXIzvhuRitIQE1SEOfNcFUzi26WasF
	v4c0k7nMezAFgJaHeDo8yM4Q5ew5ySV62IxXpDyw30PpJI9lz+VR/0crjfWvL7+L9ZNP28vU7F3
	P1BxNtB5a1N4WYiypMobRGizvc0VI/OTew48Y75EeEaXHjVdynPn4U2FYANJmWpA52Sw7SE1j91
	a4R
X-Received: by 2002:a05:6820:1521:b0:71b:187f:21c3 with SMTP id 006d021491bc7-71c5fbc93dfmr5803648eaf.42.1797237758200;
        Mon, 14 Dec 2026 00:42:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:26 -0700
Subject: [PATCH v13 11/12] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-11-e5ffcdff34d8@gmail.com>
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
index 43d056349528..4cbcb58cda43 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -45,6 +45,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -64,6 +68,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -671,7 +676,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -927,6 +940,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -979,6 +998,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

