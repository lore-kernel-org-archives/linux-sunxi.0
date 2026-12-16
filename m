Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391752;
	b=AoG5ron/KYVoWGTCtwdekLnpz9ppWfDUPdKy3+r2DCaZ6QyixljK+KLJbf5Y4aoh6TD5
	 9PzO4zn+/LvI1HDtZZcbjptrHCDOi411csMPwXfge1p/0afNjg86/msH6LLiHeuXDbYr7
	 Oa+/Qw9v3x/hoZi/E9h3Am2boaCqjRatZLuv3PagPt+px1IPQgbJ3E0NrvfCtXqSfu0Mo
	 ICaSDkzaKxY9soIzFjOSLZzVxV0qY0bMnL5kEwVusHPfkBqeRaiIEjxbGoyH3PDASbUrw
	 CG/StmISIVOpBTXtkfXr2i8FncA5/B1JtObqzp6Tz5jYD0jksv8oBnGTdX42rZdcgtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
	b=g+EmKH4TBbSswgDM2Cx3v6JWWc86xR+A4A7le9cWftWLcmYHHqNQ7X0WC+bK7OtXE8KD
	 uYBY50NfHUdkpgD64efmYd3MvGMrbcAarCDMAfTt52QrjFlnCgfpuO5AKl8/DWmpQmS3Y
	 qZEugpn0CcbXk74RgPN+vCwPRYWYrpQzvefZ3kGb2xbE5ff0b6W00OG6QaUM/Y0QPG8z5
	 zaB/wn5akpllO7cgRUEfDaKtDqe+J+uvDTvm1fX3UosdNfPT2Xo9NKcYHoptojwH5zhGs
	 sD3NdpSrAskBnCjuIC0aQIFXrN0SlgWet/g6jF5owqOOllzV0U2ZAUB9BJQMCIyBkcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqoAOzhp;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEDD606A32D
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqoAOzhp
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8643e92736eso946423a34.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391751; x=1797996551; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
        b=mqoAOzhpvfvpC0SkRTC+KBJltCtMnLCN2Eq8W0O0FMol35jDY3i9MBNt5S8qItoYSV
         Xj0eiuXgkWWnyumBZ0I1LXA9RJqawYCfr7zLG8Cq1FfC3VRu7eSha55639pobbIF2rw8
         Q5yMjyzFJ1r11/DcTlMMjKg3JEA+EMHoE7h9tE/bYDQL2QpVp1GFY7N+0oWjKANooccl
         08PMCDYe7U9RJxo4e5friftaxIX++6n3/+rk8Rd9xo0MbnKbFC3S8JHABhPAhtvTkidT
         +yIo/sDzY9kWXdKZkwgZJU6sO/BlkmU90lAQLkpS12dSWbu41ScAn5p1HLRxFE79zIgj
         pgSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391751; x=1797996551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
        b=C+3+1jme7auQ2Ll4HxprWANNuETIxug5aeC5ro+Y30p2xZgELC7CU480cOlGKTGo26
         KruLZWiWDFOKWUKTqi/BntTc41zaQqtYL6KVndp3orBAQRAPTFzas6QApkPab4n6JvNd
         4wHBA7FHh0zT0E7fzoStcdRK+VMeIcwhBYLW7F60FLkFs+ofiW/OTkzBJz/Iju5/QWgK
         YGAI+NRaQLrWpuD/kvr0ypWdlxhiU3HMUUVu2AFM2M/zFAImRKIZvLCmYndYIpUDDcBz
         mEzUQ4f5yUgWK4oDH929XPsVkAIVz2XEw4HcclQTz4Dc57nyF9MHnTtbZYA+4kHBPuyU
         6Zcw==
X-Forwarded-Encrypted: i=1; AL+hErEg0VfIqxgZ3AnvsW4DipxicOWb3vj3e6QKEEOfJMw0SWFY0xRy1nFIl8dusaFw9irVAFTaF745o5BbFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF92vsu5lVKF3TWoGKPXN9qeiSynT2L2DawxyXbjgTVYoMt4kZl
	OZKYM1+Rh/W7RPGkstM/5WOusDcOEqz64JFuxQkCA4dS7daam5mSsjee
X-Gm-Gg: AZFdTZc2mLxiI98BC5w7adrfCHal3GnoTTi+6IC64tRPRcCfOxGqktqb7kiC0aH5dMG
	6kPzRAlV+Kf8G4g8RWe7zgqHSRxlxa7ZMI/LMy89cxkMJYKt9bVSHfK3Vu7d/YQa5hsvu+wvBtb
	J6CipeuiArX4LxnFs46yyHULidKnK1Z/fNKxJEetclVYgIN6pd33yu0ahtHHgcoSxdkygGikHB4
	14HvhNHkZWpBome5cNPgNTiJDNmMKr2Kvs8TDiL0LNvKET428IWSRbfdprjzOtFNLlpFnkgAw91
	smIxWJ7PeO0WDY6fjx0V5RIokknxsQOC7wsQIzAaGP89T01R0NEttqkGo6P93IzWCaVmQxRAM/A
	K35flYopBamej//IKM97xt0S/oZ2NSwFUtgXWgdml9cp3MgQa2VByhrrJ6kNjv/yeyp71EISZxH
	1R7tgT6geYMvLZgxOO4f75l/dAE0p6VmjTAMWZZFz5+XAJy8cYf3RWmmC4xTxMzGeWrfoC3iLNg
	XDi3H7C8glN6ezVyNnnCGitaqcf/ABKDhwMJuqH6nldWr2cQMyXqTFvqqCzriRzrKr4WPnHiuEY
	M9RK1ljkaH+Va/nHAUTaJi/xGT7YclQED8ABT+Py7e5pBcd66At0TkLILzkeKo1gbDL1WpcUfyT
	bUqoHfVmIUvy3QQoSfmdBx+Xn0RsEaYDN8Dt26wX8yiQSmR07lkfH1C/chBIK3DVvhszqdeYXrq
	yvXNEl7nSCZKH8CAeLfr6Qy2sd/jdZG9jn0NKIJgFHgVyWv9rQpyNikaau0BNZ3rj0TJaNp0/Yy
	Cdk
X-Received: by 2002:a05:6830:3496:b0:863:161f:266b with SMTP id 46e09a7af769-866196a3a47mr1698409a34.6.1797391751501;
        Tue, 15 Dec 2026 19:29:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:01 -0700
Subject: [PATCH v14 04/13] serial: 8250_dw: select port setup through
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-4-5236b215cfdb@gmail.com>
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

Select feature discovery and DMA attachment through a platform-data setup
callback. The generic callback probes the optional registers and attaches
DMA when a FIFO size is available. Integrations with a fixed configuration
can supply their own setup before the port is registered. Allow setup to
return an error so integrations can reject invalid configuration before
registration.

Select the DMA setup helper directly for Octeon and MStar MSC313.
Both skip optional-register probing and attach DMA only when a FIFO
size is available. Keep generic setup for devices without matched
platform data.

Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 48 ++++++++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 13 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 06cb9dec0db6..581643698c89 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -71,6 +71,7 @@ struct dw8250_platform_data {
 	u8 ier_mask;
 	u32 cpr_value;
 	unsigned int quirks;
+	int (*setup)(struct uart_port *p);
 };
 
 struct dw8250_data {
@@ -83,7 +84,6 @@ struct dw8250_data {
 	struct clk		*pclk;
 	struct reset_control	*rst;
 
-	unsigned int		skip_autocfg:1;
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
@@ -655,7 +655,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -666,7 +665,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->type = PORT_16550A;
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = 32;
-		data->skip_autocfg = true;
 	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
@@ -699,6 +697,34 @@ static void dw8250_shutdown(struct uart_port *port)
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
+	data->data.dma.pause_for_dlab = true;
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
@@ -833,22 +859,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
-		err = dw8250_setup_port(p);
+	if (data->pdata && data->pdata->setup)
+		err = data->pdata->setup(p);
+	else
+		err = dw8250_setup(p);
 	if (err)
 		return err;
 
 	/* Use the platform BUSY handling even when dwlib detected DLF. */
 	p->set_divisor = dw8250_set_divisor;
 
-	/* If we have a valid fifosize, try hooking up DMA */
-	if (p->fifosize) {
-		data->data.dma.pause_for_dlab = true;
-		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
-		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
-		up->dma = &data->data.dma;
-	}
-
 	data->data.uport = serial8250_register_8250_port(up);
 	if (IS_ERR(data->data.uport))
 		return PTR_ERR(data->data.uport);
@@ -931,6 +951,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
@@ -942,6 +963,7 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
 	.usr_reg = MSC313_UART_USR,
 	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {

-- 
2.53.0

