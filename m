Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380148;
	b=HV6EvnqnvGQYMoYi5GLgdrxUS3PUFi33c3XTVgGQLUoSl7Q6+biOmLS/Tqhu7Nd4SVpD
	 +GkqnPDWDkPHPwS7KwlRFvGwfSRoSCrZDNGvNIFnFzPnM968lSM/IVc8LJ+q0BqIdZee2
	 wuM+a51e6nU+uLxlen99tUcyaCHzyupofUC+Q9dGVF4b+JuzHbG7OD12XDoYErgjsNOiB
	 ecRiwnm9d3Q22tfB8uetzmxbx9KHNz8TkqLr1t6f+5FqK7Ho+4voIy34bfRF0vr2TiS/w
	 zj2VDV6eihXhpz5kBmnTm1Kzisbnz2NlNjxrqkkhHssDYAgvtYt4p7nHfyEZFfm+ahQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
	b=rwCAnqZW2Cr2Y83tK06T9Av5KsQ+1VaetHbuKeSlKQqrjnrKcsKq29HTGfKu2FE2zelL
	 e+OUPtZf7WbhYK74Tf9LiSz663azfxzknG56vzYG5UljczIaFRoHwMzFejIWxlqr6I1UB
	 FyTMWEm5boPLpG3Zs4Ww+gId+aX5m1IZYQMWYTPhgsPo+AuCsuknpBa/8OFVCSMULflx1
	 GHs7x0oLE9tNyIvf3ldN2T7tCAafxgXCjYr5WOocCMuuK0muGhgG7S/i37J7N+mB3SRVr
	 h5Bv7KGYQfFjAvFCBqVvZBHN6+XXGdTl7ZAAj0bSh6rSA7poX8hGHL5NWWVMRR9U20A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNZU2sjT;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A8F606A33B
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A8F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNZU2sjT
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-844a8bf7e25so506302a34.1
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380147; x=1796984947; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=iNZU2sjTYQJXghd57+zsHDavLe8eC6X4v7AfZgQao0ZeADMNCBcrIk0qCnOhUeHifx
         shjt0e8K9q9v9khO3mV1VK/KN1S17kMkBNqlMqr5tFsoYrHSymVmnIhxhpdBX6VP/Van
         y963iWLIZRW0qnOBVpMqLpnK1j2tRSuVslk39OxS64I8R0M2wN61WmFIoWODII9/7tLX
         GZ0wnG9Z8JZqw/OCrOxepa7AycDh9z8mQecftAswKlcQUvmMiNSkZELnO9HTqs3vyXb2
         fHRVIXItkrOBEout7dQKFnn5+4qMUacPEhZODrX7jSQTE7VC6JGm6KHtJgujrDPiHaKJ
         Hf5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380147; x=1796984947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=PNLhj5tpdLwvh3e2De+ka8GLjRoV0nkNBjrU8TsSSV84pzngWSwYC+lUu7hvKRrOeS
         h0vMA++Z59ZSeOqDhJOnszPDBLOz0jcQrc0kAuZVuAe3vHnxnVZWOKSUCAqyJU2CPNnw
         Rg1a+tlhyDgrdJOGItTlTFT/9jd+8XQpdG2MIJXLIeEPXduWDa3r1jV2mkKYikRUmkjY
         zDWr3cyK7h0rS9yypkwN70qDrXUC0lf7qoETXMt5Hda5VT+xP57DeAGBgnPCubFC2vXL
         7PWkdJnw4fbeE5tP+S7FdL90B6WzEiFa0vHKpK1vXeISM4rOJ7pCrt3SRiyz5YRYx+RU
         c16Q==
X-Forwarded-Encrypted: i=1; AL+hErEoE8Fx9qj7EFPPmIKTNJHW35JvchAFuvLsURDMOTNMEpYB4txUBwvKBACOouHDJY/Irp0Lz+teT0kcFw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+kkOAxfoPeJYm9DfHZZ4E8JpdW5Hn8fZeY2zPtHRHzl+FO8mOU
	EceCejlDw/yUJNZVly58KWdES9cAsLpBfWvxi7izbLXcyBNSGAFH0s6k
X-Gm-Gg: AZFdTZcbIjBmdKMdeG/avdUbPBLXbAqOSkJTZsiEs3QJILF3WEdEscbz2dsGcoTCwIb
	31J+P0dIptfNxU7MDlSpIIlKrGdCnNqmCxzhMuT0kCvtFUOxtfxFrJE6dHE3g24nRw9EARtof1N
	JjmsEpljDiUiCYkWijA15tvBaYkDbIhOVkxXof2F+bIg6tuVpCkZI2z1oKshuVZ5qdqulPgMFjc
	NYVLqd75/7uMpxEsERfGtlzQQLv9aS8DRlOibHD3tSjcdQhYf6RhDvnYH+WECQ4pXPhTn+M/neN
	pwWtrqZqJjG9Im0wZiP3RvoYpcu5mwhDaIWuWzZ/lJIsAs3EZmVxALy1yN4/W84+2ms00wVeRI6
	Wj5N98IAoxzJY+ZvEVWzFd8rL9Sg8GIbaBL6L1tHALhWpXYbZZ4K0B8+odyPzHLT357NOwyuBIC
	QF9vNcTSX6W21p5MpuOtnxm8yVfzd5ipghhsm0gE2UbEbS7p4gqckQ2Tw1Hl6NkCtGTRFz4wf+Z
	hOgRHVYxuzhrVjxOZ2SXy/nUUtrBCWhspCPfscktVFYOuF/4w85zQI6a77ZSB4MN+qHlbastf80
	BZEer+Kh/LlhY+qtatxFSf/GhAqii9K35cjSmW1dQ0FrDwGYUHnyQDqKuh05/7ZNxkvBCd+dmqE
	i1AcaDx0FJxyk2lPBJr8TWzZwwGaCQFtoJEESIaOs3sc9D/qXv7u27DBetKDMWgFZvxeoVX89Od
	2tuADehFRiyGK3f7uOADB366NCCXzfGKQoAH4xvMpviCNcjUCyJ5twTg==
X-Received: by 2002:a05:6820:611:b0:71b:e2a8:38c2 with SMTP id 006d021491bc7-71bf21b3af0mr1190727eaf.80.1796380146709;
        Fri, 04 Dec 2026 02:29:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:46 -0700
Subject: [PATCH v10 01/11] serial: 8250_dw: allow port setup to report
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-1-1a9fb4f79635@gmail.com>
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

