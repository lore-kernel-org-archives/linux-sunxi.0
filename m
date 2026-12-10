Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894632;
	b=0TxZyVqWFiCiNVdv1v1jxovhK9TJcQb0BaAzffiuNLGDBfLF2NNHGVcfS+vfnp6q8QRD
	 HSxh0D8K500izuktuPKOJqd0TcA48fcDUeriSfoEdXSXH4X/jFNnCPRnbz6/p9gqDg5Wx
	 pdSTYWJFcQqoGnKhJpwQnss57XqjSZR1ogVmxmM6wp/FSqvemqKcpdR9KkqFlxjRR5wsw
	 8ASMpdjSdCyv96+NfhXwvFkVAriUG3D3Viqr0SYZCaYSBmODSF7q4r91ZqfrQxtZRhAw3
	 CY6bppV9xPphKOwOGAl/nRJIpPjTCUwWhHwb5vfEIV2FU1IeccdJ1ADSVckCGWX/Q5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
	b=Sz3AJDuBhCb4/3TVnhpRPOMimko4YQPNXhJpUESISYPdibAVRlGdYwYtUh6eSekQJhWZ
	 O1lF1VMDAf7+ny+4hFBNA/9mWVqFWz7OilXWUDqAaiNoXBcEcT5qfsPS0X+xK17vWMfuW
	 dKjD0+moQNeKNaSRFUEZtwW1QPlKySQSKU0NHfDwHGTGbdrF7x19sQHmN0PZPYXbvVn24
	 hwmh2o8zSiTRFxp9JWTSWK8tdDoLz1Aq4RWn9q1oIy3NZyL6Yh5iEpgXnur3ZSgrjnPkw
	 icM27JisJz3o65zW1x+tnx9+kFDz/dXNmb4SRVw9GEpSaN6nn8OX5b2TwbR20DOwSGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiV9VSIr;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D03606A330
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 09:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D03606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiV9VSIr
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-85ac281604dso243430a34.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 01:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894630; x=1797499430; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=NiV9VSIrDSKzT9a/FNNKC/ZoBRy9/BsjFwSlKzA8dxfbv6FIaApHz74LInScZsgDWY
         EKaTpKfvIIOp42C3IPzn2kNoYdULi5VEvtdkBbdtBYhBKmX+tbK1PjTONZ9Q9qGDPNfM
         A7VK5Cv94GxvE5upqtYPgqHn2mXu+m6VtdXHYJ8QjNg0g6wyIxBMCeR9Cu2NQu0q/Wc1
         vhOJMXjcNz7P3YoXUzg8eqaZ2z9iina4Rq4NHDAJXCwBjmG1iLXYRge1ajet6oiuQORh
         UK89ELJwO0qjk38gr9sva/VeMn2duEKAtFLaa2CWY2Jm9x9CtMfmsl6LW3rx6/bMoDPn
         lJUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894630; x=1797499430;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=BnYChmGsdP3Kp0tt9Ku7gmyb833FBRXCnqSk2DgXCX21XIzSPGntybEueay+qMKdM6
         Lna0Q80SyEdT3DCa8Ruv2pbpkioxLxUy7ZgEpcYN8BfuxITEc/mfDkXt21VIQ58SUOV5
         b5XP2IOUYZu44SP2OdxdmgERmHhSckqET9+TgBqs4GZNgad35vR2sXxyhTiU/rqGBw8M
         FY9UVZ+LBgzrjm0K1kisl54SfBkqeRQ8wbusg9bxejxPwIJZTDbQ8YaHqS0mQCnZT4Tw
         PguMIEHfMUAxipwUwaIUFmBta9XLBykjaLdj1r9G0TEWJbSX3iPZd6WGZ1mXKpPrwmlw
         eIbw==
X-Forwarded-Encrypted: i=1; AL+hErEsqD3kc76IErJLEQPhLqXLykERMITQGpKXd8Pmbr3ekZKx6XhT+bDSdcIxcq0t0Cf1xZwg0gq53p1AGQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+jqn2mg4CJvIYWlcADPs1ge4su2V310CNbFAJnJpyS9LnnE9p6
	vsqffDZ3huZ/AlvpjKbvNABfiSh3In+OuLT1afexY3Um9lpwFrAMAdmq
X-Gm-Gg: AZFdTZdcYUHS2mVHe9849UYSI9cpkRvWfQEJ8AXhPofcjrlXpILz9m/XsuIxaiIdydq
	XjdBPF3JKtc48P4+AoWEqk/IdgmVdTzWmGozOAcvjIFEeWnEuO0aokAsU1RdvtE6gwPWR2t75F5
	ra3B1g0Yl/bRdJCQm+uWI1n6trcbboxQK+//XRw00IuaNHZLvzR9zedP4x40lUyyhnX/KS/qO0J
	2ToQ/n+QO+ddlLgY40KPFEb8cMf7yM23N97a1eUNguAOHh/DIzJ2Lhzdcf+XdM3Wttii8Lc9gLE
	JoBKCwQ+62Qfi3w/oFqx2kZXJuhqDRqpdLOrvlQENDOx/+UzyM6P/V2ozWhG+6lC/H0N/yJr9vo
	cwuLO8GtPw9WPcRYnsKTUAOLbkSiTnxINC5/wQhSr7U6uyxpnrpZi6fsiaO5YTNnFq10yRPT7w+
	fQKPw8JS6cRx8thYU2J6FDFJiuvRpvA7zrwXXuqwB41Wh66sp5MtROVil9MtsFXaPCrAiGfq8TE
	7GeTZ96+QGtZ5C62Krl7J214Hb6OY6717uzQS+yNC712Ad9HHQvGiimuY1ru04Ps1qLINrAYki/
	6nZyogA9HT1rTHHKA7vtIAsLw4rGza35PeTnW04+xlnFplJ5lWuZByf5qRW0Hr9oc0vLnGN5cfM
	oKls9z43UNQBLrjBKBh/KK5vd5DOPZRHMJvTIeTrQmcla49BfY/Saby7J72yg7ynDqSZG5xbl3c
	crQgQvEuCDrgAYlAyhgY8JaGeJXn8sbNeMxx2v78UJkUZ1MBjuLoEWX/Q8lYFinmHEuniGXIHGq
	sU=
X-Received: by 2002:a05:6830:905:b0:864:4b5d:8a79 with SMTP id 46e09a7af769-8644b5d90b2mr3047413a34.18.1796894630568;
        Thu, 10 Dec 2026 01:23:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:00 -0700
Subject: [PATCH v11 01/11] serial: 8250_dw: allow port setup to report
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-1-fe3dc3b3570c@gmail.com>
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
index e9bb1df45e33..7d2920106f58 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -766,7 +766,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	dw8250_setup_dma_filter(p, data);
 
 	if (!data->skip_autocfg)
-		dw8250_setup_port(p);
+		err = dw8250_setup_port(p);
+	if (err)
+		return err;
 
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 91b3607b64e6..4a06dec6e263 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -208,7 +208,7 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
-void dw8250_setup_port(struct uart_port *p)
+int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
@@ -250,7 +250,7 @@ void dw8250_setup_port(struct uart_port *p)
 		dev_dbg(p->dev, "CPR is not available, using 0x%08x instead\n", reg);
 	}
 	if (!reg)
-		return;
+		return 0;
 
 	/* Select the type based on FIFO */
 	if (reg & DW_UART_CPR_FIFO_MODE) {
@@ -270,5 +270,7 @@ void dw8250_setup_port(struct uart_port *p)
 		pd->srbr = DW_UART_SRBR_0;
 	else
 		pd->srbr = UART_RX;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dw8250_setup_port);
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 7191cabfb086..4d32651956ab 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -100,7 +100,7 @@ struct dw8250_port_data {
 unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
-void dw8250_setup_port(struct uart_port *p);
+int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)
 {
diff --git a/drivers/tty/serial/8250/8250_lpss.c b/drivers/tty/serial/8250/8250_lpss.c
index fc9ac24340e6..db8b685b77db 100644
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

