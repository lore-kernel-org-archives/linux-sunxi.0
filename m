Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496835;
	b=bBtQtZ+GY/Prc6ntZzu1tRYxy1UziVfiCQEO2BCXL+JsNWPtRB0mjTVc4RGjPlkC51Fa
	 FAaeL+dOE/UurOX9rzyEGhwT3S3trfp6Gxv8cIgjD5+kV6AL9cdKMZuHsLRIsCwpow58h
	 /fYKv8hxwS+zyZlF/Ozma/lRLM3xAYIk0Z+vN1EJhRz9bFGvZq9l+Cfto6aOCPbspi5ze
	 AbpXqLyhgahtOvIUoBnr5Yc8ehEOdUo5OzhR1mFw1zzNJhbJyPhg1EIUpHaz7fYn+/GSu
	 ib3MpHpk23gD9cSM8dRUmb/j2OtNiugHE/cYxeX3ldwJdpj8KT+p4hJZ3euB0pOoKeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
	b=SpH4VAKPARibQLDMiu1RGDm4cl7WYnxyIHSUgC99OKez+4XagY3jsU9ilUwDmAjbhA9O
	 xR3DUpUL3NybqLVPwmzJXvmx9cBg5i6VxR/GjpmJSWdu3e01iOOaHx9JkwDhEZv/Zzu27
	 nrmuL2GA+Ky0pwG/xcJ2wpVe25LzXPaH4mP3yK1Rsla9rlyw+q2dv1JvNIR3IbjEm86nN
	 5F9CjOpMPKXNhFMU/a5Ac9KogO3j/J4aLiyrwwm8OeTQglAle1sAHno2Gf1kegKVUj+bw
	 4aAC+QdaPmqTBcHCa0YJARqjt9I3LU11HsOcllGzNNKiiPZnc5i677NQ7672l+RCcog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j590PNeF;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F17606A6BD
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 08:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F17606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j590PNeF
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so2156975e9.1
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 00:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496830; x=1798101630; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
        b=j590PNeFeeCbG5Fr633Rf0lbEj83PYox6PgsnTelCjswIUvjaq2p/PGQv459M3q4px
         jah8hxG0OCFq4RnHhMNl2SnS7otqf6wZz60kkDt8I0PbyZAXpFTFJOjOihQbJhBP4ved
         UiVnAn0jhcmOhLZMFUfphmrXKnSm2W2lKqCEKXGvuFMxgpXny3408xPT4CCF561juDS7
         /CQMabVhlMfi9O1ZcUr83qhE/elASs49l9Rr0iForhP5aQn8UNzs0VDJJr7LIZnFN/ad
         bq6JF2bD5P5LiGDVDeJhcNrxBAyZjlKZT6I+3cMrixOJhFIVs064KXKO6VFd7OfXwxTm
         epZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496830; x=1798101630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
        b=iSn/abguSejtTARLQLNWjyZTKCea9x8nY8vpbrcLjYS9BEjAdsy8btO+Sq9u61hOZp
         X5OCFdr8Caoheq3Qk29+rO1wpUz323i108So448l64c5euPawUnnY0blS6bVUP5dHpHt
         ga3Oy6bfbIK8lv6DafpaxxaxLGIzoNVVpR90YoRgkvtc6bT/699io2aAag4dgTXAH38D
         jeWyBMA7tfyU7cPDdWnaa5rHEb4vHtH9gf7XLvTsN742y/Y8ZQzbCErWEGvWdqkDGIaX
         OjSJ6dxvbwqmKuUBGfO+4yF1ByYvB7+ZuDsiIgnshAvwaq8YumCYr62BNWXDHm45wk90
         zogg==
X-Forwarded-Encrypted: i=1; AL+hErFJTgZgjMs4CIlrRgaN7Kgp8C8GaxKscsnpTorH+OkUHxUyJDXjDJB0UvZiYJujwtKFb09QSGV8Zq8vFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE6omkKm1HtMnY0c/IZfSiRbTJldpt9Xgt1D7mddTmOwBT1jCep
	hOQ2uwjSt5CSu9h3+rch/k9wKbv734Qvtpvf/cgFQ3HYPYumJwDJXyJE
X-Gm-Gg: AZFdTZfWa4i5+JUe/d2eSD+be1V6svlROW16DHTE+5xkLJi9OJF5vG1aoKMSKr56Ab5
	oTx7fo+Ak4iGTuayGXncvPFDdcKqAxcu3KDMkSYC6wZopOoht9OysWFKENT0exs0Qbmv/2uQqP+
	7k7SdCaez+tBoJT1knsrbpHC5Rd0P2Aa8xLxEab23xdi2dwOuBWCJWYOhdfO4bvO5SZwZv5oltU
	pbxU0z6Z9861XLFxMz6FN/euQcmokRAXgxmerYjeYpld3mYfROWK6F5IYFwNMGu6+R4qNZ/z/Q2
	08qQiZCwkT7p0R0UqWv2pO43ZgWsBpqJXX/XiDfAc/TMZKQiR6sBYw4iFcrkweGA2f8ayh6X8LF
	sGStHutj8Y0GIJYSkpMiCGY7zjg1lhNiUZ6bSgcfles5tZdCt0lxRfXt0Z53N5IRQXYi3Qp/yS0
	ez5FfvZ+eRPxAOI9BMMBEz/aqrY5r0lKCKoGkT+xbtqAohn2/QSJTu0jjGdnsmWS0D8FgptD5+S
	JdYjgcPLnqfadJpWSSi21H5JevtoQhn8hSQcqyLpY8LpofyUpgVxIsugbFRK91EpcMXRgYmjoI4
	Q4dRucbQxdwVjw7npd70RmtJc5ZLjVXcNqsqzIfEk+V2g7OBXgPurXDkn4orx90bxl917QJabw=
	=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr20584175e9.3.1797496830221;
        Thu, 17 Dec 2026 00:40:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 09:40:22 +0100
Message-ID: <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register: it reads 0. The port type is then not fixed, so
autoconfig() runs and detects a 16550A with a 16 byte FIFO.

Give a fixed CPR value for these UARTs. From the T113-S3 manual and
from register reads on a T113-S3:

- UART0 has a 64 byte FIFO, UART1 to UART5 have 256 bytes. One value
  covers all of them, so use 64.
- The AFCE and SIRE bits of MCR and the PTIME bit of IER are writable.
- USR, TFL and RFL are there.
- There are no shadow registers.

The FIFO sizes were read from TFL, with the TX FIFO filled in loopback
mode at a low baud rate, on all UARTs but UART3.

Only UART1, UART2 and UART3 have RTS/CTS pins and auto flow control.
The other UARTs have no flow control pins, so the AFCE bit is unused
there.

The port is now a 16550A with a 64 byte FIFO, auto flow control and
IrDA SIR, and autoconfig() no longer runs for it at boot. So the port
also keeps UART_CAP_NOTEMT, which autoconfig() used to clear: RS485
with a GPIO DE line now drops DE at the end of a frame. The generic
fix for that is in [1].

With the FIFO size known at probe, the driver also sets up DMA for
these UARTs, as their nodes have the dmas property. The burst is 16.
The console still doesn't use DMA.

Measured and tested on a T113-S3 board only.

Link: https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com [1]
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 38130521534fb..5795ff0cfaf9b 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -894,6 +894,22 @@ static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.quirks = DW_UART_QUIRK_OCTEON,
 };
 
+/*
+ * CPR is not implemented. UART0 has a 64 byte FIFO, the other UARTs
+ * 256 bytes: use 64 for all of them.
+ */
+static const struct dw8250_platform_data dw8250_allwinner_d1_data = {
+	.usr_reg = DW_UART_USR,
+	.cpr_value = FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
+		     DW_UART_CPR_AFCE_MODE |
+		     DW_UART_CPR_THRE_MODE |
+		     DW_UART_CPR_SIR_MODE |
+		     DW_UART_CPR_ADDITIONAL_FEATURES |
+		     DW_UART_CPR_FIFO_STAT |
+		     DW_UART_CPR_FIFO_MODE_FROM_SIZE(64),
+	.quirks = DW_UART_QUIRK_CPR_VALUE,
+};
+
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
 	.usr_reg = DW_UART_USR,
 	.quirks = DW_UART_QUIRK_ARMADA_38X,
@@ -951,6 +967,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_allwinner_d1_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
-- 
2.53.0

