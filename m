Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012842;
	b=W0Ts46bDkRh89Q1Hh87dyxqHbKtXOtgHGTq+SIOBbbEdgdanuw0kOdL+7gDycyrGUdzi
	 xLj1XEFF0Mhjt++62pxihsUNC3hfLsA2MiIA4XxJoKiZ2UqAzNqK9K8ACPIwBVaWhaBRz
	 4acxhbbrDxChw5qJwpz/5FDeSlYBYQ1q92xZ3NH7o5KYmflUw10iSi0TnylhvpxRHsVfF
	 XBRxv3tCNPDFH21dngS/5op/z7s7EjZQl75XRwy4R/XMYfS1kcPMjz1JrfrPhnq1AWcCf
	 ma7YkHzoJlV2D66WgZLeJK9uvm82y33+eekjOOEwi95CzdRySKfU/mAIT9iQR/VT1cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
	b=RQEvs3FUkEYnLiw/mOtjbpZ0QzYGM3zwZ8dFWV+5QJhRZCVhqJV1eMeL+rkx2IuxcR7j
	 ZdKAkeTe5cpvQuwFh8Yo9idA2XSAP5qm2fjxqSRvQRaEtz90YShg3DoURswYmBIbqJPNd
	 62ysr/ikErR60G6BcQnkgDZ2WrIlQDT/3618ytSMTnW0+TlL+3QB+SlyMJ8Dq/P7F+wo7
	 T6E1A4JfLWjo26ajVcGJUmAVXJP/Yi9yTxttGBaAvDVIFwM5LsPdwvxwD8ipbG3tWdLs9
	 db9AZdLyQQeSP7V5BpDLcF7Kki7v7FA94ZdG6/X9vyThdrakHilbkvDoRom49ICdwaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gj011gtF;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D5F606A32F
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 18:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D5F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gj011gtF
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-862b3938d98so753329a34.3
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 10:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012841; x=1797617641; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=gj011gtF0J8E/9hZPtTPftFmo0rnNfAyvqE7GSwH0JqdDnlFDX8+qx4mTlgzsTxkhR
         BuRouOdHooOgWsZl+18JAoPVX9DPsi98CIWMHfAr16JcIrvqXiXLDmUSGNxNbgJMfO8R
         ji3MCfpPfPdwiBvhCaFJi/NZIM/JukecsGjmslLObczyINW31HCehElaZvu5H0IfluRR
         wSuFhYULIfpGh8ULeEhL6b9MEE99GLRDRNQUaZGmSZwlsFsSYAv9NKJ6kVmeziLewg0Q
         xyu2e06UvaAW7TyOd78Z4NBgU+Ilj6oAIScrA08O/hXhQjAcooFYn+VEGCnb622fWtTf
         tUFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012841; x=1797617641;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=ufMrLRPsv4h1VpzgNCAiZJeZE5qnpOuOHzh99gg4FEGEKfGBn+UctqKqEYjuHiHTmJ
         Q9HGjhy6202wshl8EpWU6QI8x8aCaUFAYmil6J2cwTqZozee9GCCL6fPLH4gSMpNDBrb
         FZysAKSkeVX/4SY6lJU4SNJtgLto1SPH8Sl5o5wbJRp/6jMI37PXLGX/Obx3P11ovUWO
         3fsojBtSIWFmJ5jE4KgCkctrMRmDw7S7C1GvBJOMU4sicWNaxGG4NUy2Gc5iTbBBpBBX
         vdhb0uatNYVlBm0acSYlnmd9ENRUPsw8MB02BedDNs5ikqXPwhMUGg/d74o1WYJdvH7e
         2ayg==
X-Forwarded-Encrypted: i=1; AL+hErERm8rIlD8GkDXiQhr4YSua130mNUv7+S4zYilbf1Vb1bWOJGeB7/82xkpfEFH0ozYJr+ViKFVuQbcYzg==@lists.linux.dev
X-Gm-Message-State: APuU4Z82+0TUFGBvxCQ+rKTmobyk2rQC52hlwxuzjfMFWlqmmKXAc2UN
	rjE5fONRNGd77BipnWTv+Mzt/7bpKKZRjoS8M/u+pmxJk93UH8EfSM6a
X-Gm-Gg: AZFdTZfiuczjeu990KwfagWpr18rI4Q8yZSKwLDJpo/D6OVXyeFz9OI6BdOtEbpHPdD
	DDaOCj0m0vBos8mEKw5Bau1MioQV8X9n0GoREXt0gVwVR4v5Ji/A5IziTFIu5mYCdZ6nD6D8FMU
	VVGJK8qTOZl+xhJod8chedguREwjFg+6I8+NqNDGTGFq3JfSvpkaH1wFpldddMjeSHi0iSsXE/r
	j/7cETIjFVJfegr/ao4YdDZkAbCb/dwbHB7yQDCA7qlirUv/ryw7hE16YUoSokIreC3GmEE0Y98
	5iAUCXKmPFeENYvObe4Ogj2t7BH1pC88D5qxcYk6N24U5Kc5safob/OTv7H25AFKGVIxFSfZH21
	bbYWV8lfEFgadCjqpt7+Pz0XPgrhFkBf007BUs9StHope6EXXotqwu55kUChxs6Y35IOs9MVT4O
	Yde7ETGmpurCnFxbOBe2chFrJxRsPg6197DDnRfrBrI0+w0yhmfgomQj9THatfiaVJx/pVbqaqb
	Z92e6RKv6epyNLijf/OKeq9gAZlNdA7i4wI9K0LsVyigluOYVn68uRfumQPNs5cn1EAgDxJDVkx
	N/1iCRlewG1Rm9IaThGeKMTw0cSiI448yZHpBgIdpADvt1ZB52jjywz7DDH1OLwz0mgGBoLzSU1
	9JRPL6Bb+q8T3dbQv31zQcVzJV6h3O1ey/RAHmUEThKOYQ92/kQtP1gTTjam36n2RheJOf4mfpp
	kOWDxbZGHoeXI9yN+Bd1oLEE/LYE6A80ahWIES5ligA8aUS1yHzyCTxVAjreXqBNijaGOU4g1YM
	4g=
X-Received: by 2002:a05:6830:2e01:b0:862:c4ae:7ff8 with SMTP id 46e09a7af769-8645bf214b1mr3538228a34.7.1797012840746;
        Fri, 11 Dec 2026 10:14:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.13.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:52 -0700
Subject: [PATCH v12 01/11] serial: 8250_dw: allow port setup to report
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-1-baf5da5c300f@gmail.com>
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

