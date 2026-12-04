Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380158;
	b=z68wvG5k56VK7oyw5vi9UgOdUdHTTuFEiWbWNThiKIRqwHVC+nfSdKdFTrwQUXgQI3MD
	 CErsPMraJHGEepKRDj2u2Ufwx3nD8z5lMNweMJi41W5SW4UergQW/BxVCZDISK601O5AS
	 yJs/UQhsF13PyaoKcmspuUjXLeykWO79lJU2ZY+vtpySJtMGx74g7+FjwTEVRNeqdnd4Q
	 MIV34zIEGH7M5CadZGCC6aTcWId3Y6De5/wi2kgaMFXfc98jx/eB3g5ucTVeeC+bQE/dT
	 C+Fa78yQbrPiIdzaIMRI+Z16CHWVdtR338WEuFTlv4/Zod0AhDmEbaDM5bGZsh7TYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=upZ2j45AcpwdTeeKdimzffbqVWCWhiPa0UMrt/+R8i4=;
	b=UfRcPkOJK3Ib8ejtZxdOZUXtVBL3CKsXjS0gzIPE8j5b6cGU4l8c9Hme4keD9zohJfc0
	 n1Zrkj+KtWtUoX+5auhlZWwM/2kIxRGpcgVUltEi5s9A1Wg1KV6s0Eh11vLI0zjTEqBm5
	 dVip2nOhdj3LNH8u02/IKpqvIf87W+VcxbrpiSLi3tFxP5/F5ecQsi9hptCqJxP+fKvGZ
	 fUnjllXQBRjBbzd4OOqjvOrd6nRjVoZEw3aglBextcGSnbD07HFoqyuPKQ7RsHaGbyO8I
	 j/ix4LgT8HEzkQ4UNfkzAB89jota3CHCFidA8pIP7Caf6BmCS8UfmP2+R58Z3wfVsMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RSrB6/lZ";
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF2160A2617
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF2160A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSrB6/lZ
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86298f9267fso468428a34.0
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380157; x=1796984957; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upZ2j45AcpwdTeeKdimzffbqVWCWhiPa0UMrt/+R8i4=;
        b=RSrB6/lZ2WJEH0rYpNcnI+cWr5eEr+3hVmcyJ9+Yt1A7GdcdiMzSnr8G5enjP94PFo
         S8DIB8EoYihD8InQ6wkb3JS5U6Mbt07qL6LZCvGMM/gOA3ve0p2xOf8JhaFkdQ15WH6U
         dhh5kFh9lwhSJQUSjrbevHOeVYwCbg9GzuUju+SOCLXxonEFGvQgT3NAO/iEckOqs3+7
         u7F2EXx22q+uj6KY/grLclAmeprKUK8d9pGQ7+dVSnXdTI7qbqFIpWSO6Px+XAiAtpWB
         puz3+++ywssEJHuoT49mczKee+tPl61OafDYNibJmVeRxwYT4WSgoKjMBuBRz3RTl0oA
         XzEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380157; x=1796984957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upZ2j45AcpwdTeeKdimzffbqVWCWhiPa0UMrt/+R8i4=;
        b=0/AkcmU5U5hYs7dYqkDYRm+Csii63AUPLB1cTwJUtBTASkWgiomXqCsW72/4cX1yma
         NLPyIGBjSLgX0Vn6YQ9KuldrP8eny8hdBbDkoAICHS38SRVu5WwzF+8e718J9w2wIgt+
         8WHWn7OFSDigBfDEvi6/jTDGEZkNfzGRpPyeAyiEpFUWF4uqF2HVMUYj5+HfpIidFJWl
         2EHtDEjdel8d/wEgIGLyb/7TCv+YjlQr1Iw41jD7dnp4Y7ALYb0g0ri671oeX2Olmtia
         2L1tFRP2fCJOIe2nkCCKD0BN2Xfg6mY/TP6CK0hHBB4o5MNYP7wJZYYOqILvUIRsEHPW
         IH+A==
X-Forwarded-Encrypted: i=1; AL+hErGF3flcCXBp/LzmlgXBfe0SpvJitrOpYog3vYwwJ6NS9SRsR0HFzjPb3xPyeeQjeuIfL1DWSaSRlKwsiQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8w9v9L6KeEvnRmqZmZAh7P2xHhL/w0bFZRPK+zieo5QKCKF5sY
	8LqvO9SMyIED+D4gaY5EdARS8s3fy96pknkk9fQvzd3tWOi1nQwXCa0w
X-Gm-Gg: AZFdTZc5Nwp49MkVnCCkDrnbuWh2sejaS+jjImpLmsXgHzL/fqjm9Loi/2mFU5azlhS
	MPCezNX9U6t8s915IwfNItmkx4qNxytPbWWhtpsa5a819aZ1CDeJvgwV7uUZyACab5uz9Z8AFoW
	cIIkDUk61dfrI4YdpImcz6VADn1f6EZ2hQ6dWNt9S6myy0IM3aXzEosZW5tYx8PeB7mJHceNkAF
	5X6lvUDDYBd50wsvB0hyJ9G1XOhN4OoztNcwF+7gc/FYKdfnNFyRRSW160j3gRGQOSXpRB97Lx1
	xBv2MTlilwDko5M5Cq2/zkcSccP3A4TIflf32tz1U3UUsHdML1mR16cJHudexsSMY3q/QF6EsCA
	Zfu23jxkRwirLLRPyX0BJ3w1xDWM7meVdnANJvon4y/HRCnOdeiETf4osxnpEWDBSQj4rgZv0YP
	P6eGJAEPpb6zRzbSWoIxZSD1mtDJDVym6n69QhzCHtqXrbtfH/Rc2NCnAx/X6p+vC2SBsbD6eRN
	kS1letrvOSyX0hN5sfa9raP/e9lH3L0pX8cCRAcYqP+jNyezYqYNpI27dIq6KfKP1AjbSwr79Me
	IykaKLdBmbbaXO5BMO2kcM5klSxE+LyY4V91gKZQv0G/dfkhvPDJysGEQw5g93bnojnVuJv8tEC
	tkGlVzE3BG/u/CEe9opUPYwGYaCVs7Qd7ipji+X72agGpS5f1XlhrV8T7lMlEejVNkhY8Ub7kbY
	RHnlcMhO+Sfy3x5H0bglQW6hj4fuFBy7jLEfd5tg4bbbxAIIiHcPAr8w==
X-Received: by 2002:a05:6830:2b08:b0:862:bda5:b876 with SMTP id 46e09a7af769-863f89eb9a8mr1790074a34.12.1796380157227;
        Fri, 04 Dec 2026 02:29:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:53 -0700
Subject: [PATCH v10 08/11] serial: 8250_dw: configure the Allwinner H616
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-8-1a9fb4f79635@gmail.com>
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

Keep the UART clock enabled during termios changes with SKIP_SET_RATE.
Its clock is a gate on the shared APB2 source rather than an independent
baud-rate generator.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a20adb38e046..7695755666bc 100644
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
@@ -880,6 +906,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -931,6 +964,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

