Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391751;
	b=kuJ3W+9F51rRIn/rXoU1nTWTQPBQ7rCgQ2E8We985juw3cNYKgSPBKAmOiBBmO3tpt/t
	 Gr9e4+wKCcoAT/j9cA8xk6bYy7jL5mnoJZvoRMPd9kmgFRArmdt1jCXavM+pN7xpIYtYh
	 JmR/fHrlQIjpdPKUzzm2nZkup6jsqbra3zD4QHqDieXZ21hNqlYF8Ymk0PUB94iS90wvr
	 GTyMPeRYaN2T1AeBuUJVfZZW3JMfvyeTVAm3wIq7zeY79u3pdHy/aFYxolKHT5+I/IiTG
	 aS5CdW209MneVqIbmPcuDEwIJpwXQLL34A3FxECqV0ih5MIBEgNAXLBxUW1BqudEScA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
	b=jRLkMYFN9TremP+ygbO2S5V43W0pnQ53sT0Kw2sgzuSpJxPuFkUN1bU3x1JUv4IXPX4r
	 9kJk5kL4Pv/LA8dhKe6oUB5Yqz0yO5Lyg6VsuKXnDrVGPplSIytFBsfseX1jvXg3LeROx
	 YAK9Dji4It3Clnu1ahjzm83LeR29145QWA5xLxU9yqvmZmuBi0YfQS2ahpafs4JYksUGE
	 2tDKlLVWYIkJOVTNSjuOfZf9/aURLWl6B6DDzhq+mtMgu4Fg55TiiJtq2aR1bt2dG3SEY
	 bONbFN9geRxU/Q1xVM5kW2I4ZmYW4VHqch6wVQEMa2tgs0PGhAsFW1bP9epzRdGBNGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CZ/yEArE";
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53017606A695
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53017606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZ/yEArE
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71b0d330acfso983105eaf.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391750; x=1797996550; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
        b=CZ/yEArE1cln3sc3dNC/ZTmMZ7U7PZ5TFabRic6Ftr3CgBtT8KJauqhdHAjWZxOTPt
         b15Y0jDwdF7U55nb/jEuoAAmwZxLUsdSOHSjDl0IeLbR6Diry7w6TEtO6/UIQwUSgACY
         ufsSljq+jxnrYrKAi9SvLtEfjXi5JZSpchTTssL1kjToqrsq0GhS+Kgi01KxUnN9BoIM
         v65bZ2Sf9eVInokycz+QqmWvK4vtvRo6UvSeFRlWBNvnrlrRFaZ/GVNBLoVq69lNk+TP
         G0XyOOusLdBp2sfexeoOG85oI8AWAkE77bh45AifsISreiCU7mpQFJWmmISrmtQYvzoB
         GcjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391750; x=1797996550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
        b=E6r+TnYDURCNWyxqyyOf26ghN1HRex9UnMxGFFWK/qWkSUsdl4f1D2REKF7TZ7DDiE
         7cAGapGgx/zrt/QvwsdD4WR66xQDLwpuMFUP1f6/fsQXyMOoE/fVyXyheTqIpEDCGRSv
         BdJ0oK+xxaPuXZxsEqQOaXr4wdr8hfNH6LCGb+2YhqTWNo/FfhR9iVo/aOCWVIrPsKPU
         w3VxujA/PvxIZ1O0eNEQvDF8RK4UC0+6VzI5KQQ741VQs/FniPH2C7H7/i1LybkZ/BBK
         0i9U5X4DSiBXVWkPROBHgu/py6zxpgcUy8xvTnUJDKAZc29swoVTnZ/HsccnkPKv4bXG
         PA4A==
X-Forwarded-Encrypted: i=1; AL+hErFyIDB9L2icj1Z9Fa0lfGO9DsnxL/sXC5TLIKOXJQ3RktYUCobjLbE+p1pkQ+clR05skqSwJA/VS2inEA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH6EHxwHwtm6E1oze+rZElWNJ5bnV8jbWfEZTY6yfDuPx3LvA6j
	G78R/Znt3gme7rgdvpSwUufjeblHelZKOM2760VllBi96jJzxuzhuUwk
X-Gm-Gg: AZFdTZcs2uPUGFMxg9OUTIC8RKwDYd6eHKMYIJrqvK9v9ijurCNmdQm/WI4Ogbz7QQI
	pwAiJGXT7lYaoa1kjfXpk8XSC9NygZiKo0V3a+Sbhul2DJ11XKpcDaOWAfYtgiCqN4m/WpQth16
	DBIP+13EjzAiEeG4LvxyjwE1eWrOYvU7+B/VnJuqA1tkecT0Pz4Vs4XEYBsJzqw48sVfECt8ri0
	8UGHbXS7h8KSMcmKd5sPbzhwBnG5JUDVSMLLRFVRNPZSk9hjsT+6NVAiPIXlfeVEzvS0VlIZYo6
	VmUma7E9e02yl6vOZWxiQ3Ziu2Cb5haqqq9ppryYo2IAkGSk1npZTWv9Bnqa20QkPGF9UHkdYIG
	1PXVoeF0BuAZoWKDGO1CbMga26kn3zt05IwSAB7yigGvQUgJ2CaBXwxHXW/zl8s9fNqbGwt3TuC
	9VgE3WL2830MUxi+s0ZtOThuI0EAn4KePWA7qgWwV26Bm1+UnftxA4EayRRWyYAXtO3DtSbXKsw
	QeOAAoB8wnizir1+eUlSPUY9SaO7z0dwf60t85bT9W24de6A1ZX2KBZH7g5KR8XvuBlA9Dtp0rF
	BDBXJSegGJjaIlKohMj9EGox1mc7D9tRMgE8QFvszW/+dHPLmDlZwqQ78Cna7Gv2pFkmx74HVsf
	7R3KPra3z2L98D0Il32SSHutXtyblWDzzpCmg60JozbgZTj6zA1LULe2uxrbgjmTiDRYMbaaMZc
	U5szYfLvmfkql4Q8S1AEqUK64zoucN18N1l0ZKtW90UVOJean6GxrsGUw0f2ze4QlKn/85Q+jTm
	HaRsclgeWLDmDaL0XZVQWD4
X-Received: by 2002:a4a:d0a7:0:b0:713:d536:1d33 with SMTP id 006d021491bc7-7200147ea7dmr403519eaf.46.1797391750291;
        Tue, 15 Dec 2026 19:29:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:00 -0700
Subject: [PATCH v14 03/13] serial: 8250_dw: allow port setup to report
 errors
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-3-5236b215cfdb@gmail.com>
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

Return a status from dw8250_setup_port() and propagate failures through
the DW and LPSS probe paths before registering the UART. Use the existing
LPSS cleanup path to release board resources and IRQ vectors on failure.

Keep the current setup behavior by returning zero on both successful
paths. This separates error propagation from the configuration validation
that will use it.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 4 +++-
 drivers/tty/serial/8250/8250_dwlib.c | 6 ++++--
 drivers/tty/serial/8250/8250_dwlib.h | 2 +-
 drivers/tty/serial/8250/8250_lpss.c  | 4 +++-
 4 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 5414ba6ecb36..06cb9dec0db6 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -834,7 +834,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	dw8250_setup_dma_filter(p, data);
 
 	if (!data->skip_autocfg)
-		dw8250_setup_port(p);
+		err = dw8250_setup_port(p);
+	if (err)
+		return err;
 
 	/* Use the platform BUSY handling even when dwlib detected DLF. */
 	p->set_divisor = dw8250_set_divisor;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 0a2bc8a3c91f..31d0c58e1d80 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -220,7 +220,7 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
-void dw8250_setup_port(struct uart_port *p)
+int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
@@ -262,7 +262,7 @@ void dw8250_setup_port(struct uart_port *p)
 		dev_dbg(p->dev, "CPR is not available, using 0x%08x instead\n", reg);
 	}
 	if (!reg)
-		return;
+		return 0;
 
 	/* Select the type based on FIFO */
 	if (reg & DW_UART_CPR_FIFO_MODE) {
@@ -282,5 +282,7 @@ void dw8250_setup_port(struct uart_port *p)
 		pd->srbr = DW_UART_SRBR_0;
 	else
 		pd->srbr = UART_RX;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dw8250_setup_port);
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index ec3043cad899..7a823362e884 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -99,7 +99,7 @@ struct dw8250_port_data {
 
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
-void dw8250_setup_port(struct uart_port *p);
+int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)
 {
diff --git a/drivers/tty/serial/8250/8250_lpss.c b/drivers/tty/serial/8250/8250_lpss.c
index ef390fca1ef6..b1edba4a5731 100644
--- a/drivers/tty/serial/8250/8250_lpss.c
+++ b/drivers/tty/serial/8250/8250_lpss.c
@@ -353,7 +353,9 @@ static int lpss8250_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		return ret;
 
-	dw8250_setup_port(&uart.port);
+	ret = dw8250_setup_port(&uart.port);
+	if (ret)
+		goto err_exit;
 
 	ret = lpss8250_dma_setup(lpss, &uart);
 	if (ret)

-- 
2.53.0

